# frozen_string_literal: true
class Mutations::UpdateCmsPartial < Mutations::BaseMutation
  description "Update an existing CMS partial."
  field :cms_partial,
        Types::CmsPartialType,
        hash_key: :cms_partial,
        null: false,
        description: "The cms partial that was updated."

  argument :cms_partial,
           Types::CmsPartialInputType,
           required: true,
           camelize: false,
           description: "The cms partial to update."
  argument :id, ID, required: false, description: "The ID of the CMS partial to update."

  load_and_authorize_cms_model :cms_partials, :id, :update

  def resolve(**args)
    cms_partial.update!(args[:cms_partial].to_h)

    { cms_partial: }
  end
end
