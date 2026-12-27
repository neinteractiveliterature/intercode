# frozen_string_literal: true
require "test_helper"

class CdnUploadUrlTest < ActiveSupport::TestCase
  let(:convention) do
    create(:convention).tap do |convention|
      convention.favicon.attach(io: StringIO.new("png"), filename: "favicon.png", content_type: "image/png")
    end
  end
  let(:controller) do
    ApplicationController.new.tap do |controller|
      controller.request = ActionDispatch::TestRequest.create("HTTP_HOST" => "convention.example.test")
    end
  end

  before do
    @original_uploads_host = ENV.fetch("UPLOADS_HOST", nil)
    ENV.delete("UPLOADS_HOST")
  end

  after { ENV["UPLOADS_HOST"] = @original_uploads_host }

  it "links to a blob on the request's host when there is no uploads host" do
    url = URI(controller.cdn_upload_url(convention.favicon))

    assert_equal "convention.example.test", url.host
    assert_match %r{\A/rails/active_storage/blobs/proxy/.+/favicon\.png\z}, url.path
  end

  it "links to a variant on the request's host when there is no uploads host" do
    url = URI(controller.cdn_upload_url(convention.favicon.representation(resize_to_limit: [32, 32])))

    assert_equal "convention.example.test", url.host
    assert_match %r{\A/rails/active_storage/representations/proxy/.+/favicon\.png\z}, url.path
  end

  it "treats a blank uploads host as unset" do
    ENV["UPLOADS_HOST"] = ""

    assert_equal "convention.example.test", URI(controller.cdn_upload_url(convention.favicon)).host
  end
end
