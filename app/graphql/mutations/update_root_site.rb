# frozen_string_literal: true
class Mutations::UpdateRootSite < Mutations::BaseMutation
  description "Update an existing root site."
  field :root_site,
        Types::RootSiteType,
        hash_key: :root_site,
        null: false,
        camelize: false,
        description: "The root site that was updated."

  argument :root_site,
           Types::RootSiteInputType,
           required: true,
           camelize: false,
           description: "The new attributes for the root site."

  attr_reader :root_site_instance

  define_authorization_check do |_args|
    @root_site_instance = RootSite.instance
    policy(root_site_instance).update?
  end

  def resolve(root_site:)
    root_site_instance.update!(root_site.to_h)
    { root_site: root_site_instance }
  end
end
