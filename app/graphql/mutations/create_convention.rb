# frozen_string_literal: true
class Mutations::CreateConvention < Mutations::BaseMutation
  description "Create a new convention."
  include ScheduledValueInputs

  field :convention,
        Types::ConventionType,
        hash_key: :convention,
        null: false,
        description: "The convention that was created."

  argument :clone_convention_id,
           ID,
           required: false,
           camelize: true,
           description: "The ID of an existing convention to copy settings and content from, if any."
  argument :cms_content_set_name,
           String,
           required: false,
           camelize: false,
           description: "The name of the CMS content set to load."
  argument :convention, Types::ConventionInputType, required: true, description: "The convention to create."
  argument :organization_id, ID, required: false, camelize: true, description: "The ID of the organization."

  define_authorization_check { |_args| policy(Convention.new).create? }

  def resolve(convention:, clone_convention_id: nil, cms_content_set_name: nil, organization_id: nil)
    convention_data = convention.to_h.merge("organization_id" => organization_id, "updated_by" => current_user)
    if convention.maximum_event_signups
      convention_data["maximum_event_signups"] = process_scheduled_value_input(convention.maximum_event_signups)
    end

    if clone_convention_id
      source_convention = Convention.find(clone_convention_id)
      result = CloneConventionService.new(source_convention:, new_convention_attributes: convention_data).call!
      new_convention = result.convention
    else
      new_convention = Convention.create!(convention_data)
      LoadCmsContentSetService.new(convention: new_convention, content_set_name: cms_content_set_name).call!
    end

    { convention: new_convention }
  end
end
