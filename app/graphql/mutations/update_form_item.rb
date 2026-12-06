# frozen_string_literal: true
class Mutations::UpdateFormItem < Mutations::BaseMutation
  description "Update an existing form item."
  field :form_item,
        Types::FormItemType,
        hash_key: :form_item,
        null: false,
        description: "The form item that was updated."

  argument :form_item,
           Types::FormItemInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the form item."
  argument :id, ID, required: false, description: "The ID of the form item to update."

  load_and_authorize_model_with_id FormItem, :id, :update

  def resolve(**args)
    form_item.update!(args[:form_item].to_h)

    { form_item: }
  end
end
