# frozen_string_literal: true
class Mutations::SetCmsVariable < Mutations::BaseMutation
  description "Set cms variable."
  field :cms_variable,
        Types::CmsVariable,
        hash_key: :cms_variable,
        null: false,
        camelize: false,
        description: "The cms variable that was set."

  argument :cms_variable, Types::CmsVariableInput, required: true, camelize: false, description: "The cms variable."

  authorize_create_cms_model :cms_variables

  def resolve(cms_variable:)
    begin
      value = JSON.parse(cms_variable.value_json)
    rescue JSON::ParserError => e
      raise GraphQL::ExecutionError, "Invalid JSON: #{e.message}"
    end

    variable =
      if context[:convention]
        context[:convention].cms_variables.find_or_initialize_by(key: cms_variable.key)
      else
        CmsVariable.global.find_or_initialize_by(key: cms_variable.key)
      end
    variable.value = value
    variable.save!

    { cms_variable: variable }
  end
end
