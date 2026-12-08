# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::PhoneNumbers#update
    class PhoneNumberUpdateParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      # @!attribute id
      #   The ID of the phone number to update.
      #
      #   @return [String]
      required :id, String

      # @!attribute caller_id_name_id
      #   The outbound caller ID name registration ID (`cin_...`) from the same account.
      #   Use null to clear the assignment. Assignment requires an eligible US local
      #   number that is active, fully provisioned, and unreleased.
      #
      #   @return [String, nil]
      optional :caller_id_name_id, String, nil?: true

      # @!attribute campaign_id
      #   Campaign ID to attach this number to (`cpn_...`).
      #
      #   @return [String, nil]
      optional :campaign_id, String

      # @!attribute metadata
      #   Set of key-value pairs that will be stored with the object.
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :metadata, SurgeAPI::Internal::Type::HashOf[String]

      # @!attribute name
      #   A human-readable name for the phone number.
      #
      #   @return [String, nil]
      optional :name, String

      # @!method initialize(id:, caller_id_name_id: nil, campaign_id: nil, metadata: nil, name: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {SurgeAPI::Models::PhoneNumberUpdateParams} for more details.
      #
      #   @param id [String] The ID of the phone number to update.
      #
      #   @param caller_id_name_id [String, nil] The outbound caller ID name registration ID (`cin_...`) from the same account. U
      #
      #   @param campaign_id [String] Campaign ID to attach this number to (`cpn_...`).
      #
      #   @param metadata [Hash{Symbol=>String}] Set of key-value pairs that will be stored with the object.
      #
      #   @param name [String] A human-readable name for the phone number.
      #
      #   @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
