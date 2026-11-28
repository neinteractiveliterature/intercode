# frozen_string_literal: true
class Types::CmsGraphqlQueryType < Types::BaseObject
  description "A saved GraphQL query that CMS content can run"
  field :admin_notes,
        String,
        null: true,
        description: "Notes about this query, visible only to people who can edit it" do
    authorize_action :update
  end
  field :current_ability_can_delete,
        Boolean,
        resolve_batch: :batch_current_ability_can_delete,
        null: false,
        description: "Whether you can delete this query"
  # rubocop:disable-next GraphQL/ExtractType
  field :current_ability_can_update,
        Boolean,
        resolve_batch: :batch_current_ability_can_update,
        null: false,
        description: "Whether you can edit this query"
  field :id, ID, null: false, description: "The ID of this query"
  field :identifier, String, null: false, description: "The name CMS content uses to refer to this query"
  field :query, String, null: false, description: "The GraphQL document"

  model_permission_resolver :current_ability_can_update, CmsGraphqlQuery, :update

  model_permission_resolver :current_ability_can_delete, CmsGraphqlQuery, :destroy
end
