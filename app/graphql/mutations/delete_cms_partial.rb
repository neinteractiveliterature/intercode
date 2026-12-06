# frozen_string_literal: true
class Mutations::DeleteCmsPartial < Mutations::BaseMutation
  description "Delete a CMS partial."
  field :cms_partial,
        Types::CmsPartialType,
        hash_key: :cms_partial,
        null: false,
        description: "The cms partial that was deleted."

  argument :id, ID, required: false, description: "The ID of the CMS partial to delete."

  load_and_authorize_cms_model :cms_partials, :id, :destroy

  def resolve(**_args)
    cms_partial.destroy!
    { cms_partial: }
  end
end
