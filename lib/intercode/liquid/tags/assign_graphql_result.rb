# frozen_string_literal: true
module Intercode
  module Liquid
    module Tags
      # Runs a given GraphQL query (defined in the CMS tab "GraphQL queries") and assigns the
      # result to a variable.
      #
      # @liquid_tag_name assign_graphql_result
      class AssignGraphqlResult < ::Liquid::Tag
        SYNTAX = /(#{::Liquid::VariableSignature}+)\s*=\s*(\w+)(\((\w+: #{::Liquid::VariableSignature}+,?)*\))?\s*/om

        attr_reader :destination_variable, :query_identifier, :variable_defs

        def initialize(tag_name, args, _options)
          super

          match = SYNTAX.match(args)
          raise SyntaxError, "Invalid assign_graphql_result syntax" unless match

          @destination_variable = match[1]
          @query_identifier = match[2]
          @variable_defs =
            if match[4]
              match[4]
                .split(",")
                .each_with_object({}) do |variable_def, hash|
                  variable_name, from = variable_def.split(":").map(&:strip)
                  hash[variable_name] = from
                end
            else
              {}
            end
        end

        def render(context)
          cms_graphql_query =
            CmsGraphqlQuery.find_by(parent: context["convention"].convention, identifier: query_identifier)

          variables = variable_defs.transform_values { |variable_name| context[variable_name] }

          result = cms_graphql_query.execute(context: graphql_context(context), variables: variables)
          hash_result = result.to_h

          context.scopes.last[destination_variable] = hash_result["data"]
          format_result_errors(hash_result)
        end

        def blank?
          true
        end

        def graphql_context(context)
          if context.registers["controller"]
            GraphqlController::Context.new(context.registers["controller"], query_from_liquid: true)
          else
            signed_out_graphql_context(context)
          end
        end

        # Pages are also rendered outside of a web request (e.g. for the search index and for notification emails).
        # What comes out is stored or sent to other people, so the query sees only what a signed-out visitor would.
        def signed_out_graphql_context(context)
          cms_parent = context.registers["parent"]
          convention = cms_parent if cms_parent.is_a?(Convention)
          timezone =
            convention&.timezone_mode == "convention_local" ? convention.timezone : context.registers[:timezone]
          rendering_context =
            CmsRenderingContext.new(cms_parent:, controller: nil, timezone:, assigns: { "convention" => convention })

          {
            convention:,
            current_user: nil,
            pundit_user: AuthorizationInfo.new(nil, nil),
            user_con_profile: nil,
            cadmus_renderer: rendering_context.cadmus_renderer,
            timezone_for_request: timezone,
            query_from_liquid: true
          }
        end

        def format_result_errors(result)
          hash_result = result.to_h

          result_errors =
            hash_result["errors"]&.reject do |err|
              hash_result["data"].present? && err["extensions"] &&
                %w[NOT_AUTHENTICATED NOT_AUTHORIZED].include?(err["extensions"]["code"])
            end
          return "" if result_errors.blank?

          result_errors.map { |error| format_error(error) }.uniq.join(", ")
        end

        def format_error(error)
          path = error["path"].map { |entry| entry.is_a?(Integer) ? "[#{entry}]" : entry }.join(".").gsub(".[", "[")
          "#{path}: #{error["message"]}"
        end
      end
    end
  end
end

Liquid::Template.register_tag("assign_graphql_result", Intercode::Liquid::Tags::AssignGraphqlResult)
