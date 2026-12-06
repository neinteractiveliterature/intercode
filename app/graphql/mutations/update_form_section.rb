# frozen_string_literal: true
class Mutations::UpdateFormSection < Mutations::BaseMutation
  description "Update an existing form section."
  field :form_section,
        Types::FormSectionType,
        hash_key: :form_section,
        null: false,
        description: "The form section that was updated."

  argument :form_section,
           Types::FormSectionInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the form section."
  argument :id, ID, required: false, description: "The ID of the form section to update."

  load_and_authorize_model_with_id FormSection, :id, :update

  def resolve(**args)
    form_section.update!(args[:form_section].to_h)

    { form_section: }
  end
end
