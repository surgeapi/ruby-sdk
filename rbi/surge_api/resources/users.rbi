# typed: strong

module SurgeAPI
  module Resources
    class Users
      # Creates a new User object.
      sig do
        params(
          account_id: String,
          first_name: String,
          last_name: String,
          metadata: T::Hash[Symbol, String],
          photo_url: T.nilable(String),
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::User)
      end
      def create(
        # The account for which the user should be created.
        account_id,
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

      # Retrieves a User object.
      sig do
        params(
          id: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::User)
      end
      def retrieve(
        # The ID of the user to retrieve.
        id,
        request_options: {}
      )
      end

      # Updates an existing User object.
      #
      # This endpoint validates every submitted `photo_url`, including a URL already
      # stored on the user. Omit `photo_url` to keep the current avatar when you update
      # other fields. Send `null` to clear it.
      sig do
        params(
          id: String,
          first_name: String,
          last_name: String,
          metadata: T::Hash[Symbol, String],
          photo_url: T.nilable(String),
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::User)
      end
      def update(
        # The ID of the user to update.
        id,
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

      # List all users for an account with cursor-based pagination.
      sig do
        params(
          account_id: String,
          after: String,
          before: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::Internal::Cursor[SurgeAPI::User])
      end
      def list(
        # The account ID to list users for.
        account_id,
        # Cursor for forward pagination. Use the next_cursor from a previous response.
        after: nil,
        # Cursor for backward pagination. Use the previous_cursor from a previous
        # response.
        before: nil,
        request_options: {}
      )
      end

      # Deletes a user.
      #
      # Once a user has been deleted, they will no longer be permitted to access any of
      # the embedded components. Attempting to access a deleted user will return a 404
      # Not Found error.
      sig do
        params(
          id: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::User)
      end
      def delete(
        # The ID of the user to delete.
        id,
        request_options: {}
      )
      end

      # Provides a mechanism for having Surge create a signed token for embeds instead
      # of signing with your own signing key.
      sig do
        params(
          user_id: String,
          duration_seconds: Integer,
          read_only: T::Boolean,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::UserTokenResponse)
      end
      def create_token(
        # The user for which the token represents authentication.
        user_id,
        # For how many seconds the token should be accepted. Defaults to 15 minutes.
        duration_seconds: nil,
        # Restrict the token to viewing embedded conversations and unread counts. Sending
        # messages, changing read state, editing contacts, and calling are disabled.
        # Defaults to false. Preserve this value when refreshing the token; changing
        # access mode requires reloading the embed.
        read_only: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: SurgeAPI::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
