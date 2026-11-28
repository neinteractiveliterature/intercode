# frozen_string_literal: true
class Types::CmsPartialType < Types::BaseObject
  description "A reusable piece of Liquid that CMS content can include"
  field :admin_notes,
        String,
        null: true,
        description: "Notes about this partial, visible only to people who can edit it" do
    authorize_action :update
  end
  field :content, String, null: true, description: "The Liquid source of this partial"
  field :content_html,
        String,
        resolve_each: true,
        null: false,
        description: "The rendered content of this partial, in HTML format"
  field :current_ability_can_delete,
        Boolean,
        resolve_batch: :batch_current_ability_can_delete,
        null: false,
        description: "Whether you can delete this partial"
  # rubocop:disable-next GraphQL/ExtractType
  field :current_ability_can_update,
        Boolean,
        resolve_batch: :batch_current_ability_can_update,
        null: false,
        description: "Whether you can edit this partial"
  field :id, ID, null: false, description: "The ID of this partial"
  field :name, String, null: true, description: "The name CMS content uses to include this partial"

  each_resolver :content_html do |record, context|
    context[:cadmus_renderer].render(Liquid::Template.parse(record.content), :html)
  end

  model_permission_resolver :current_ability_can_update, CmsPartial, :update, includes: [:parent]

  model_permission_resolver :current_ability_can_delete, CmsPartial, :destroy, includes: [:parent]
end
