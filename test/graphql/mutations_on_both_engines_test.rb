# frozen_string_literal: true
require "test_helper"

# Sends every mutation in the schema to both of GraphQL-Ruby's execution engines, with generated arguments, and checks
# that they respond alike.  Most mutations don't have a test of their own, so this is what shows that the new engine
# prepares their arguments, authorizes them and returns their payloads the way the original one does.
#
# The arguments are made up from each mutation's input type: once with only the required ones, and once with all of
# them.  An argument's name says which record it refers to when it's one of the records below, or when it's the ID of
# the record a mutation is named for (UpdateRoom works on a room).  Any other ID matches nothing, so some mutations
# stop at looking up their record.  That still exercises their arguments and authorization, but not everything their
# resolve methods do.  Each run is rolled back.
class MutationsOnBothEnginesTest < ActiveSupport::TestCase
  # Mutations that would talk to an outside service
  SKIPPED = %w[Mutations::CreateConventionStripeAccount Mutations::SubmitOrder].freeze

  # Values for scalars other than the built-in ones, in the order to try them
  CANDIDATE_SCALAR_VALUES = ["2026-01-01T00:00:00Z", "2026-01-01", {}, "test", 1].freeze
  ENGINES = %i[execute_legacy execute_next].freeze
  ARGUMENT_SETS = [false, true].freeze
  BUILT_IN_SCALAR_VALUES = { "String" => "test", "Int" => 1, "Float" => 1.0, "Boolean" => false }.freeze

  # Makes up the arguments for a mutation
  class ArgumentBuilder
    def initialize(everything:, known_ids:, subject_id:)
      @everything = everything
      @known_ids = known_ids
      @subject_id = subject_id
    end

    def input(input_type, depth = 0)
      input_type
        .arguments
        .values
        .each_with_object({}) do |argument, values|
          next unless argument.type.non_null? || (@everything && depth < 2)

          value = value_for(argument.type, argument.graphql_name, depth)
          values[argument.graphql_name] = value unless value.nil?
        end
    end

    private

    def value_for(type, name, depth)
      return value_for(type.of_type, name, depth) if type.non_null?
      return [value_for(type.of_type, name, depth)].compact if type.list?

      inner = type.unwrap
      return input(inner, depth + 1) if inner.kind.input_object?
      return inner.values.keys.first if inner.kind.enum?

      scalar_value(inner, name, depth)
    end

    def scalar_value(scalar, name, depth)
      return id_for(name, depth) if scalar.graphql_name == "ID"

      BUILT_IN_SCALAR_VALUES.fetch(scalar.graphql_name) do
        # A custom scalar: whichever of the candidates it accepts.  File uploads can't be sent as variables here.
        CANDIDATE_SCALAR_VALUES.find { |candidate| accepts?(scalar, candidate) }
      end
    end

    def id_for(name, depth)
      return @subject_id.to_s if name == "id" && depth.zero? && @subject_id

      (@known_ids[name] || 0).to_s
    end

    def accepts?(scalar, value)
      scalar.coerce_isolated_input(value)
      true
    rescue StandardError
      false
    end
  end

  let(:convention) { create(:convention, :with_notification_templates) }
  let(:staff_profile) { create(:user_con_profile, convention:, user: create(:site_admin)) }
  let(:event) { create(:event, convention:) }
  let(:the_run) { create(:run, event:) }
  let(:ticket_type) { create(:free_ticket_type, convention:) }

  let(:known_ids) do
    {
      "event_id" => event.id,
      "run_id" => the_run.id,
      "target_run_id" => the_run.id,
      "user_con_profile_id" => staff_profile.id,
      "ticket_type_id" => ticket_type.id,
      "provide_ticket_type_id" => ticket_type.id
    }
  end

  test "every mutation responds the same on both engines" do
    mutation_fields = IntercodeSchema.mutation.fields.values.reject { |field| SKIPPED.include?(field.resolver.name) }
    assert_operator mutation_fields.size, :>, 100

    differences = []
    outcomes = Hash.new(0)

    mutation_fields.each do |field|
      ARGUMENT_SETS.each do |everything|
        legacy, next_result = ENGINES.map { |method| run_mutation(field, method, everything) }
        outcomes[legacy.key?("errors") ? :errored : :completed] += 1
        differences << describe_difference(field, everything, legacy, next_result) unless legacy == next_result
      end
    end

    assert_empty differences
    assert_operator outcomes[:completed], :>, 0, "None of the mutations ran to completion, so this isn't testing much"
  end

  private

  def run_mutation(field, method, everything)
    input_argument = field.arguments.fetch("input")
    builder = ArgumentBuilder.new(everything:, known_ids:, subject_id: subject_record(field)&.id)
    variables = { "input" => builder.input(input_argument.type.unwrap) }
    query = mutation_document(field, input_argument)
    result = nil

    ActiveRecord::Base.transaction(requires_new: true) do
      context = ActiveSupport::TestCase::TestGraphqlContext.with_user_con_profile(staff_profile)
      result = normalize(IntercodeSchema.public_send(method, query, context:, variables:).to_h)
      raise ActiveRecord::Rollback
    end
    result
  rescue StandardError => e
    # Something no engine should let escape, but which has to be the same for both
    { "raised" => e.class.name }
  end

  def mutation_document(field, input_argument)
    selections = field.resolver.payload_type.fields.values.map { |payload_field| payload_selection(payload_field) }
    "mutation($input: #{input_argument.type.to_type_signature}) { " \
      "#{field.graphql_name}(input: $input) { #{selections.join(" ")} } }"
  end

  # Scalars as they are, and just the type name of anything else
  def payload_selection(payload_field)
    return payload_field.graphql_name if payload_field.type.unwrap.kind.leaf?

    "#{payload_field.graphql_name} { __typename }"
  end

  # The record that the mutation is named for, if there's a factory for it
  def subject_record(field)
    @subject_records ||= {}
    @subject_records.fetch(field.graphql_name) do
      @subject_records[field.graphql_name] = build_subject_record(field.resolver.name.demodulize)
    end
  end

  def build_subject_record(mutation_name)
    factory = mutation_name.sub(/\A(Update|Delete)/, "").underscore.to_sym
    return unless FactoryBot.factories.registered?(factory)

    [{ convention: }, {}].each do |attributes|
      return create(factory, **attributes)
    rescue StandardError
      next
    end
    nil
  end

  # The data, and the messages of any errors.  A repeated error can be reported more times by one engine than the other,
  # and the database's detail lines hold the row's ID and timestamps, which differ from one run to the next.
  def normalize(result)
    normalized = { "data" => result["data"] }
    if result["errors"]
      messages = result["errors"].pluck("message").map { |message| message.sub(/DETAIL:.*\z/m, "") }
      normalized["errors"] = messages.uniq.sort
    end
    normalized
  end

  def describe_difference(field, everything, legacy, next_result)
    where = "#{field.graphql_name} (#{everything ? "all arguments" : "required arguments"})"
    paths = GraphqlResultDifference.paths(legacy["data"], next_result["data"])
    "#{where}: original engine #{legacy.except("data").inspect}, new engine #{next_result.except("data").inspect}" +
      (paths.empty? ? "" : ", data differs at #{paths.first(5).inspect}")
  end
end
