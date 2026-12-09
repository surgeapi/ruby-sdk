# frozen_string_literal: true

module SurgeAPI
  module Models
    class NumberImportFailedWebhookEvent < SurgeAPI::Internal::Type::BaseModel
      # @!attribute account_id
      #   The ID of the account in which this event occurred
      #
      #   @return [String]
      required :account_id, String

      # @!attribute data
      #   The data associated with the event
      #
      #   @return [SurgeAPI::Models::NumberImportFailedWebhookEvent::Data]
      required :data, -> { SurgeAPI::NumberImportFailedWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp when this event occurred, in ISO8601 format
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The type of the event. Always `number_import.failed` for this event.
      #
      #   @return [Symbol, :"number_import.failed"]
      required :type, const: :"number_import.failed"

      # @!method initialize(account_id:, data:, timestamp:, type: :"number_import.failed")
      #   @param account_id [String] The ID of the account in which this event occurred
      #
      #   @param data [SurgeAPI::Models::NumberImportFailedWebhookEvent::Data] The data associated with the event
      #
      #   @param timestamp [Time] The timestamp when this event occurred, in ISO8601 format
      #
      #   @param type [Symbol, :"number_import.failed"] The type of the event. Always `number_import.failed` for this event.

      # @see SurgeAPI::Models::NumberImportFailedWebhookEvent#data
      class Data < SurgeAPI::Internal::Type::BaseModel
        # @!attribute id
        #   The unique identifier for the import request
        #
        #   @return [String]
        required :id, String

        # @!attribute failure_reason
        #   The customer-visible reason the import could not be completed
        #
        #   @return [String]
        required :failure_reason, String

        # @!attribute phone_numbers
        #   The E.164 phone numbers in the import request
        #
        #   @return [Array<String>]
        required :phone_numbers, SurgeAPI::Internal::Type::ArrayOf[String]

        # @!method initialize(id:, failure_reason:, phone_numbers:)
        #   The data associated with the event
        #
        #   @param id [String] The unique identifier for the import request
        #
        #   @param failure_reason [String] The customer-visible reason the import could not be completed
        #
        #   @param phone_numbers [Array<String>] The E.164 phone numbers in the import request
      end
    end
  end
end
