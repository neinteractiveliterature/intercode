# frozen_string_literal: true
class Mutations::MoveFormSection < Mutations::BaseMutation
  description "Move form section."
  field :form, Types::FormType, hash_key: :form, null: false, description: "The form that was moved."
  field :form_section,
        Types::FormSectionType,
        hash_key: :form_section,
        null: false,
        description: "The form section that was moved."

  argument :destination_index,
           Integer,
           required: true,
           camelize: false,
           description: "The position to move the item to."
  argument :id, ID, required: false, description: "The ID of the form section to move."

  load_and_authorize_model_with_id FormSection, :id, :update

  def resolve(destination_index: nil, **_args)
    form_section.insert_at(destination_index + 1)
    { form: form_section.form, form_section: }
  end
end
