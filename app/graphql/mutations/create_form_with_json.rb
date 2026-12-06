# frozen_string_literal: true
class Mutations::CreateFormWithJSON < Mutations::BaseMutation
  description "Create a new form."
  field :form, Types::FormType, hash_key: :form, null: false, description: "The form that was created."

  argument :form_json, String, required: true, camelize: false, description: "The form, as JSON."
  argument :form_type, Types::FormTypeType, required: true, camelize: false, description: "The type of form to create."

  authorize_create_convention_associated_model :forms

  def resolve(form_json:, form_type:)
    form = context[:convention].forms.create!(form_type:)
    ImportFormContentService.new(form:, content: JSON.parse(form_json)).call!

    { form: }
  end
end
