# frozen_string_literal: true
class Types::ActiveStorageAttachmentType < Types::BaseObject
  description "An uploaded file"
  field :byte_size, Int, null: false, description: "The size of the file in bytes"
  field :content_type, String, null: false, description: "The MIME type of the file"
  field :filename, String, null: false, description: "The name the file was uploaded with"
  field :id, ID, null: false, description: "The ID of this file"
  field :resized_url,
        String,
        resolve_each: true,
        null: true,
        description: "A URL for a copy of this image no larger than the given size" do
    argument :max_height, Int, required: true, description: "The tallest the image may be, in pixels"
    argument :max_width, Int, required: true, description: "The widest the image may be, in pixels"
  end
  field :url, String, resolve_each: true, null: false, description: "A URL for downloading the file"

  each_resolver :url do |record, context|
    context[:controller].cdn_upload_url(record)
  end

  each_resolver :resized_url do |record, context, max_width:, max_height:|
    return nil unless record.representable?

    context[:controller].cdn_upload_url(record.representation(resize_to_limit: [max_width, max_height]))
  end
end
