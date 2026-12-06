# frozen_string_literal: true
class Mutations::CreateFormItem < Mutations::BaseMutation
  description "Create a new form item."
  field :form_item,
        Types::FormItemType,
        hash_key: :form_item,
        null: false,
        description: "The form item that was created."

  argument :form_item,
           Types::FormItemInputType,
           required: true,
           camelize: false,
           description: "The form item to create."
  argument :form_section_id, ID, required: false, camelize: true, description: "The ID of the form section."

  attr_reader :form_item

  def authorized?(args)
    form_section = FormSection.find(args[:form_section_id])
    @form_item = form_section.form_items.new(args[:form_item].to_h)
    self.class.check_authorization(policy(form_item), :create)
  end

  def resolve(**_args)
    form_item.save!
    { form_item: }
  end
end
