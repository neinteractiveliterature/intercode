# frozen_string_literal: true
class Mutations::UpdateFormWithJSON < Mutations::BaseMutation
  description "Update an existing form."
  field :form, Types::FormType, hash_key: :form, null: false, description: "The form that was updated."

  argument :form_json, String, required: true, camelize: false, description: "The form, as JSON."
  argument :id, ID, required: false, description: "The ID of the form to update."

  load_and_authorize_convention_associated_model :forms, :id, :update

  def resolve(**args)
    ImportFormContentService.new(form:, content: JSON.parse(args[:form_json])).call!

    { form: }
  end
end
