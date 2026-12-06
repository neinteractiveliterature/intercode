# frozen_string_literal: true
class Mutations::UpdatePage < Mutations::BaseMutation
  description "Update an existing page."
  field :page, Types::PageType, hash_key: :page, null: false, description: "The page that was updated."

  argument :id, ID, required: false, description: "The ID of the page to update."
  argument :page, Types::PageInputType, required: true, description: "The new attributes for the page."

  load_and_authorize_cms_model :pages, :id, :update

  def resolve(**args)
    page.update!(args[:page].to_h)

    { page: }
  end
end
