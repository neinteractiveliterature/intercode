# frozen_string_literal: true
class Mutations::CreateFormSection < Mutations::BaseMutation
  description "Create a new form section."
  field :form_section,
        Types::FormSectionType,
        hash_key: :form_section,
        null: false,
        description: "The form section that was created."

  argument :form_id, ID, required: false, camelize: true, description: "The ID of the form."
  argument :form_section,
           Types::FormSectionInputType,
           required: true,
           camelize: false,
           description: "The form section to create."

  attr_reader :form_section

  def authorized?(args)
    form = Form.find(args[:form_id])
    @form_section = form.form_sections.new(args[:form_section].to_h)
    self.class.check_authorization(policy(form_section), :create)
  end

  def resolve(**_args)
    form_section.save!
    { form_section: }
  end
end
