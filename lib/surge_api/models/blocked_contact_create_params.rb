# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::BlockedContacts#create
    class BlockedContactCreateParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      # @!attribute account_id
      #
      #   @return [String]
      required :account_id, String

      # @!attribute phone_number
      #   The phone number to block. Stored in normalized E.164 format.
      #
      #   @return [String]
      required :phone_number, String

      # @!attribute reason
      #   An optional explanation for the block.
      #
      #   @return [String, nil]
      optional :reason, String, nil?: true

      # @!method initialize(account_id:, phone_number:, reason: nil, request_options: {})
      #   @param account_id [String]
      #
      #   @param phone_number [String] The phone number to block. Stored in normalized E.164 format.
      #
      #   @param reason [String, nil] An optional explanation for the block.
      #
      #   @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
