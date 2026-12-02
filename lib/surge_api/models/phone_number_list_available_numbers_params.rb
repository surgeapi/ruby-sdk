# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::PhoneNumbers#list_available_numbers
    class PhoneNumberListAvailableNumbersParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      # @!attribute account_id
      #   The account ID to list available phone numbers for.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute after
      #   Cursor for forward pagination. Use the next_cursor from a previous response.
      #
      #   @return [String, nil]
      optional :after, String

      # @!attribute area_code
      #   Filter by 3-digit area code for US and Canadian numbers.
      #
      #   @return [String, nil]
      optional :area_code, String

      # @!attribute before
      #   Cursor for backward pagination. Use the previous_cursor from a previous
      #   response.
      #
      #   @return [String, nil]
      optional :before, String

      # @!attribute country
      #   ISO country code to search in.
      #
      #   @return [Symbol, SurgeAPI::Models::PhoneNumberListAvailableNumbersParams::Country, nil]
      optional :country, enum: -> { SurgeAPI::PhoneNumberListAvailableNumbersParams::Country }

      # @!attribute type
      #   Number type to search for. For US and Canada, specify local or toll_free, or
      #   supply an area code to infer the type. Defaults to mobile for AU.
      #
      #   @return [Symbol, SurgeAPI::Models::PhoneNumberListAvailableNumbersParams::Type, nil]
      optional :type, enum: -> { SurgeAPI::PhoneNumberListAvailableNumbersParams::Type }

      # @!method initialize(account_id:, after: nil, area_code: nil, before: nil, country: nil, type: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {SurgeAPI::Models::PhoneNumberListAvailableNumbersParams} for more details.
      #
      #   @param account_id [String] The account ID to list available phone numbers for.
      #
      #   @param after [String] Cursor for forward pagination. Use the next_cursor from a previous response.
      #
      #   @param area_code [String] Filter by 3-digit area code for US and Canadian numbers.
      #
      #   @param before [String] Cursor for backward pagination. Use the previous_cursor from a previous response
      #
      #   @param country [Symbol, SurgeAPI::Models::PhoneNumberListAvailableNumbersParams::Country] ISO country code to search in.
      #
      #   @param type [Symbol, SurgeAPI::Models::PhoneNumberListAvailableNumbersParams::Type] Number type to search for. For US and Canada, specify local or toll_free, or sup
      #
      #   @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}]

      # ISO country code to search in.
      module Country
        extend SurgeAPI::Internal::Type::Enum

        US = :US
        CA = :CA
        AU = :AU

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Number type to search for. For US and Canada, specify local or toll_free, or
      # supply an area code to infer the type. Defaults to mobile for AU.
      module Type
        extend SurgeAPI::Internal::Type::Enum

        LOCAL = :local
        TOLL_FREE = :toll_free
        MOBILE = :mobile

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
