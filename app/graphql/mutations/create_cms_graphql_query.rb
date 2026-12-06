# frozen_string_literal: true
class Mutations::CreateCmsGraphqlQuery < Mutations::BaseMutation
  description "Create a new CMS graphql query."
  field :query,
        Types::CmsGraphqlQueryType,
        hash_key: :query,
        null: false,
        description: "The root query, for refetching data after this change."
  argument :query, Types::CmsGraphqlQueryInputType, required: true, description: "The CMS GraphQL query to create."

  authorize_create_cms_model :cms_graphql_queries

  def resolve(query:)
    { query: cms_parent.cms_graphql_queries.create!(query.to_h) }
  end
end
