# frozen_string_literal: true
class Mutations::DeleteCmsGraphqlQuery < Mutations::BaseMutation
  description "Delete a CMS graphql query."
  field :query,
        Types::CmsGraphqlQueryType,
        hash_key: :query,
        null: false,
        description: "The root query, for refetching data after this change."

  argument :id, ID, required: false, description: "The ID of the CMS graphql query to delete."

  load_and_authorize_cms_model :cms_graphql_queries, :id, :destroy

  def resolve(**_args)
    cms_graphql_query.destroy!
    { query: cms_graphql_query }
  end
end
