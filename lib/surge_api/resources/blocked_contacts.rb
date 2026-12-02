# frozen_string_literal: true

module SurgeAPI
  module Resources
    class BlockedContacts
      # Blocks incoming calls handled by Surge and incoming SMS/MMS from a phone number
      # across the account. Direct SIP-trunk and AI-agent SIP calls are not currently
      # filtered. Phone numbers are normalized to E.164. Short codes and alphanumeric
      # sender IDs are not supported.
      #
      # Blocks are independent of regular contacts and outbound messaging consent.
      # Repeated requests return the existing block without changing its reason or
      # creation time.
      #
      # Blocked messages do not trigger ordinary inbox activity or message.received
      # webhooks. They retain a metadata-only receipt and count toward normal inbound
      # messaging usage. Consent keywords such as STOP and START still update messaging
      # consent and retain their keyword replies and contact.opted_in/contact.opted_out
      # webhooks.
      #
      # Blocked calls remain in call history and emit call.ended with status blocked and
      # duration zero. These calls contribute zero billable minutes.
      #
      # @overload create(account_id, phone_number:, reason: nil, request_options: {})
      #
      # @param account_id [String]
      #
      # @param phone_number [String] The phone number to block. Stored in normalized E.164 format.
      #
      # @param reason [String, nil] An optional explanation for the block.
      #
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Models::BlockedContact]
      #
      # @see SurgeAPI::Models::BlockedContactCreateParams
      def create(account_id, params)
        parsed, options = SurgeAPI::BlockedContactCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["accounts/%1$s/blocked_contacts", account_id],
          body: parsed,
          model: SurgeAPI::BlockedContact,
          options: options
        )
      end

      # Lists the account's blocked contacts, newest first, with cursor-based
      # pagination.
      #
      # @overload list(account_id, after: nil, before: nil, request_options: {})
      #
      # @param account_id [String]
      # @param after [String]
      # @param before [String]
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Internal::Cursor<SurgeAPI::Models::BlockedContact>]
      #
      # @see SurgeAPI::Models::BlockedContactListParams
      def list(account_id, params = {})
        parsed, options = SurgeAPI::BlockedContactListParams.dump_request(params)
        query = SurgeAPI::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: ["accounts/%1$s/blocked_contacts", account_id],
          query: query,
          page: SurgeAPI::Internal::Cursor,
          model: SurgeAPI::BlockedContact,
          options: options
        )
      end

      # Removes the block without changing contacts, message history, or messaging
      # consent.
      #
      # @overload delete(id, request_options: {})
      #
      # @param id [String]
      # @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [SurgeAPI::Models::BlockedContact]
      #
      # @see SurgeAPI::Models::BlockedContactDeleteParams
      def delete(id, params = {})
        @client.request(
          method: :delete,
          path: ["blocked_contacts/%1$s", id],
          model: SurgeAPI::BlockedContact,
          options: params[:request_options]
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
