# frozen_string_literal: true
module CmsParentImplementation
  extend ActiveSupport::Concern

  class_methods do
    # A renderer for the CMS parent being queried, which isn't necessarily the one for the request
    def cadmus_renderer_for(cms_parent, context)
      ContextAccessors.cms_rendering_context(context, cms_parent).cadmus_renderer
    end
  end

  included do
    each_resolver :cms_content_group do |cms_parent, _context, id: nil|
      cms_parent.cms_content_groups.find(id)
    end

    def cms_page(**args)
      self.class.resolve_cms_page(object, context, **args)
    end

    each_resolver :block_partial do |cms_parent, _context, name:|
      Types::CmsPartialBlockName.retrieve(name:, cms_parent: cms_parent)
    end

    def effective_cms_layout(**args)
      self.class.resolve_effective_cms_layout(object, context, **args)
    end

    each_resolver :full_text_search do |_cms_parent, context, query:|
      SearchResult.full_text_site_search(query, context[:convention]&.id, context[:pundit_user])
    end

    each_resolver :liquid_assigns do |cms_parent, context|
      LiquidAssignGraphqlPresenter.from_hash(cadmus_renderer_for(cms_parent, context).default_assigns)
    end

    each_resolver :preview_markdown do |cms_parent, context, markdown:, event_id: nil, event_proposal_id: nil|
      local_images = {}
      if event_id
        local_images = cms_parent.events.find(event_id).images.includes(:blob).index_by { |image| image.filename.to_s }
      elsif event_proposal_id
        local_images =
          cms_parent
            .event_proposals
            .find(event_proposal_id)
            .images
            .includes(:blob)
            .index_by { |image| image.filename.to_s }
      end

      MarkdownPresenter.new(
        "",
        cadmus_renderer: cadmus_renderer_for(cms_parent, context),
        controller: context[:controller]
      ).render(markdown, local_images:)
    end

    each_resolver :preview_liquid do |cms_parent, context, content:|
      cadmus_renderer_for(cms_parent, context).render(Liquid::Template.parse(content), :html)
    end

    each_resolver :typeahead_search_cms_content do |cms_parent, context, name: nil|
      scopes =
        Types::CmsContentType.possible_types.map do |content_type|
          policy_scope_for(context, cms_parent.public_send(content_type.graphql_name.tableize))
        end

      contents =
        scopes.flat_map do |scope|
          filtered_scope = scope
          filtered_scope = filtered_scope.where("lower(name) like ?", "%#{name.downcase}%") if name.present?

          filtered_scope.limit(10).to_a
        end

      contents.sort_by { |content| [content.name.length, content.name] }
    end
  end
end
