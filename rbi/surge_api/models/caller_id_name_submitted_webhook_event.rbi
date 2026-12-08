# typed: strong

module SurgeAPI
  module Models
    class CallerIDNameSubmittedWebhookEvent < SurgeAPI::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            SurgeAPI::CallerIDNameSubmittedWebhookEvent,
            SurgeAPI::Internal::AnyHash
          )
        end

      # The ID of the account in which this event occurred
      sig { returns(String) }
      attr_accessor :account_id

      # The data associated with the event
      sig { returns(SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(
          data: SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data::OrHash
        ).void
      end
      attr_writer :data

      # The timestamp when this event occurred, in ISO8601 format
      sig { returns(Time) }
      attr_accessor :timestamp

      # The type of the event. Always `caller_id_name.submitted` for this event.
      sig { returns(Symbol) }
      attr_accessor :type

      sig do
        params(
          account_id: String,
          data: SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data::OrHash,
          timestamp: Time,
          type: Symbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The ID of the account in which this event occurred
        account_id:,
        # The data associated with the event
        data:,
        # The timestamp when this event occurred, in ISO8601 format
        timestamp:,
        # The type of the event. Always `caller_id_name.submitted` for this event.
        type: :"caller_id_name.submitted"
      )
      end

      sig do
        override.returns(
          {
            account_id: String,
            data: SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data,
            timestamp: Time,
            type: Symbol
          }
        )
      end
      def to_hash
      end

      class Data < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data,
              SurgeAPI::Internal::AnyHash
            )
          end

        # The caller ID name registration ID
        sig { returns(String) }
        attr_accessor :id

        # The registered caller ID name
        sig { returns(String) }
        attr_accessor :display_name

        # The registration status. Always `in_review` for this event.
        sig do
          returns(
            SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        # The data associated with the event
        sig do
          params(
            id: String,
            display_name: String,
            status:
              SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data::Status::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The caller ID name registration ID
          id:,
          # The registered caller ID name
          display_name:,
          # The registration status. Always `in_review` for this event.
          status:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              display_name: String,
              status:
                SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data::Status::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # The registration status. Always `in_review` for this event.
        module Status
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data::Status
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_REVIEW =
            T.let(
              :in_review,
              SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                SurgeAPI::CallerIDNameSubmittedWebhookEvent::Data::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
