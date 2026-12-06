# frozen_string_literal: true
class Mutations::DeleteForm < Mutations::BaseMutation
  description "Delete a form."
  field :form, Types::FormType, hash_key: :form, null: false, description: "The form that was deleted."

  argument :id, ID, required: false, description: "The ID of the form to delete."

  load_and_authorize_convention_associated_model :forms, :id, :destroy

  def resolve(**_args)
    form.destroy!
    { form: }
  end
end
