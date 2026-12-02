# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::PhoneNumbers#purchase
    class PhoneNumberPurchaseParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      # @!attribute account_id
      #   The account for which the phone number should be created.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute area_code
      #   The desired area code for this phone number. If provided without type, the type
      #   will be inferred.
      #
      #   @return [String, nil]
      optional :area_code, String

      # @!attribute country
      #   ISO country code for inventory. AU requires an approved Australia registration
      #   and searches mobile numbers only.
      #
      #   @return [Symbol, SurgeAPI::Models::PhoneNumberPurchaseParams::Country, nil]
      optional :country, enum: -> { SurgeAPI::PhoneNumberPurchaseParams::Country }

      # @!attribute latitude
      #   Latitude to search for nearby phone numbers. Must be used with longitude. If
      #   provided without type, type will be inferred as 'local'.
      #
      #   @return [Float, nil]
      optional :latitude, Float

      # @!attribute longitude
      #   Longitude to search for nearby phone numbers. Must be used with latitude. If
      #   provided without type, type will be inferred as 'local'.
      #
      #   @return [Float, nil]
      optional :longitude, Float

      # @!attribute metadata
      #   Set of key-value pairs that will be stored with the object.
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :metadata, SurgeAPI::Internal::Type::HashOf[String]

      # @!attribute name
      #   A human-readable name for the phone number. If not provided, defaults to the
      #   formatted phone number.
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute phone_number
      #   The exact phone number to purchase in E.164 format. When provided, all other
      #   search parameters are ignored.
      #
      #   @return [String, nil]
      optional :phone_number, String

      # @!attribute type
      #   Number type to search for. Defaults to mobile for AU. For US and Canada, the
      #   type can be inferred from area_code or latitude and longitude.
      #
      #   @return [Symbol, SurgeAPI::Models::PhoneNumberPurchaseParams::Type, nil]
      optional :type, enum: -> { SurgeAPI::PhoneNumberPurchaseParams::Type }

      # @!method initialize(account_id:, area_code: nil, country: nil, latitude: nil, longitude: nil, metadata: nil, name: nil, phone_number: nil, type: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {SurgeAPI::Models::PhoneNumberPurchaseParams} for more details.
      #
      #   @param account_id [String] The account for which the phone number should be created.
      #
      #   @param area_code [String] The desired area code for this phone number. If provided without type, the type
      #
      #   @param country [Symbol, SurgeAPI::Models::PhoneNumberPurchaseParams::Country] ISO country code for inventory. AU requires an approved Australia registration a
      #
      #   @param latitude [Float] Latitude to search for nearby phone numbers. Must be used with longitude. If pro
      #
      #   @param longitude [Float] Longitude to search for nearby phone numbers. Must be used with latitude. If pro
      #
      #   @param metadata [Hash{Symbol=>String}] Set of key-value pairs that will be stored with the object.
      #
      #   @param name [String] A human-readable name for the phone number. If not provided, defaults to the for
      #
      #   @param phone_number [String] The exact phone number to purchase in E.164 format. When provided, all other sea
      #
      #   @param type [Symbol, SurgeAPI::Models::PhoneNumberPurchaseParams::Type] Number type to search for. Defaults to mobile for AU. For US and Canada, the typ
      #
      #   @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}]

      # ISO country code for inventory. AU requires an approved Australia registration
      # and searches mobile numbers only.
      module Country
        extend SurgeAPI::Internal::Type::Enum

        US = :US
        CA = :CA
        AU = :AU

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Number type to search for. Defaults to mobile for AU. For US and Canada, the
      # type can be inferred from area_code or latitude and longitude.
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
