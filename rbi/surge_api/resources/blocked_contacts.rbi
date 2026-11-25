# typed: strong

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
      sig do
        params(
          account_id: String,
          phone_number: String,
          reason: T.nilable(String),
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::BlockedContact)
      end
      def create(
        account_id,
        # The phone number to block. Stored in normalized E.164 format.
        phone_number:,
        # An optional explanation for the block.
        reason: nil,
        request_options: {}
      )
      end

      # Lists the account's blocked contacts, newest first, with cursor-based
      # pagination.
      sig do
        params(
          account_id: String,
          after: String,
          before: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::Internal::Cursor[SurgeAPI::BlockedContact])
      end
      def list(account_id, after: nil, before: nil, request_options: {})
      end

      # Removes the block without changing contacts, message history, or messaging
      # consent.
      sig do
        params(
          id: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::BlockedContact)
      end
      def delete(id, request_options: {})
      end

      # @api private
      sig { params(client: SurgeAPI::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
