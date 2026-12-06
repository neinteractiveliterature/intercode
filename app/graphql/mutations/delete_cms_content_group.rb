# frozen_string_literal: true
class Mutations::DeleteCmsContentGroup < Mutations::BaseMutation
  description "Delete a CMS content group."
  field :cms_content_group,
        Types::CmsContentGroupType,
        hash_key: :cms_content_group,
        null: false,
        description: "The cms content group that was deleted."

  argument :id, ID, required: false, description: "The ID of the CMS content group to delete."

  load_and_authorize_cms_model :cms_content_groups, :id, :destroy

  def resolve(**_args)
    cms_content_group.destroy!
    { cms_content_group: }
  end
end
