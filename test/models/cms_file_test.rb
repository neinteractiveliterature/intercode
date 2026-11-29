# frozen_string_literal: true
# rubocop:disable Layout/LineLength, Lint/RedundantCopDisableDirective
# == Schema Information
#
# Table name: cms_files
#
#  id          :bigint           not null, primary key
#  parent_type :string
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  parent_id   :bigint
#  uploader_id :bigint
#
# Indexes
#
#  index_cms_files_on_parent_id    (parent_id)
#  index_cms_files_on_uploader_id  (uploader_id)
#
# Foreign Keys
#
#  fk_rails_...  (uploader_id => users.id)
#
# rubocop:enable Layout/LineLength, Lint/RedundantCopDisableDirective

require "test_helper"

class CmsFileTest < ActiveSupport::TestCase
  let(:existing_file) { create(:cms_file) }

  it "says so when another file on the same site already has the name" do
    duplicate = build(:cms_file, parent: existing_file.parent)

    assert_not duplicate.valid?
    assert_equal ["File 'war_bond.png' already exists"], duplicate.errors.full_messages
  end

  it "won't rename a file to a name that's taken" do
    other_file = create(:cms_file, parent: existing_file.parent, file: upload("other.png"))

    error = assert_raises(ActiveRecord::RecordInvalid) { other_file.rename_file("War_Bond.png") }

    assert_includes error.message, "File 'War_Bond.png' already exists"
    assert_equal "other.png", CmsFile.find(other_file.id).file.filename.to_s
  end

  it "renames a file to a free name, or to its own name with different capitals" do
    existing_file.rename_file("War_Bond.png")
    existing_file.rename_file("poster.png")

    assert_equal "poster.png", CmsFile.find(existing_file.id).file.filename.to_s
  end

  def upload(filename)
    Rack::Test::UploadedFile.new(Rails.root.join("test/files/war_bond.png"), "image/png", original_filename: filename)
  end

  it "allows the same name on a different site" do
    existing_file

    assert build(:cms_file).valid?
  end
end
