# frozen_string_literal: true
class Types::BaseObject < GraphQL::Schema::Object
  include ContextAccessors

  def self.association_loader(model_class, association)
    define_method association do
      return object.public_send(association) if object.association(association).loaded?
      dataloader.with(Sources::ActiveRecordAssociation, model_class, association).load(object)
    end
  end

  def self.association_loaders(model_class, *associations)
    associations.each { |association| association_loader model_class, association }
  end

  # The policy for a record as the current user, for class methods that don't have ContextAccessors#policy
  def self.policy_for(context, record)
    Pundit.policy(context[:pundit_user], record)
  end

  def self.policy_scope_for(context, scope)
    Pundit.policy_scope(context[:pundit_user], scope)
  end

  # For a field whose value depends only on the request.  The block is the class method that execute_next calls (declare
  # the field with resolve_static: true), and the method for the original engine delegates to it.
  def self.static_resolver(name, &)
    define_singleton_method(name, &)
    define_method(name) { |**args| self.class.public_send(name, context, **args) }
  end

  # Like static_resolver, for a field computed from one object.  Declare the field with resolve_each: true.
  def self.each_resolver(name, &)
    define_singleton_method(name, &)
    define_method(name) { |**args| self.class.public_send(name, object, context, **args) }
  end

  # For a field that loads data.  The block takes every object being resolved at once and returns their values in order,
  # as batch_<name> for execute_next (declare the field with resolve_batch: :batch_<name>).  The method for the original
  # engine calls it with just its own object, and Dataloader still batches across objects.
  def self.batch_resolver(name, &)
    define_singleton_method(:"batch_#{name}", &)
    define_method(name) { |**args| self.class.public_send(:"batch_#{name}", [object], context, **args).first }
  end

  # For a field that a Dataloader source resolves from the record alone
  def self.source_resolver(name, source, *batch_args)
    batch_resolver(name) { |records, context| context.dataload_all(source, *batch_args, records) }
  end

  # Whether the current user may perform an action on each record, such as for current_ability_can_update
  def self.model_permission_resolver(name, model, action, includes: nil)
    batch_resolver name do |records, context|
      keys = records.map { |record| [context[:pundit_user], action, record.id] }
      context.dataload_all(Sources::ModelPermission, *[model, includes].compact, keys)
    end
  end

  def self.pagination_field(name, pagination_type, filters_input_type, **, &block)
    field(name, pagination_type, null: false, resolve_each: true, **) do
      argument :filters, filters_input_type, required: false do
        description "Filters to restrict what items will appear in the result set."
      end
      argument :page, Int, required: false do
        description "The page number to return from the result set.  Page numbers start with 1."
      end
      argument :per_page, Int, required: false, camelize: false do
        description "The number of items to return per page.  Defaults to 20, can go up to 200."
      end
      argument :sort, [Types::SortInputType], required: false do
        description <<~MARKDOWN
          A set of fields to use for ordering the result set. The second field is used as a
          tiebreaker for the first, the third field is used as a tiebreaker for the first two,
          and so on. If the sort argument is missing or empty, the order of items will be left
          up to the database (and may be unpredictable).
        MARKDOWN
      end

      instance_eval(&block) if block
    end
  end

  def self.authorize_record
    define_singleton_method :authorized? do |record, context|
      Pundit.policy(context[:pundit_user], record).read?
    end
  end

  field_class Types::UncamelizedField
end
