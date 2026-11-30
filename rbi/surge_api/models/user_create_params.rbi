# typed: strong

module SurgeAPI
  module Models
    class UserCreateParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(SurgeAPI::UserCreateParams, SurgeAPI::Internal::AnyHash)
        end

      # The account for which the user should be created.
      sig { returns(String) }
      attr_accessor :account_id

      # The user's first name.
      sig { returns(String) }
      attr_accessor :first_name

      # The user's last name.
      sig { returns(T.nilable(String)) }
      attr_reader :last_name

      sig { params(last_name: String).void }
      attr_writer :last_name

      # Set of key-value pairs that will be stored with the object.
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :metadata

      sig { params(metadata: T::Hash[Symbol, String]).void }
      attr_writer :metadata

      # HTTPS URL on port 443 with a public host and no credentials. Set to null to
      # clear the user's avatar.
      sig { returns(T.nilable(String)) }
      attr_accessor :photo_url

      sig do
        params(
          account_id: String,
          first_name: String,
          last_name: String,
          metadata: T::Hash[Symbol, String],
          photo_url: T.nilable(String),
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The account for which the user should be created.
        account_id:,
        # The user's first name.
        first_name:,
        # The user's last name.
        last_name: nil,
        # Set of key-value pairs that will be stored with the object.
        metadata: nil,
        # HTTPS URL on port 443 with a public host and no credentials. Set to null to
        # clear the user's avatar.
        photo_url: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            account_id: String,
            first_name: String,
            last_name: String,
            metadata: T::Hash[Symbol, String],
            photo_url: T.nilable(String),
            request_options: SurgeAPI::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
