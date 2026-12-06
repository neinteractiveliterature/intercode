# frozen_string_literal: true
class Mutations::DeletePage < Mutations::BaseMutation
  description "Delete a page."
  field :page, Types::PageType, hash_key: :page, null: false, description: "The page that was deleted."

  argument :id, ID, required: false, description: "The ID of the page to delete."

  load_and_authorize_cms_model :pages, :id, :destroy

  def resolve(**_args)
    page.destroy!
    { page: }
  end
end
