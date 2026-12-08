# typed: strong

module SurgeAPI
  module Models
    class CallerIDNameRejectedWebhookEvent < SurgeAPI::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            SurgeAPI::CallerIDNameRejectedWebhookEvent,
            SurgeAPI::Internal::AnyHash
          )
        end

      # The ID of the account in which this event occurred
      sig { returns(String) }
      attr_accessor :account_id

      # The data associated with the event
      sig { returns(SurgeAPI::CallerIDNameRejectedWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(
          data: SurgeAPI::CallerIDNameRejectedWebhookEvent::Data::OrHash
        ).void
      end
      attr_writer :data

      # The timestamp when this event occurred, in ISO8601 format
      sig { returns(Time) }
      attr_accessor :timestamp

      # The type of the event. Always `caller_id_name.rejected` for this event.
      sig { returns(Symbol) }
      attr_accessor :type

      sig do
        params(
          account_id: String,
          data: SurgeAPI::CallerIDNameRejectedWebhookEvent::Data::OrHash,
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
        # The type of the event. Always `caller_id_name.rejected` for this event.
        type: :"caller_id_name.rejected"
      )
      end

      sig do
        override.returns(
          {
            account_id: String,
            data: SurgeAPI::CallerIDNameRejectedWebhookEvent::Data,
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
              SurgeAPI::CallerIDNameRejectedWebhookEvent::Data,
              SurgeAPI::Internal::AnyHash
            )
          end

        # The caller ID name registration ID
        sig { returns(String) }
        attr_accessor :id

        # The registered caller ID name
        sig { returns(String) }
        attr_accessor :display_name

        # The registration status. Always `rejected` for this event.
        sig do
          returns(
            SurgeAPI::CallerIDNameRejectedWebhookEvent::Data::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        # The data associated with the event
        sig do
          params(
            id: String,
            display_name: String,
            status:
              SurgeAPI::CallerIDNameRejectedWebhookEvent::Data::Status::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The caller ID name registration ID
          id:,
          # The registered caller ID name
          display_name:,
          # The registration status. Always `rejected` for this event.
          status:
        )
        end

        sig do
          override.returns(
            {
              id: String,
              display_name: String,
              status:
                SurgeAPI::CallerIDNameRejectedWebhookEvent::Data::Status::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        # The registration status. Always `rejected` for this event.
        module Status
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                SurgeAPI::CallerIDNameRejectedWebhookEvent::Data::Status
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          REJECTED =
            T.let(
              :rejected,
              SurgeAPI::CallerIDNameRejectedWebhookEvent::Data::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                SurgeAPI::CallerIDNameRejectedWebhookEvent::Data::Status::TaggedSymbol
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
