# frozen_string_literal: true
class Types::CmsVariable < Types::BaseObject
  description "A named value that CMS content can read"
  field :current_ability_can_delete,
        Boolean,
        resolve_batch: :batch_current_ability_can_delete,
        null: false,
        description: "Whether you can delete this variable"
  # rubocop:disable-next GraphQL/ExtractType
  field :current_ability_can_update,
        Boolean,
        resolve_batch: :batch_current_ability_can_update,
        null: false,
        description: "Whether you can edit this variable"
  field :id, ID, null: false, description: "The ID of this variable"
  field :key, String, null: false, description: "The name of this variable"
  field :value_json, String, resolve_each: true, null: false, camelize: false, description: "The value, encoded as JSON"

  model_permission_resolver :current_ability_can_update, ::CmsVariable, :update

  model_permission_resolver :current_ability_can_delete, ::CmsVariable, :destroy

  each_resolver :value_json do |record, _context|
    record.value.to_json
  end
end
