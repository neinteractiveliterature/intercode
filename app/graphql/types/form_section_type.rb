# frozen_string_literal: true
class Types::FormSectionType < Types::BaseObject
  description "A titled group of items on a form"
  authorize_record

  # rubocop:disable-next GraphQL/UnnecessaryFieldCamelize
  field :form,
        Types::FormType,
        association_model: FormSection,
        null: false,
        camelize: false,
        description: "The form containing this section"
  field :form_items,
        [Types::FormItemType],
        association_model: FormSection,
        null: false,
        camelize: false,
        description: "The items in this section"
  field :id, ID, null: false, description: "The ID of this form section"
  field :position, Int, null: false, description: "Where this section appears within its form"
  field :title, String, null: true, description: "The title of this section"

  field :preview_form_item, Types::FormItemType, resolve_each: true, null: false do
    argument :form_item,
             Types::FormItemInputType,
             required: true,
             description: "The fields to use for constructing the form item to preview."

    description <<~MARKDOWN
      Given a FormItemInput, returns a preview version of that form item within this section. This
      does not actually save the form item. This is mostly useful because of the
      `rendered_properties` field inside FormItem, which lets clients retrieve
      a rendered HTML version of the Liquid-enabled properties of the form item.
    MARKDOWN
  end

  each_resolver :preview_form_item do |record, _context, form_item:|
    FormItem.new(form_item.to_h.merge(id: 0, form_section: record, position: 1))
  end
end
