# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::Users#update
    class UserUpdateParams < SurgeAPI::Internal::Type::BaseModel
      extend SurgeAPI::Internal::Type::RequestParameters::Converter
      include SurgeAPI::Internal::Type::RequestParameters

      # @!attribute id
      #   The ID of the user to update.
      #
      #   @return [String]
      required :id, String

      # @!attribute first_name
      #   The user's first name.
      #
      #   @return [String]
      required :first_name, String

      # @!attribute last_name
      #   The user's last name.
      #
      #   @return [String, nil]
      optional :last_name, String

      # @!attribute metadata
      #   Set of key-value pairs that will be stored with the object.
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :metadata, SurgeAPI::Internal::Type::HashOf[String]

      # @!attribute photo_url
      #   HTTPS URL on port 443 with a public host and no credentials. Set to null to
      #   clear the user's avatar.
      #
      #   @return [String, nil]
      optional :photo_url, String, nil?: true

      # @!method initialize(id:, first_name:, last_name: nil, metadata: nil, photo_url: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {SurgeAPI::Models::UserUpdateParams} for more details.
      #
      #   @param id [String] The ID of the user to update.
      #
      #   @param first_name [String] The user's first name.
      #
      #   @param last_name [String] The user's last name.
      #
      #   @param metadata [Hash{Symbol=>String}] Set of key-value pairs that will be stored with the object.
      #
      #   @param photo_url [String, nil] HTTPS URL on port 443 with a public host and no credentials. Set to null to clea
      #
      #   @param request_options [SurgeAPI::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
