# frozen_string_literal: true
# rubocop:disable-next Metrics/ModuleLength
module FormResponseAttrsFields
  extend ActiveSupport::Concern

  included do
    field :current_user_form_item_viewer_role,
          Types::FormItemRoleType,
          null: false,
          resolve_each: :resolve_form_item_viewer_role,
          description: "The role you have when reading this response, which decides which values you can see"
    field :current_user_form_item_writer_role,
          Types::FormItemRoleType,
          null: false,
          resolve_each: :resolve_form_item_writer_role,
          description: "The role you have when changing this response, which decides which values you can edit"
    field :form_response_attrs_json,
          Types::JSON,
          null: true,
          resolve_batch: :batch_form_response_attrs_json,
          description: "The values of this form response, keyed by form item identifier" do
      argument :item_identifiers, [String], required: false, description: "Only include these form items"
    end
    field :form_response_attrs_json_with_rendered_markdown,
          Types::JSON,
          null: true,
          resolve_batch: :batch_form_response_attrs_json_with_rendered_markdown,
          description: "The values of this form response, with Markdown values rendered as HTML" do
      argument :item_identifiers, [String], required: false, description: "Only include these form items"
    end
  end

  # Each including type defines preload_forms. The batch methods load what the instance methods need for every object
  # up
  # front, so that calling those one object at a time doesn't query one object at a time.
  class_methods do
    def resolve_form_item_viewer_role(record, context)
      Pundit.policy(context[:pundit_user], record).form_item_viewer_role
    end

    def resolve_form_item_writer_role(record, context)
      Pundit.policy(context[:pundit_user], record).form_item_writer_role
    end

    # Arguments are passed on only if the query gave them, since a type can override the instance method without any
    def batch_form_response_attrs_json(records, context, **args)
      preload_for_form_response_attrs(records, context, args[:item_identifiers])
      records.map { |record| scoped_new(record, context).form_response_attrs_json(**args) }
    end

    def batch_form_response_attrs_json_with_rendered_markdown(records, context, **args)
      form_items = preload_for_form_response_attrs(records, context, args[:item_identifiers])
      preload_markdown_images(records, context, form_items)
      records.map { |record| scoped_new(record, context).form_response_attrs_json_with_rendered_markdown(**args) }
    end

    private

    def preload_for_form_response_attrs(records, context, item_identifiers)
      forms = preload_forms(records, context).compact.uniq
      if item_identifiers
        keys = forms.flat_map { |form| item_identifiers.map { |identifier| [form.id, identifier] } }
        context.dataload_all(Sources::FormItems, keys).compact
      else
        context.dataload_all(Sources::ActiveRecordAssociation, Form, :form_items, forms).flat_map(&:to_a)
      end
    end

    # Rendering Markdown looks at the response's images, which only events and proposals have
    def preload_markdown_images(records, context, form_items)
      model = records.first&.class
      return unless [Event, EventProposal].include?(model)
      markdown_item = ->(item) { item.item_type == "free_text" && item.properties["format"] == "markdown" }
      return unless form_items.any?(&markdown_item)

      context.dataload_all(Sources::ActiveStorageAttachment, model, :images, records)
    end
  end

  def form_response_attrs_json(item_identifiers: nil)
    form_items =
      if item_identifiers
        dataloader.with(Sources::FormItems).load_all(
          item_identifiers.map { |item_identifier| [form.id, item_identifier] }
        )
      else
        dataloader.with(Sources::ActiveRecordAssociation, Form, :form_items).load(form)
      end

    FormResponsePresenter.new(
      form,
      object,
      viewer_role: current_user_form_item_viewer_role,
      team_member_name: respond_to?(:event_category) ? event_category&.team_member_name : nil,
      controller: context[:controller],
      preloaded_form_items: form_items,
      dataloader:
    ).as_json(only_items: item_identifiers)
  end

  def form_response_attrs_json_with_rendered_markdown(item_identifiers: nil)
    form_items =
      if item_identifiers
        dataloader.with(Sources::FormItems).load_all(
          item_identifiers.map { |item_identifier| [form.id, item_identifier] }
        )
      else
        dataloader.with(Sources::ActiveRecordAssociation, Form, :form_items).load(form)
      end

    FormResponsePresenter.new(
      form,
      object,
      viewer_role: current_user_form_item_viewer_role,
      team_member_name: respond_to?(:event_category) ? event_category&.team_member_name : nil,
      controller: context[:controller],
      preloaded_form_items: form_items,
      dataloader:
    ).as_json_with_rendered_markdown("event", object, "", only_items: item_identifiers)
  end

  def current_user_form_item_viewer_role
    self.class.resolve_form_item_viewer_role(object, context)
  end

  def current_user_form_item_writer_role
    self.class.resolve_form_item_writer_role(object, context)
  end
end
