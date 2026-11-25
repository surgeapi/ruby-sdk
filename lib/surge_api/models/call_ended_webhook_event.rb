# frozen_string_literal: true

module SurgeAPI
  module Models
    class CallEndedWebhookEvent < SurgeAPI::Internal::Type::BaseModel
      # @!attribute account_id
      #   The ID of the account in which this event occurred
      #
      #   @return [String]
      required :account_id, String

      # @!attribute data
      #   The data associated with the event
      #
      #   @return [SurgeAPI::Models::CallEndedWebhookEvent::Data]
      required :data, -> { SurgeAPI::CallEndedWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp when this event occurred, in ISO8601 format
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The type of the event. Always `call.ended` for this event.
      #
      #   @return [Symbol, :"call.ended"]
      required :type, const: :"call.ended"

      # @!method initialize(account_id:, data:, timestamp:, type: :"call.ended")
      #   @param account_id [String] The ID of the account in which this event occurred
      #
      #   @param data [SurgeAPI::Models::CallEndedWebhookEvent::Data] The data associated with the event
      #
      #   @param timestamp [Time] The timestamp when this event occurred, in ISO8601 format
      #
      #   @param type [Symbol, :"call.ended"] The type of the event. Always `call.ended` for this event.

      # @see SurgeAPI::Models::CallEndedWebhookEvent#data
      class Data < SurgeAPI::Internal::Type::BaseModel
        # @!attribute id
        #   The unique identifier for the call
        #
        #   @return [String]
        required :id, String

        # @!attribute contact
        #   A contact who has consented to receive messages
        #
        #   @return [SurgeAPI::Models::Contact]
        required :contact, -> { SurgeAPI::Contact }

        # @!attribute duration
        #   The duration of the call in seconds
        #
        #   @return [Integer]
        required :duration, Integer

        # @!attribute initiated_at
        #   When the call was initiated
        #
        #   @return [Time]
        required :initiated_at, Time

        # @!attribute status
        #   The status of the call. `blocked` means the account's blocked contacts list
        #   rejected the caller before answering, with zero duration and zero billable
        #   minutes. For inbound embedded-phone calls, `no_answer` means no embedded user
        #   answered, even if the caller reached voicemail.
        #
        #   @return [Symbol, SurgeAPI::Models::CallEndedWebhookEvent::Data::Status]
        required :status, enum: -> { SurgeAPI::CallEndedWebhookEvent::Data::Status }

        # @!attribute from
        #   The E.164 phone number of the caller
        #
        #   @return [String, nil]
        optional :from, String, nil?: true

        # @!attribute phone_number_id
        #   The Surge phone number ID (e.g. pn\_...)
        #
        #   @return [String, nil]
        optional :phone_number_id, String, nil?: true

        # @!attribute to
        #   The E.164 phone number of the callee
        #
        #   @return [String, nil]
        optional :to, String, nil?: true

        # @!method initialize(id:, contact:, duration:, initiated_at:, status:, from: nil, phone_number_id: nil, to: nil)
        #   Some parameter documentations has been truncated, see
        #   {SurgeAPI::Models::CallEndedWebhookEvent::Data} for more details.
        #
        #   The data associated with the event
        #
        #   @param id [String] The unique identifier for the call
        #
        #   @param contact [SurgeAPI::Models::Contact] A contact who has consented to receive messages
        #
        #   @param duration [Integer] The duration of the call in seconds
        #
        #   @param initiated_at [Time] When the call was initiated
        #
        #   @param status [Symbol, SurgeAPI::Models::CallEndedWebhookEvent::Data::Status] The status of the call. `blocked` means the account's blocked contacts list reje
        #
        #   @param from [String, nil] The E.164 phone number of the caller
        #
        #   @param phone_number_id [String, nil] The Surge phone number ID (e.g. pn\_...)
        #
        #   @param to [String, nil] The E.164 phone number of the callee

        # The status of the call. `blocked` means the account's blocked contacts list
        # rejected the caller before answering, with zero duration and zero billable
        # minutes. For inbound embedded-phone calls, `no_answer` means no embedded user
        # answered, even if the caller reached voicemail.
        #
        # @see SurgeAPI::Models::CallEndedWebhookEvent::Data#status
        module Status
          extend SurgeAPI::Internal::Type::Enum

          BLOCKED = :blocked
          BUSY = :busy
          CANCELED = :canceled
          COMPLETED = :completed
          FAILED = :failed
          IN_PROGRESS = :in_progress
          MISSED = :missed
          NO_ANSWER = :no_answer
          QUEUED = :queued
          RINGING = :ringing

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
