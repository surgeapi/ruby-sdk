# typed: strong

module SurgeAPI
  module Resources
    class PhoneNumbers
      # Retrieves a PhoneNumber object.
      sig do
        params(
          id: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::PhoneNumber)
      end
      def retrieve(
        # The ID of the phone number to retrieve.
        id,
        request_options: {}
      )
      end

      # Updates a phone number's details.
      sig do
        params(
          id: String,
          caller_id_name_id: T.nilable(String),
          campaign_id: String,
          metadata: T::Hash[Symbol, String],
          name: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::PhoneNumber)
      end
      def update(
        # The ID of the phone number to update.
        id,
        # The outbound caller ID name registration ID (`cin_...`) from the same account.
        # Use null to clear the assignment. Assignment requires an eligible US local
        # number that is active, fully provisioned, and unreleased.
        caller_id_name_id: nil,
        # Campaign ID to attach this number to (`cpn_...`).
        campaign_id: nil,
        # Set of key-value pairs that will be stored with the object.
        metadata: nil,
        # A human-readable name for the phone number.
        name: nil,
        request_options: {}
      )
      end

      # List all phone numbers for an account with cursor-based pagination.
      sig do
        params(
          account_id: String,
          after: String,
          before: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::Internal::Cursor[SurgeAPI::PhoneNumber])
      end
      def list(
        # The account ID to list phone numbers for.
        account_id,
        # Cursor for forward pagination. Use the next_cursor from a previous response.
        after: nil,
        # Cursor for backward pagination. Use the previous_cursor from a previous
        # response.
        before: nil,
        request_options: {}
      )
      end

      # Browse purchasable phone numbers from Surge inventory before buying.
      #
      # Use country=AU to browse Australian mobile numbers with an approved Australia
      # registration.
      #
      # Pagination cursors are always null for now.
      sig do
        params(
          account_id: String,
          after: String,
          area_code: String,
          before: String,
          country:
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Country::OrSymbol,
          type: SurgeAPI::PhoneNumberListAvailableNumbersParams::Type::OrSymbol,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(
          SurgeAPI::Internal::Cursor[
            SurgeAPI::Models::PhoneNumberListAvailableNumbersResponse
          ]
        )
      end
      def list_available_numbers(
        # The account ID to list available phone numbers for.
        account_id,
        # Cursor for forward pagination. Use the next_cursor from a previous response.
        after: nil,
        # Filter by 3-digit area code for US and Canadian numbers.
        area_code: nil,
        # Cursor for backward pagination. Use the previous_cursor from a previous
        # response.
        before: nil,
        # ISO country code to search in.
        country: nil,
        # Number type to search for. For US and Canada, specify local or toll_free, or
        # supply an area code to infer the type. Defaults to mobile for AU.
        type: nil,
        request_options: {}
      )
      end

      # Purchase a new phone number for the account. You can specify an exact phone
      # number, search criteria, or let the system select a random number.
      #
      # When `phone_number` is provided, all other search parameters are ignored.
      sig do
        params(
          account_id: String,
          area_code: String,
          country: SurgeAPI::PhoneNumberPurchaseParams::Country::OrSymbol,
          latitude: Float,
          longitude: Float,
          metadata: T::Hash[Symbol, String],
          name: String,
          phone_number: String,
          type: SurgeAPI::PhoneNumberPurchaseParams::Type::OrSymbol,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::PhoneNumber)
      end
      def purchase(
        # The account for which the phone number should be created.
        account_id,
        # The desired area code for this phone number. If provided without type, the type
        # will be inferred.
        area_code: nil,
        # ISO country code for inventory. AU requires an approved Australia registration
        # and searches mobile numbers only.
        country: nil,
        # Latitude to search for nearby phone numbers. Must be used with longitude. If
        # provided without type, type will be inferred as 'local'.
        latitude: nil,
        # Longitude to search for nearby phone numbers. Must be used with latitude. If
        # provided without type, type will be inferred as 'local'.
        longitude: nil,
        # Set of key-value pairs that will be stored with the object.
        metadata: nil,
        # A human-readable name for the phone number. If not provided, defaults to the
        # formatted phone number.
        name: nil,
        # The exact phone number to purchase in E.164 format. When provided, all other
        # search parameters are ignored.
        phone_number: nil,
        # Number type to search for. Defaults to mobile for AU. For US and Canada, the
        # type can be inferred from area_code or latitude and longitude.
        type: nil,
        request_options: {}
      )
      end

      # Releases a phone number from the account.
      sig do
        params(
          id: String,
          request_options: SurgeAPI::RequestOptions::OrHash
        ).returns(SurgeAPI::PhoneNumber)
      end
      def release(
        # The ID of the phone number to release.
        id,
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
