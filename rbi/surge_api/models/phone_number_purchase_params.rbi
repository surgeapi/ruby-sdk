# typed: strong

module SurgeAPI
  module Models
    class PhoneNumberPurchaseParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            SurgeAPI::PhoneNumberPurchaseParams,
            SurgeAPI::Internal::AnyHash
          )
        end

      # The account for which the phone number should be created.
      sig { returns(String) }
      attr_accessor :account_id

      # The desired area code for this phone number. If provided without type, the type
      # will be inferred.
      sig { returns(T.nilable(String)) }
      attr_reader :area_code

      sig { params(area_code: String).void }
      attr_writer :area_code

      # ISO country code for inventory. AU requires an approved Australia registration
      # and searches mobile numbers only.
      sig do
        returns(
          T.nilable(SurgeAPI::PhoneNumberPurchaseParams::Country::OrSymbol)
        )
      end
      attr_reader :country

      sig do
        params(
          country: SurgeAPI::PhoneNumberPurchaseParams::Country::OrSymbol
        ).void
      end
      attr_writer :country

      # Latitude to search for nearby phone numbers. Must be used with longitude. If
      # provided without type, type will be inferred as 'local'.
      sig { returns(T.nilable(Float)) }
      attr_reader :latitude

      sig { params(latitude: Float).void }
      attr_writer :latitude

      # Longitude to search for nearby phone numbers. Must be used with latitude. If
      # provided without type, type will be inferred as 'local'.
      sig { returns(T.nilable(Float)) }
      attr_reader :longitude

      sig { params(longitude: Float).void }
      attr_writer :longitude

      # Set of key-value pairs that will be stored with the object.
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :metadata

      sig { params(metadata: T::Hash[Symbol, String]).void }
      attr_writer :metadata

      # A human-readable name for the phone number. If not provided, defaults to the
      # formatted phone number.
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # The exact phone number to purchase in E.164 format. When provided, all other
      # search parameters are ignored.
      sig { returns(T.nilable(String)) }
      attr_reader :phone_number

      sig { params(phone_number: String).void }
      attr_writer :phone_number

      # Number type to search for. Defaults to mobile for AU. For US and Canada, the
      # type can be inferred from area_code or latitude and longitude.
      sig do
        returns(T.nilable(SurgeAPI::PhoneNumberPurchaseParams::Type::OrSymbol))
      end
      attr_reader :type

      sig do
        params(type: SurgeAPI::PhoneNumberPurchaseParams::Type::OrSymbol).void
      end
      attr_writer :type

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
        ).returns(T.attached_class)
      end
      def self.new(
        # The account for which the phone number should be created.
        account_id:,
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

      sig do
        override.returns(
          {
            account_id: String,
            area_code: String,
            country: SurgeAPI::PhoneNumberPurchaseParams::Country::OrSymbol,
            latitude: Float,
            longitude: Float,
            metadata: T::Hash[Symbol, String],
            name: String,
            phone_number: String,
            type: SurgeAPI::PhoneNumberPurchaseParams::Type::OrSymbol,
            request_options: SurgeAPI::RequestOptions
          }
        )
      end
      def to_hash
      end

      # ISO country code for inventory. AU requires an approved Australia registration
      # and searches mobile numbers only.
      module Country
        extend SurgeAPI::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, SurgeAPI::PhoneNumberPurchaseParams::Country)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        US =
          T.let(:US, SurgeAPI::PhoneNumberPurchaseParams::Country::TaggedSymbol)
        CA =
          T.let(:CA, SurgeAPI::PhoneNumberPurchaseParams::Country::TaggedSymbol)
        AU =
          T.let(:AU, SurgeAPI::PhoneNumberPurchaseParams::Country::TaggedSymbol)

        sig do
          override.returns(
            T::Array[SurgeAPI::PhoneNumberPurchaseParams::Country::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      # Number type to search for. Defaults to mobile for AU. For US and Canada, the
      # type can be inferred from area_code or latitude and longitude.
      module Type
        extend SurgeAPI::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, SurgeAPI::PhoneNumberPurchaseParams::Type)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LOCAL =
          T.let(:local, SurgeAPI::PhoneNumberPurchaseParams::Type::TaggedSymbol)
        TOLL_FREE =
          T.let(
            :toll_free,
            SurgeAPI::PhoneNumberPurchaseParams::Type::TaggedSymbol
          )
        MOBILE =
          T.let(
            :mobile,
            SurgeAPI::PhoneNumberPurchaseParams::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[SurgeAPI::PhoneNumberPurchaseParams::Type::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
