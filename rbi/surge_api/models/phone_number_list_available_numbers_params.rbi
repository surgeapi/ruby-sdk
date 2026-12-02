# typed: strong

module SurgeAPI
  module Models
    class PhoneNumberListAvailableNumbersParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            SurgeAPI::PhoneNumberListAvailableNumbersParams,
            SurgeAPI::Internal::AnyHash
          )
        end

      # The account ID to list available phone numbers for.
      sig { returns(String) }
      attr_accessor :account_id

      # Cursor for forward pagination. Use the next_cursor from a previous response.
      sig { returns(T.nilable(String)) }
      attr_reader :after

      sig { params(after: String).void }
      attr_writer :after

      # Filter by 3-digit area code for US and Canadian numbers.
      sig { returns(T.nilable(String)) }
      attr_reader :area_code

      sig { params(area_code: String).void }
      attr_writer :area_code

      # Cursor for backward pagination. Use the previous_cursor from a previous
      # response.
      sig { returns(T.nilable(String)) }
      attr_reader :before

      sig { params(before: String).void }
      attr_writer :before

      # ISO country code to search in.
      sig do
        returns(
          T.nilable(
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Country::OrSymbol
          )
        )
      end
      attr_reader :country

      sig do
        params(
          country:
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Country::OrSymbol
        ).void
      end
      attr_writer :country

      # Number type to search for. For US and Canada, specify local or toll_free, or
      # supply an area code to infer the type. Defaults to mobile for AU.
      sig do
        returns(
          T.nilable(
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Type::OrSymbol
          )
        )
      end
      attr_reader :type

      sig do
        params(
          type: SurgeAPI::PhoneNumberListAvailableNumbersParams::Type::OrSymbol
        ).void
      end
      attr_writer :type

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
        ).returns(T.attached_class)
      end
      def self.new(
        # The account ID to list available phone numbers for.
        account_id:,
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

      sig do
        override.returns(
          {
            account_id: String,
            after: String,
            area_code: String,
            before: String,
            country:
              SurgeAPI::PhoneNumberListAvailableNumbersParams::Country::OrSymbol,
            type:
              SurgeAPI::PhoneNumberListAvailableNumbersParams::Type::OrSymbol,
            request_options: SurgeAPI::RequestOptions
          }
        )
      end
      def to_hash
      end

      # ISO country code to search in.
      module Country
        extend SurgeAPI::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              SurgeAPI::PhoneNumberListAvailableNumbersParams::Country
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        US =
          T.let(
            :US,
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Country::TaggedSymbol
          )
        CA =
          T.let(
            :CA,
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Country::TaggedSymbol
          )
        AU =
          T.let(
            :AU,
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Country::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              SurgeAPI::PhoneNumberListAvailableNumbersParams::Country::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Number type to search for. For US and Canada, specify local or toll_free, or
      # supply an area code to infer the type. Defaults to mobile for AU.
      module Type
        extend SurgeAPI::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, SurgeAPI::PhoneNumberListAvailableNumbersParams::Type)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LOCAL =
          T.let(
            :local,
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Type::TaggedSymbol
          )
        TOLL_FREE =
          T.let(
            :toll_free,
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Type::TaggedSymbol
          )
        MOBILE =
          T.let(
            :mobile,
            SurgeAPI::PhoneNumberListAvailableNumbersParams::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              SurgeAPI::PhoneNumberListAvailableNumbersParams::Type::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
