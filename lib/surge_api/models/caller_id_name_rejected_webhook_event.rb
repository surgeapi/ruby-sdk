# frozen_string_literal: true

module SurgeAPI
  module Models
    class CallerIDNameRejectedWebhookEvent < SurgeAPI::Internal::Type::BaseModel
      # @!attribute account_id
      #   The ID of the account in which this event occurred
      #
      #   @return [String]
      required :account_id, String

      # @!attribute data
      #   The data associated with the event
      #
      #   @return [SurgeAPI::Models::CallerIDNameRejectedWebhookEvent::Data]
      required :data, -> { SurgeAPI::CallerIDNameRejectedWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp when this event occurred, in ISO8601 format
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The type of the event. Always `caller_id_name.rejected` for this event.
      #
      #   @return [Symbol, :"caller_id_name.rejected"]
      required :type, const: :"caller_id_name.rejected"

      # @!method initialize(account_id:, data:, timestamp:, type: :"caller_id_name.rejected")
      #   @param account_id [String] The ID of the account in which this event occurred
      #
      #   @param data [SurgeAPI::Models::CallerIDNameRejectedWebhookEvent::Data] The data associated with the event
      #
      #   @param timestamp [Time] The timestamp when this event occurred, in ISO8601 format
      #
      #   @param type [Symbol, :"caller_id_name.rejected"] The type of the event. Always `caller_id_name.rejected` for this event.

      # @see SurgeAPI::Models::CallerIDNameRejectedWebhookEvent#data
      class Data < SurgeAPI::Internal::Type::BaseModel
        # @!attribute id
        #   The caller ID name registration ID
        #
        #   @return [String]
        required :id, String

        # @!attribute display_name
        #   The registered caller ID name
        #
        #   @return [String]
        required :display_name, String

        # @!attribute status
        #   The registration status. Always `rejected` for this event.
        #
        #   @return [Symbol, SurgeAPI::Models::CallerIDNameRejectedWebhookEvent::Data::Status]
        required :status, enum: -> { SurgeAPI::CallerIDNameRejectedWebhookEvent::Data::Status }

        # @!method initialize(id:, display_name:, status:)
        #   The data associated with the event
        #
        #   @param id [String] The caller ID name registration ID
        #
        #   @param display_name [String] The registered caller ID name
        #
        #   @param status [Symbol, SurgeAPI::Models::CallerIDNameRejectedWebhookEvent::Data::Status] The registration status. Always `rejected` for this event.

        # The registration status. Always `rejected` for this event.
        #
        # @see SurgeAPI::Models::CallerIDNameRejectedWebhookEvent::Data#status
        module Status
          extend SurgeAPI::Internal::Type::Enum

          REJECTED = :rejected

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
