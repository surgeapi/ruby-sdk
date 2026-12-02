# typed: strong

module SurgeAPI
  module Models
    class BlockedContactCreateParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            SurgeAPI::BlockedContactCreateParams,
            SurgeAPI::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :account_id

      # The phone number to block. Stored in normalized E.164 format.
      sig { returns(String) }
      attr_accessor :phone_number

      # An optional explanation for the block.
      sig { returns(T.nilable(String)) }
      attr_accessor :reason

      sig do
        params(
          account_id: String,
          phone_number: String,
          reason: T.nilable(String),
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        account_id:,
        # The phone number to block. Stored in normalized E.164 format.
        phone_number:,
        # An optional explanation for the block.
        reason: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            account_id: String,
            phone_number: String,
            reason: T.nilable(String),
            request_options: SurgeAPI::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
