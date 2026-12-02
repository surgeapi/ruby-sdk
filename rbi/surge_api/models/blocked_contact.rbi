# typed: strong

module SurgeAPI
  module Models
    class BlockedContact < SurgeAPI::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(SurgeAPI::BlockedContact, SurgeAPI::Internal::AnyHash)
        end

      # Unique identifier for the block.
      sig { returns(String) }
      attr_accessor :id

      # When the block was created.
      sig { returns(Time) }
      attr_accessor :created_at

      # The blocked phone number in E.164 format.
      sig { returns(String) }
      attr_accessor :phone_number

      # An optional explanation for the block.
      sig { returns(T.nilable(String)) }
      attr_accessor :reason

      # An account-level block on incoming communication from a phone number.
      sig do
        params(
          id: String,
          created_at: Time,
          phone_number: String,
          reason: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # Unique identifier for the block.
        id:,
        # When the block was created.
        created_at:,
        # The blocked phone number in E.164 format.
        phone_number:,
        # An optional explanation for the block.
        reason:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            created_at: Time,
            phone_number: String,
            reason: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end
