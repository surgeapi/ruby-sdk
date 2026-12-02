# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::Accounts#retrieve_usage
    class AccountRetrieveUsageParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      # @!attribute account_id
      #   ID of the account.
      #
      #   @return [String]
      required :account_id, String

      # @!attribute end_time
      #   Exclusive end of the window. Must be a whole UTC minute.
      #
      #   @return [Time]
      required :end_time, Time

      # @!attribute start_time
      #   Inclusive start of the window. Must be a whole UTC minute.
      #
      #   @return [Time]
      required :start_time, Time

      # @!method initialize(account_id:, end_time:, start_time:, request_options: {})
      #   @param account_id [String] ID of the account.
      #
      #   @param end_time [Time] Exclusive end of the window. Must be a whole UTC minute.
      #
      #   @param start_time [Time] Inclusive start of the window. Must be a whole UTC minute.
      #
      #   @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
