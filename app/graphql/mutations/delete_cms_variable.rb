# frozen_string_literal: true
class Mutations::DeleteCmsVariable < Mutations::BaseMutation
  description "Delete a CMS variable."
  field :cms_variable,
        Types::CmsVariable,
        hash_key: :cms_variable,
        null: false,
        camelize: false,
        description: "The cms variable that was deleted."

  argument :key, String, required: true, description: "The key of the CMS variable to delete."

  load_and_authorize_cms_model :cms_variables, :key, :destroy

  def resolve(**_args)
    cms_variable.destroy!

    { cms_variable: }
  end
end
