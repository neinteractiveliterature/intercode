# frozen_string_literal: true
class Mutations::MoveFormItem < Mutations::BaseMutation
  description "Move form item."
  field :form_item, Types::FormItemType, hash_key: :form_item, null: false, description: "The form item that was moved."
  # rubocop:disable-next GraphQL/ExtractType
  field :form_section,
        Types::FormSectionType,
        hash_key: :form_section,
        null: false,
        description: "The form section that was moved."

  argument :destination_index,
           Integer,
           required: false,
           camelize: false,
           description: "The position to move the item to."
  argument :form_section_id, ID, required: false, camelize: true, description: "The ID of the form section."
  argument :id, ID, required: false, description: "The ID of the form item to move."

  load_and_authorize_model_with_id FormItem, :id, :update

  def resolve(form_section_id: nil, destination_index: nil, **_args)
    form_section = FormSection.find(form_section_id)
    unless form_section.form_id == form_item.form_section.form_id
      raise GraphQL::ExecutionError, "Destination form section must be in the same form"
    end

    form_item.update!(form_section:) unless form_section == form_item.form_section
    destination_index ? form_item.insert_at(destination_index + 1) : form_item.move_to_bottom

    { form_item:, form_section: }
  end
end
