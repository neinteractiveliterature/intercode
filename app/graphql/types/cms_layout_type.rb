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
        null: true,
        description: "This layout rendered with placeholders where the app's content goes" do
    argument :path, String, required: false, description: "The URL path being rendered"
  end
  field :current_ability_can_delete, Boolean, null: false, description: "Whether you can delete this layout"
  # rubocop:disable-next GraphQL/ExtractType
  field :current_ability_can_update, Boolean, null: false, description: "Whether you can edit this layout"
  field :id, ID, null: false, description: "The ID of this layout"
  field :name, String, null: true, description: "The name of this layout"
  field :navbar_classes,
        String,
        null: true,
        description: "The CSS classes for the navigation bar when this layout is used"

  def current_ability_can_update
    dataloader.with(Sources::ModelPermission, CmsLayout, [:parent]).load([pundit_user, :update, object.id])
  end

  def current_ability_can_delete
    dataloader.with(Sources::ModelPermission, CmsLayout, [:parent]).load([pundit_user, :destroy, object.id])
  end

  each_resolver :content_html do |layout, context, path: nil|
    rendering_context = ContextAccessors.cms_rendering_context(context, layout.parent, path:)
    rendering_context.render_layout_content(layout, rendering_context.liquid_assigns_for_single_page_app(layout))
  end

  def content_html_with_placeholders(path: nil)
    rendering_context = cms_rendering_context_for_path(path)
    rendering_context.render_layout_content(object, rendering_context.liquid_assigns_for_placeholder_template)
  end

  private

  def cms_rendering_context_for_path(path)
    @cms_rendering_context_by_path ||= {}
    @cms_rendering_context_by_path[path] ||= cms_rendering_context_for_cms_parent(object.parent, path:)
  end
end
