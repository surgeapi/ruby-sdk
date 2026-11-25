# frozen_string_literal: true

module SurgeAPI
  module Models
    class CallFlowEventCreatedWebhookEvent < SurgeAPI::Internal::Type::BaseModel
      # @!attribute account_id
      #   The ID of the account in which this event occurred
      #
      #   @return [String]
      required :account_id, String

      # @!attribute data
      #   The data associated with the event
      #
      #   @return [SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data]
      required :data, -> { SurgeAPI::CallFlowEventCreatedWebhookEvent::Data }

      # @!attribute timestamp
      #   The timestamp when this event occurred, in ISO8601 format
      #
      #   @return [Time]
      required :timestamp, Time

      # @!attribute type
      #   The type of the event. Always `call_flow_event.created` for this event.
      #
      #   @return [Symbol, :"call_flow_event.created"]
      required :type, const: :"call_flow_event.created"

      # @!method initialize(account_id:, data:, timestamp:, type: :"call_flow_event.created")
      #   @param account_id [String] The ID of the account in which this event occurred
      #
      #   @param data [SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data] The data associated with the event
      #
      #   @param timestamp [Time] The timestamp when this event occurred, in ISO8601 format
      #
      #   @param type [Symbol, :"call_flow_event.created"] The type of the event. Always `call_flow_event.created` for this event.

      # @see SurgeAPI::Models::CallFlowEventCreatedWebhookEvent#data
      class Data < SurgeAPI::Internal::Type::BaseModel
        # @!attribute call
        #   The inbound call that reached the node
        #
        #   @return [SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data::Call]
        required :call, -> { SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call }

        # @!attribute call_flow
        #   The published call flow version used for this call
        #
        #   @return [SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data::CallFlow]
        required :call_flow, -> { SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::CallFlow }

        # @!attribute inputs
        #   The latest matched gather result for each IVR node, keyed by node ID
        #
        #   @return [Hash{Symbol=>SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data::Input}]
        required :inputs,
                 -> { SurgeAPI::Internal::Type::HashOf[SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Input] }

        # @!attribute metadata
        #   Metadata configured on the node, or an empty object
        #
        #   @return [Hash{Symbol=>String, Float, Boolean, nil}]
        required :metadata,
                 -> { SurgeAPI::Internal::Type::HashOf[union: SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Metadata, nil?: true] }

        # @!attribute name
        #   The event name configured on the node
        #
        #   @return [String]
        required :name, String

        # @!method initialize(call:, call_flow:, inputs:, metadata:, name:)
        #   The data associated with the event
        #
        #   @param call [SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data::Call] The inbound call that reached the node
        #
        #   @param call_flow [SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data::CallFlow] The published call flow version used for this call
        #
        #   @param inputs [Hash{Symbol=>SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data::Input}] The latest matched gather result for each IVR node, keyed by node ID
        #
        #   @param metadata [Hash{Symbol=>String, Float, Boolean, nil}] Metadata configured on the node, or an empty object
        #
        #   @param name [String] The event name configured on the node

        # @see SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data#call
        class Call < SurgeAPI::Internal::Type::BaseModel
          # @!attribute id
          #   The unique identifier for the call
          #
          #   @return [String]
          required :id, String

          # @!attribute contact
          #
          #   @return [SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data::Call::Contact]
          required :contact, -> { SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call::Contact }

          # @!attribute from
          #   The caller's E.164 number
          #
          #   @return [String, nil]
          required :from, String, nil?: true

          # @!attribute initiated_at
          #
          #   @return [Time]
          required :initiated_at, Time

          # @!attribute phone_number_id
          #   The Surge phone number ID
          #
          #   @return [String, nil]
          required :phone_number_id, String, nil?: true

          # @!attribute to
          #   The Surge number called
          #
          #   @return [String, nil]
          required :to, String, nil?: true

          # @!method initialize(id:, contact:, from:, initiated_at:, phone_number_id:, to:)
          #   The inbound call that reached the node
          #
          #   @param id [String] The unique identifier for the call
          #
          #   @param contact [SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data::Call::Contact]
          #
          #   @param from [String, nil] The caller's E.164 number
          #
          #   @param initiated_at [Time]
          #
          #   @param phone_number_id [String, nil] The Surge phone number ID
          #
          #   @param to [String, nil] The Surge number called

          # @see SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data::Call#contact
          class Contact < SurgeAPI::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute email
            #
            #   @return [String, nil]
            required :email, String, nil?: true

            # @!attribute first_name
            #
            #   @return [String, nil]
            required :first_name, String, nil?: true

            # @!attribute last_name
            #
            #   @return [String, nil]
            required :last_name, String, nil?: true

            # @!attribute metadata
            #
            #   @return [Hash{Symbol=>Object}]
            required :metadata, SurgeAPI::Internal::Type::HashOf[SurgeAPI::Internal::Type::Unknown]

            # @!attribute phone_number
            #
            #   @return [String]
            required :phone_number, String

            # @!method initialize(id:, email:, first_name:, last_name:, metadata:, phone_number:)
            #   @param id [String]
            #   @param email [String, nil]
            #   @param first_name [String, nil]
            #   @param last_name [String, nil]
            #   @param metadata [Hash{Symbol=>Object}]
            #   @param phone_number [String]
          end
        end

        # @see SurgeAPI::Models::CallFlowEventCreatedWebhookEvent::Data#call_flow
        class CallFlow < SurgeAPI::Internal::Type::BaseModel
          # @!attribute id
          #   The call flow ID
          #
          #   @return [String]
          required :id, String

          # @!attribute version
          #
          #   @return [Integer]
          required :version, Integer

          # @!method initialize(id:, version:)
          #   The published call flow version used for this call
          #
          #   @param id [String] The call flow ID
          #
          #   @param version [Integer]
        end

        class Input < SurgeAPI::Internal::Type::BaseModel
          # @!attribute digits
          #   Digits entered by the caller
          #
          #   @return [String, nil]
          required :digits, String, nil?: true

          # @!attribute option
          #   Matched option key
          #
          #   @return [String, nil]
          required :option, String, nil?: true

          # @!attribute speech
          #   Recognized speech
          #
          #   @return [String, nil]
          required :speech, String, nil?: true

          # @!method initialize(digits:, option:, speech:)
          #   @param digits [String, nil] Digits entered by the caller
          #
          #   @param option [String, nil] Matched option key
          #
          #   @param speech [String, nil] Recognized speech
        end

        module Metadata
          extend SurgeAPI::Internal::Type::Union

          variant String

          variant Float

          variant SurgeAPI::Internal::Type::Boolean

          variant NilClass

          # @!method self.variants
          #   @return [Array(String, Float, Boolean, nil)]
        end
      end
    end
  end
end
