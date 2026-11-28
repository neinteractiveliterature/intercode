# frozen_string_literal: true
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

  # Each including type defines preload_forms, which returns the form of each record it's given.  The batch methods
  # load what they need for every record up front, so that presenting them one at a time doesn't query one at a time.
  class_methods do
    def resolve_form_item_viewer_role(record, context)
      Pundit.policy(context[:pundit_user], record).form_item_viewer_role
    end

    def resolve_form_item_writer_role(record, context)
      Pundit.policy(context[:pundit_user], record).form_item_writer_role
    end

    def batch_form_response_attrs_json(records, context, item_identifiers: nil)
      preload_for_form_response_attrs(records, context, item_identifiers)
      present_form_responses(records, context, item_identifiers) do |presenter, _record|
        presenter.as_json(only_items: item_identifiers)
      end
    end

    def batch_form_response_attrs_json_with_rendered_markdown(records, context, item_identifiers: nil)
      form_items = preload_for_form_response_attrs(records, context, item_identifiers)
      preload_markdown_images(records, context, form_items)
      present_form_responses(records, context, item_identifiers) do |presenter, record|
        presenter.as_json_with_rendered_markdown("event", record, "", only_items: item_identifiers)
      end
    end

    private

    # Yields a presenter for each record, whose form and form items have to be loaded already
    def present_form_responses(records, context, item_identifiers)
      records
        .zip(preload_forms(records, context))
        .map { |record, form| yield form_response_presenter(record, form, context, item_identifiers), record }
    end

    def form_response_presenter(record, form, context, item_identifiers)
      form_items =
        if item_identifiers
          keys = item_identifiers.map { |identifier| [form.id, identifier] }
          context.dataload_all(Sources::FormItems, keys)
        else
          context.dataloader.with(Sources::ActiveRecordAssociation, Form, :form_items).load(form)
        end

      FormResponsePresenter.new(
        form,
        record,
        viewer_role: resolve_form_item_viewer_role(record, context),
        team_member_name: record.respond_to?(:event_category) ? record.event_category&.team_member_name : nil,
        controller: context[:controller],
        preloaded_form_items: form_items,
        dataloader: context.dataloader
      )
    end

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

  # For the original engine.  These go through the class methods so that a type's overrides of those apply to both.
  def form_response_attrs_json(**args)
    self.class.batch_form_response_attrs_json([object], context, **args).first
  end

  def form_response_attrs_json_with_rendered_markdown(**args)
    self.class.batch_form_response_attrs_json_with_rendered_markdown([object], context, **args).first
  end

  def current_user_form_item_viewer_role
    self.class.resolve_form_item_viewer_role(object, context)
  end

  def current_user_form_item_writer_role
    self.class.resolve_form_item_writer_role(object, context)
  end
end
