# typed: strong

module SurgeAPI
  module Models
    class UserUpdateParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(SurgeAPI::UserUpdateParams, SurgeAPI::Internal::AnyHash)
        end

      # The ID of the user to update.
      sig { returns(String) }
      attr_accessor :id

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
          id: String,
          first_name: String,
          last_name: String,
          metadata: T::Hash[Symbol, String],
          photo_url: T.nilable(String),
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # The ID of the user to update.
        id:,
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
            id: String,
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
