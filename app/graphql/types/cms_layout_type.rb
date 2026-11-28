# frozen_string_literal: true
class Types::CmsLayoutType < Types::BaseObject
  description "The template wrapped around the pages of a CMS site"
  field :admin_notes,
        String,
        null: true,
        description: "Notes about this layout, visible only to people who can edit it" do
    authorize_action :update
  end
  field :content, String, null: true, description: "The Liquid template of this layout"
  field :content_html,
        String,
        resolve_each: true,
        null: true,
        description: "This layout rendered for a path, ready to hold the app" do
    argument :path, String, required: false, description: "The URL path being rendered"
  end
  # rubocop:disable-next GraphQL/ExtractType
  field :content_html_with_placeholders,
        String,
        resolve_each: true,
        null: true,
        description: "This layout rendered with placeholders where the app's content goes" do
    argument :path, String, required: false, description: "The URL path being rendered"
  end
  field :current_ability_can_delete,
        Boolean,
        resolve_batch: :batch_current_ability_can_delete,
        null: false,
        description: "Whether you can delete this layout"
  # rubocop:disable-next GraphQL/ExtractType
  field :current_ability_can_update,
        Boolean,
        resolve_batch: :batch_current_ability_can_update,
        null: false,
        description: "Whether you can edit this layout"
  field :id, ID, null: false, description: "The ID of this layout"
  field :name, String, null: true, description: "The name of this layout"
  field :navbar_classes,
        String,
        null: true,
        description: "The CSS classes for the navigation bar when this layout is used"

  model_permission_resolver :current_ability_can_update, CmsLayout, :update, includes: [:parent]

  model_permission_resolver :current_ability_can_delete, CmsLayout, :destroy, includes: [:parent]

  each_resolver :content_html do |layout, context, path: nil|
    rendering_context = ContextAccessors.cms_rendering_context(context, layout.parent, path:)
    rendering_context.render_layout_content(layout, rendering_context.liquid_assigns_for_single_page_app(layout))
  end

  each_resolver :content_html_with_placeholders do |layout, context, path: nil|
    rendering_context = ContextAccessors.cms_rendering_context(context, layout.parent, path:)
    rendering_context.render_layout_content(layout, rendering_context.liquid_assigns_for_placeholder_template)
  end
end
