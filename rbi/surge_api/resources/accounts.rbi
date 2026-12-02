# typed: strong

module SurgeAPI
  module Resources
    class Accounts
      # Creates a new Account.
      sig do
        params(
          name: String,
          brand_name: T.nilable(String),
          organization: SurgeAPI::AccountCreateParams::Organization::OrHash,
          time_zone: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::Account)
      end
      def create(
        # The name of the account that will be visible for your internal organizational
        # purposes. This will also be the default public-facing brand name unless you also
        # set a `brand_name`, but otherwise the account name will never be displayed
        # anywhere outside of Surge HQ, and may include your ID for the account or
        # anything else that may help you.
        name:,
        # The name by which the people this account communicates with know it. If not
        # provided, this will match the name field.
        brand_name: nil,
        # Parameters describing the legal entity on whose behalf the account will be
        # operated.
        organization: nil,
        # This is the time zone in which the account is headquartered. This time zone may
        # be used for compliance with TCPA restrictions on when messages may be sent.
        time_zone: nil,
        request_options: {}
      )
      end

      # Retrieves an Account object.
      sig do
        params(
          id: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::Account)
      end
      def retrieve(
        # The ID of the account to retrieve.
        id,
        request_options: {}
      )
      end

      # Updates an Account
      sig do
        params(
          id: String,
          brand_name: String,
          name: String,
          organization: SurgeAPI::AccountUpdateParams::Organization::OrHash,
          time_zone: T.nilable(String),
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::Account)
      end
      def update(
        # The ID for the account to update.
        id,
        # The name by which the people this account communicates with know it. If not
        # provided, this will match the name field.
        brand_name: nil,
        # The name of the account that will be visible for your internal organizational
        # purposes. This will also be the default public-facing brand name unless you also
        # set a `brand_name`, but otherwise the account name will never be displayed
        # anywhere outside of Surge HQ, and may include your ID for the account or
        # anything else that may help you.
        name: nil,
        # Parameters describing the legal entity on whose behalf the account will be
        # operated.
        organization: nil,
        # The time zone for the account
        time_zone: nil,
        request_options: {}
      )
      end

      # List all accounts with cursor-based pagination.
      sig do
        params(
          after: String,
          before: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::Internal::Cursor[SurgeAPI::Account])
      end
      def list(
        # Cursor for forward pagination. Use the next_cursor from a previous response.
        after: nil,
        # Cursor for backward pagination. Use the previous_cursor from a previous
        # response.
        before: nil,
        request_options: {}
      )
      end

      # Archives an account and releases all associated resources.
      #
      # **Warning**: This action will:
      #
      # - Release all phone numbers associated with the account
      # - Deactivate all campaigns
      # - Make the account unusable for sending messages
      #
      # This operation is irreversible. If you need to send SMS in the future, you will
      # need to re-register new phone numbers and campaigns.
      sig do
        params(
          id: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::Account)
      end
      def archive(
        # The ID of the account to archive.
        id,
        request_options: {}
      )
      end

      # Check an account's status and capabilities
      sig do
        params(
          account_id: String,
          capabilities:
            T::Array[
              SurgeAPI::AccountRetrieveStatusParams::Capability::OrSymbol
            ],
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::AccountStatus)
      end
      def retrieve_status(
        # ID of the account to check
        account_id,
        # capabilities about which to check the status
        capabilities: nil,
        request_options: {}
      )
      end

      # Returns priced usage for an account between `start_time` (inclusive) and
      # `end_time` (exclusive).
      #
      # Both times must be whole UTC minutes and must fall within the last year. The
      # window may span at most 90 days. Prices use the project's current plan rates.
      # Phone number, campaign, and recording storage charges are included when their
      # billing time falls in the window.
      sig do
        params(
          account_id: String,
          end_time: Time,
          start_time: Time,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::AccountUsage)
      end
      def retrieve_usage(
        # ID of the account.
        account_id,
        # Exclusive end of the window. Must be a whole UTC minute.
        end_time:,
        # Inclusive start of the window. Must be a whole UTC minute.
        start_time:,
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
