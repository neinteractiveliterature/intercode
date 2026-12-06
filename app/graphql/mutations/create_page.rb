# frozen_string_literal: true
class Mutations::CreatePage < Mutations::BaseMutation
  description "Create a new page."
  field :page, Types::PageType, hash_key: :page, null: false, description: "The page that was created."

  argument :page, Types::PageInputType, required: true, description: "The page to create."

  authorize_create_cms_model :pages

  def resolve(**args)
    page = cms_parent.pages.create!(args[:page].to_h)

    { page: }
  end
end
