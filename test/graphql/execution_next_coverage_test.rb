# frozen_string_literal: true
require "test_helper"
require "prism"

# GraphQL-Ruby's new engine (execute_next) doesn't call a type's resolver method unless the field says how to.  Without
# that it calls the method on the underlying object instead, which skips whatever the resolver method does (including
# any filtering) without raising an error.
#
# This only covers what queries can reach.  It also can't tell whether a field with no resolver method works on the new
# engine: one backed by a Hash needs hash_key:, for example.  Running the tests with GRAPHQL_EXECUTION_NEXT=1 and
# GRAPHQL_EXECUTION_NEXT_MUTATIONS=1 is how to find those, and CI does.
class ExecutionNextCoverageTest < ActiveSupport::TestCase
  # Execution modes that don't depend on a resolver method on an instance of the type.  resolve_legacy_instance_method
  # is deliberately missing: it can't batch Dataloader calls, and GraphQL-Ruby plans to remove it.
  CONVERTED_MODES = %i[resolve_static resolve_each resolve_batch dataload hash_key dig].freeze

  # Modes where execute_next calls a class method, which the original engine's instance method has to share
  CLASS_METHOD_MODES = %i[resolve_static resolve_each resolve_batch].freeze

  test "every field with a resolver method tells execute_next how to use it" do
    unconverted = fields_reachable_from_queries.filter { |type, field| needs_conversion?(type, field) }

    assert_empty field_names(unconverted), "Add resolve_static:, resolve_each:, resolve_batch: or dataload: to these"
  end

  # A mutation's resolve method returns a Hash, and execute_next doesn't look in a Hash unless the field says to
  test "every field in a mutation's payload says which hash key to read" do
    unconverted =
      IntercodeSchema
        .mutation
        .fields
        .values
        .flat_map { |mutation_field| mutation_field.resolver.payload_type.fields.values }
        .reject { |field| field.execution_mode == :hash_key }

    assert_empty unconverted.map { |field| "#{field.owner.graphql_name}.#{field.graphql_name}" }.sort,
                 "Add hash_key: to these fields in their mutation classes"
  end

  # Two implementations of a field can drift apart, so that what a viewer may see depends on the engine
  test "the original engine's resolver methods go through the class methods execute_next uses" do
    separate =
      fields_reachable_from_queries.filter do |type, field|
        CLASS_METHOD_MODES.include?(field.execution_mode) && separate_implementation?(type, field.resolver_method)
      end

    assert_empty field_names(separate),
                 "Move the logic into the class method, for example with each_resolver or batch_resolver"
  end

  private

  def field_names(fields)
    fields.map { |type, field| "#{type.graphql_name}.#{field.graphql_name}" }.sort
  end

  def fields_reachable_from_queries
    object_types_reachable_from_queries.flat_map { |type| type.fields.values.map { |field| [type, field] } }
  end

  def needs_conversion?(type, field)
    return false if CONVERTED_MODES.include?(field.execution_mode)
    return true if field.resolver

    resolver_method?(type, field.resolver_method)
  end

  def resolver_method?(type, name)
    type.method_defined?(name) && !GraphQL::Schema::Object.method_defined?(name)
  end

  # Whether the instance method does its own work, rather than calling something on the class
  def separate_implementation?(type, name)
    return false unless resolver_method?(type, name)

    file, line = type.instance_method(name).source_location
    definition_at(file, line).exclude?("self.class")
  end

  # The source of the def or define_method starting on a line
  def definition_at(file, line)
    @syntax_trees ||= {}
    queue = [@syntax_trees[file] ||= Prism.parse_file(file).value]
    while (node = queue.shift)
      return node.slice if defines_method?(node) && node.location.start_line == line

      queue.concat(node.compact_child_nodes)
    end
    raise "No method definition found at #{file}:#{line}"
  end

  def defines_method?(node)
    node.is_a?(Prism::DefNode) || (node.is_a?(Prism::CallNode) && node.name == :define_method)
  end

  def object_types_reachable_from_queries
    seen = Set.new
    queue = [IntercodeSchema.query]

    while (type = queue.shift)
      queue.concat(types_directly_reachable_from(type)) if seen.add?(type)
    end

    seen.select { |type| type.kind.object? && !type.graphql_name.start_with?("__") }
  end

  def types_directly_reachable_from(type)
    possible_types = type.kind.abstract? ? IntercodeSchema.possible_types(type) : []
    field_types = type.respond_to?(:fields) ? type.fields.values.map { |field| field.type.unwrap } : []
    possible_types + field_types
  end
end
