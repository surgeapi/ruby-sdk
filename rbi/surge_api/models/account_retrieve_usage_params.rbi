# typed: strong

module SurgeAPI
  module Models
    class AccountRetrieveUsageParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            SurgeAPI::AccountRetrieveUsageParams,
            SurgeAPI::Internal::AnyHash
          )
        end

      # ID of the account.
      sig { returns(String) }
      attr_accessor :account_id

      # Exclusive end of the window. Must be a whole UTC minute.
      sig { returns(Time) }
      attr_accessor :end_time

      # Inclusive start of the window. Must be a whole UTC minute.
      sig { returns(Time) }
      attr_accessor :start_time

      sig do
        params(
          account_id: String,
          end_time: Time,
          start_time: Time,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # ID of the account.
        account_id:,
        # Exclusive end of the window. Must be a whole UTC minute.
        end_time:,
        # Inclusive start of the window. Must be a whole UTC minute.
        start_time:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            account_id: String,
            end_time: Time,
            start_time: Time,
            request_options: SurgeAPI::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
