# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::BlockedContacts#create
    class BlockedContact < SurgeAPI::Internal::Type::BaseModel
      # @!attribute id
      #   Unique identifier for the block.
      #
      #   @return [String]
      required :id, String

      # @!attribute created_at
      #   When the block was created.
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute phone_number
      #   The blocked phone number in E.164 format.
      #
      #   @return [String]
      required :phone_number, String

      # @!attribute reason
      #   An optional explanation for the block.
      #
      #   @return [String, nil]
      required :reason, String, nil?: true

      # @!method initialize(id:, created_at:, phone_number:, reason:)
      #   An account-level block on incoming communication from a phone number.
      #
      #   @param id [String] Unique identifier for the block.
      #
      #   @param created_at [Time] When the block was created.
      #
      #   @param phone_number [String] The blocked phone number in E.164 format.
      #
      #   @param reason [String, nil] An optional explanation for the block.
    end
  end
end
