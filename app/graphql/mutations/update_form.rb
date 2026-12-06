# frozen_string_literal: true
class Mutations::UpdateForm < Mutations::BaseMutation
  description "Update an existing form."
  field :form, Types::FormType, hash_key: :form, null: false, description: "The form that was updated."

  argument :form, Types::FormInputType, required: true, description: "The new attributes for the form."
  argument :id, ID, required: false, description: "The ID of the form to update."

  load_and_authorize_model_with_id Form, :id, :update

  def resolve(**args)
    form.update!(args[:form].to_h)

    { form: }
  end
end
