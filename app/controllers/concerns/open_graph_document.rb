# frozen_string_literal: true
# Renders the document that crawlers get for a path (see OpenGraphDocumentPresenter).
module OpenGraphDocument
  extend ActiveSupport::Concern

  include CmsContentHelpers

  private

  def render_open_graph_document(path)
    image = convention&.open_graph_image
    document =
      OpenGraphDocumentPresenter.new(
        url: "#{request.scheme}://#{request.host_with_port}#{path}",
        convention:,
        event: event_for_path(path),
        page: current_cms_page(path),
        image_url: (cdn_upload_url(image) if image&.attachment)
      )

    # The path may end in an extension (e.g. /.well-known/assetlinks.json), but the document is always HTML
    render html: document.to_html
  end
end
