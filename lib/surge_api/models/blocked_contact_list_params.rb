# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::BlockedContacts#list
    class BlockedContactListParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      # @!attribute account_id
      #
      #   @return [String]
      required :account_id, String

      # @!attribute after
      #
      #   @return [String, nil]
      optional :after, String

      # @!attribute before
      #
      #   @return [String, nil]
      optional :before, String

      # @!method initialize(account_id:, after: nil, before: nil, request_options: {})
      #   @param account_id [String]
      #   @param after [String]
      #   @param before [String]
      #   @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
