# typed: strong

module SurgeAPI
  module Models
    class AccountUsage < SurgeAPI::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(SurgeAPI::AccountUsage, SurgeAPI::Internal::AnyHash)
        end

      # Exclusive end of the window, in UTC.
      sig { returns(Time) }
      attr_accessor :end_time

      sig { returns(T::Array[SurgeAPI::AccountUsage::LineItem]) }
      attr_accessor :line_items

      # Inclusive start of the window, in UTC.
      sig { returns(Time) }
      attr_accessor :start_time

      # Formatted USD total, such as "$1.25".
      sig { returns(String) }
      attr_accessor :total

      # Priced usage for an account over a requested window.
      sig do
        params(
          end_time: Time,
          line_items: T::Array[SurgeAPI::AccountUsage::LineItem::OrHash],
          start_time: Time,
          total: String
        ).returns(T.attached_class)
      end
      def self.new(
        # Exclusive end of the window, in UTC.
        end_time:,
        line_items:,
        # Inclusive start of the window, in UTC.
        start_time:,
        # Formatted USD total, such as "$1.25".
        total:
      )
      end

      sig do
        override.returns(
          {
            end_time: Time,
            line_items: T::Array[SurgeAPI::AccountUsage::LineItem],
            start_time: Time,
            total: String
          }
        )
      end
      def to_hash
      end

      class LineItem < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(SurgeAPI::AccountUsage::LineItem, SurgeAPI::Internal::AnyHash)
          end

        # Billing category for the line.
        sig do
          returns(SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol)
        end
        attr_accessor :category

        # Number of units in the window.
        sig { returns(Integer) }
        attr_accessor :count

        # Description of the line.
        sig { returns(String) }
        attr_accessor :item

        # Formatted USD total for the line, such as "$1.25".
        sig { returns(String) }
        attr_accessor :total_price

        # Unit represented by count.
        sig { returns(SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol) }
        attr_accessor :unit

        # Formatted USD price for one unit, such as "$0.0079".
        sig { returns(String) }
        attr_accessor :unit_price

        sig do
          params(
            category: SurgeAPI::AccountUsage::LineItem::Category::OrSymbol,
            count: Integer,
            item: String,
            total_price: String,
            unit: SurgeAPI::AccountUsage::LineItem::Unit::OrSymbol,
            unit_price: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Billing category for the line.
          category:,
          # Number of units in the window.
          count:,
          # Description of the line.
          item:,
          # Formatted USD total for the line, such as "$1.25".
          total_price:,
          # Unit represented by count.
          unit:,
          # Formatted USD price for one unit, such as "$0.0079".
          unit_price:
        )
        end

        sig do
          override.returns(
            {
              category:
                SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol,
              count: Integer,
              item: String,
              total_price: String,
              unit: SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol,
              unit_price: String
            }
          )
        end
        def to_hash
        end

        # Billing category for the line.
        module Category
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, SurgeAPI::AccountUsage::LineItem::Category)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SMS =
            T.let(
              :sms,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )
          MMS =
            T.let(
              :mms,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )
          SECURE_MESSAGES =
            T.let(
              :secure_messages,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )
          VOICE =
            T.let(
              :voice,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )
          PHONE_NUMBERS =
            T.let(
              :phone_numbers,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )
          NUMBER_LOOKUPS =
            T.let(
              :number_lookups,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )
          RECORDING =
            T.let(
              :recording,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )
          CAMPAIGNS =
            T.let(
              :campaigns,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )
          REGISTRATIONS =
            T.let(
              :registrations,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )
          VERIFICATIONS =
            T.let(
              :verifications,
              SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[SurgeAPI::AccountUsage::LineItem::Category::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # Unit represented by count.
        module Unit
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, SurgeAPI::AccountUsage::LineItem::Unit)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SEGMENT =
            T.let(
              :segment,
              SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol
            )
          MESSAGE =
            T.let(
              :message,
              SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol
            )
          MINUTE =
            T.let(:minute, SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol)
          PHONE_NUMBER =
            T.let(
              :phone_number,
              SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol
            )
          LOOKUP =
            T.let(:lookup, SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol)
          CAMPAIGN =
            T.let(
              :campaign,
              SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol
            )
          BRAND =
            T.let(:brand, SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol)
          VERIFICATION =
            T.let(
              :verification,
              SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol
            )
          FEE =
            T.let(:fee, SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol)

          sig do
            override.returns(
              T::Array[SurgeAPI::AccountUsage::LineItem::Unit::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
