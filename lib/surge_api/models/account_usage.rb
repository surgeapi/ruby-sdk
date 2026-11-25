# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::Accounts#retrieve_usage
    class AccountUsage < SurgeAPI::Internal::Type::BaseModel
      # @!attribute end_time
      #   Exclusive end of the window, in UTC.
      #
      #   @return [Time]
      required :end_time, Time

      # @!attribute line_items
      #
      #   @return [Array<SurgeAPI::Models::AccountUsage::LineItem>]
      required :line_items, -> { SurgeAPI::Internal::Type::ArrayOf[SurgeAPI::AccountUsage::LineItem] }

      # @!attribute start_time
      #   Inclusive start of the window, in UTC.
      #
      #   @return [Time]
      required :start_time, Time

      # @!attribute total
      #   Formatted USD total, such as "$1.25".
      #
      #   @return [String]
      required :total, String

      # @!method initialize(end_time:, line_items:, start_time:, total:)
      #   Priced usage for an account over a requested window.
      #
      #   @param end_time [Time] Exclusive end of the window, in UTC.
      #
      #   @param line_items [Array<SurgeAPI::Models::AccountUsage::LineItem>]
      #
      #   @param start_time [Time] Inclusive start of the window, in UTC.
      #
      #   @param total [String] Formatted USD total, such as "$1.25".

      class LineItem < SurgeAPI::Internal::Type::BaseModel
        # @!attribute category
        #   Billing category for the line.
        #
        #   @return [Symbol, SurgeAPI::Models::AccountUsage::LineItem::Category]
        required :category, enum: -> { SurgeAPI::AccountUsage::LineItem::Category }

        # @!attribute count
        #   Number of units in the window.
        #
        #   @return [Integer]
        required :count, Integer

        # @!attribute item
        #   Description of the line.
        #
        #   @return [String]
        required :item, String

        # @!attribute total_price
        #   Formatted USD total for the line, such as "$1.25".
        #
        #   @return [String]
        required :total_price, String

        # @!attribute unit
        #   Unit represented by count.
        #
        #   @return [Symbol, SurgeAPI::Models::AccountUsage::LineItem::Unit]
        required :unit, enum: -> { SurgeAPI::AccountUsage::LineItem::Unit }

        # @!attribute unit_price
        #   Formatted USD price for one unit, such as "$0.0079".
        #
        #   @return [String]
        required :unit_price, String

        # @!method initialize(category:, count:, item:, total_price:, unit:, unit_price:)
        #   @param category [Symbol, SurgeAPI::Models::AccountUsage::LineItem::Category] Billing category for the line.
        #
        #   @param count [Integer] Number of units in the window.
        #
        #   @param item [String] Description of the line.
        #
        #   @param total_price [String] Formatted USD total for the line, such as "$1.25".
        #
        #   @param unit [Symbol, SurgeAPI::Models::AccountUsage::LineItem::Unit] Unit represented by count.
        #
        #   @param unit_price [String] Formatted USD price for one unit, such as "$0.0079".

        # Billing category for the line.
        #
        # @see SurgeAPI::Models::AccountUsage::LineItem#category
        module Category
          extend SurgeAPI::Internal::Type::Enum

          SMS = :sms
          MMS = :mms
          SECURE_MESSAGES = :secure_messages
          VOICE = :voice
          PHONE_NUMBERS = :phone_numbers
          NUMBER_LOOKUPS = :number_lookups
          RECORDING = :recording
          CAMPAIGNS = :campaigns
          REGISTRATIONS = :registrations
          VERIFICATIONS = :verifications

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Unit represented by count.
        #
        # @see SurgeAPI::Models::AccountUsage::LineItem#unit
        module Unit
          extend SurgeAPI::Internal::Type::Enum

          SEGMENT = :segment
          MESSAGE = :message
          MINUTE = :minute
          PHONE_NUMBER = :phone_number
          LOOKUP = :lookup
          CAMPAIGN = :campaign
          BRAND = :brand
          VERIFICATION = :verification
          FEE = :fee

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
