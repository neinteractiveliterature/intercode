# frozen_string_literal: true
class Mutations::UpdateCmsGraphqlQuery < Mutations::BaseMutation
  description "Update an existing CMS graphql query."
  field :query,
        Types::CmsGraphqlQueryType,
        hash_key: :query,
        null: false,
        description: "The root query, for refetching data after this change."

  argument :id, ID, required: false, description: "The ID of the CMS graphql query to update."
  argument :query, Types::CmsGraphqlQueryInputType, required: true, description: "The new attributes for the query."

  load_and_authorize_cms_model :cms_graphql_queries, :id, :update

  def resolve(**args)
    cms_graphql_query.update!(args[:query].to_h)
    { query: cms_graphql_query }
  end
end
