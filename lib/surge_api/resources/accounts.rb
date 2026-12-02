# frozen_string_literal: true

module SurgeAPI
  module Resources
    class Accounts
      # Some parameter documentations has been truncated, see
      # {SurgeAPI::Models::AccountCreateParams} for more details.
      #
      # Creates a new Account.
      #
      # @overload create(name:, brand_name: nil, organization: nil, time_zone: nil, request_options: {})
      #
      # @param name [String] The name of the account that will be visible for your internal organizational pu
      #
      # @param brand_name [String, nil] The name by which the people this account communicates with know it. If not prov
      #
      # @param organization [SurgeAPI::Models::AccountCreateParams::Organization] Parameters describing the legal entity on whose behalf the account will be opera
      #
      # @param time_zone [String] This is the time zone in which the account is headquartered. This time zone may
      #
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Models::Account]
      #
      # @see SurgeAPI::Models::AccountCreateParams
      def create(params)
        parsed, options = SurgeAPI::AccountCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "accounts",
          body: parsed,
          model: SurgeAPI::Account,
          options: options
        )
      end

      # Retrieves an Account object.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] The ID of the account to retrieve.
      #
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Models::Account]
      #
      # @see SurgeAPI::Models::AccountRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["accounts/%1$s", id],
          model: SurgeAPI::Account,
          options: params[:request_options]
        )
      end

      # Some parameter documentations has been truncated, see
      # {SurgeAPI::Models::AccountUpdateParams} for more details.
      #
      # Updates an Account
      #
      # @overload update(id, brand_name: nil, name: nil, organization: nil, time_zone: nil, request_options: {})
      #
      # @param id [String] The ID for the account to update.
      #
      # @param brand_name [String] The name by which the people this account communicates with know it. If not prov
      #
      # @param name [String] The name of the account that will be visible for your internal organizational pu
      #
      # @param organization [SurgeAPI::Models::AccountUpdateParams::Organization] Parameters describing the legal entity on whose behalf the account will be opera
      #
      # @param time_zone [String, nil] The time zone for the account
      #
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Models::Account]
      #
      # @see SurgeAPI::Models::AccountUpdateParams
      def update(id, params = {})
        parsed, options = SurgeAPI::AccountUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["accounts/%1$s", id],
          body: parsed,
          model: SurgeAPI::Account,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {SurgeAPI::Models::AccountListParams} for more details.
      #
      # List all accounts with cursor-based pagination.
      #
      # @overload list(after: nil, before: nil, request_options: {})
      #
      # @param after [String] Cursor for forward pagination. Use the next_cursor from a previous response.
      #
      # @param before [String] Cursor for backward pagination. Use the previous_cursor from a previous response
      #
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Internal::Cursor<SurgeAPI::Models::Account>]
      #
      # @see SurgeAPI::Models::AccountListParams
      def list(params = {})
        parsed, options = SurgeAPI::AccountListParams.dump_request(params)
        query = SurgeAPI::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "accounts",
          query: query,
          page: SurgeAPI::Internal::Cursor,
          model: SurgeAPI::Account,
          options: options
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
      #
      # @overload archive(id, request_options: {})
      #
      # @param id [String] The ID of the account to archive.
      #
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Models::Account]
      #
      # @see SurgeAPI::Models::AccountArchiveParams
      def archive(id, params = {})
        @client.request(
          method: :delete,
          path: ["accounts/%1$s", id],
          model: SurgeAPI::Account,
          options: params[:request_options]
        )
      end

      # Check an account's status and capabilities
      #
      # @overload retrieve_status(account_id, capabilities: nil, request_options: {})
      #
      # @param account_id [String] ID of the account to check
      #
      # @param capabilities [Array<Symbol, SurgeAPI::Models::AccountRetrieveStatusParams::Capability>] capabilities about which to check the status
      #
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Models::AccountStatus]
      #
      # @see SurgeAPI::Models::AccountRetrieveStatusParams
      def retrieve_status(account_id, params = {})
        parsed, options = SurgeAPI::AccountRetrieveStatusParams.dump_request(params)
        query = SurgeAPI::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["accounts/%1$s/status", account_id],
          query: query,
          model: SurgeAPI::AccountStatus,
          options: options
        )
      end

      # Returns priced usage for an account between `start_time` (inclusive) and
      # `end_time` (exclusive).
      #
      # Both times must be whole UTC minutes and must fall within the last year. The
      # window may span at most 90 days. Prices use the project's current plan rates.
      # Phone number, campaign, and recording storage charges are included when their
      # billing time falls in the window.
      #
      # @overload retrieve_usage(account_id, end_time:, start_time:, request_options: {})
      #
      # @param account_id [String] ID of the account.
      #
      # @param end_time [Time] Exclusive end of the window. Must be a whole UTC minute.
      #
      # @param start_time [Time] Inclusive start of the window. Must be a whole UTC minute.
      #
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Models::AccountUsage]
      #
      # @see SurgeAPI::Models::AccountRetrieveUsageParams
      def retrieve_usage(account_id, params)
        parsed, options = SurgeAPI::AccountRetrieveUsageParams.dump_request(params)
        query = SurgeAPI::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["accounts/%1$s/usage", account_id],
          query: query,
          model: SurgeAPI::AccountUsage,
          options: options
        )
      end

      # @api private
      #
      # @param client [SurgeAPI::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
