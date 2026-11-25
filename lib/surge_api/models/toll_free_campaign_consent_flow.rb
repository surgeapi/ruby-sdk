# frozen_string_literal: true

module SurgeAPI
  module Models
    # A consent flow returned on toll-free campaign responses.
    module TollFreeCampaignConsentFlow
      extend SurgeAPI::Internal::Type::Union

      variant -> { SurgeAPI::TollFreeCampaignConsentFlow::Verbal }

      variant -> { SurgeAPI::TollFreeCampaignConsentFlow::WebForm }

      variant -> { SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot }

      variant -> { SurgeAPI::TollFreeCampaignConsentFlow::Text }

      variant -> { SurgeAPI::TollFreeCampaignConsentFlow::PaperForm }

      class Verbal < SurgeAPI::Internal::Type::BaseModel
        # @!attribute script
        #
        #   @return [String]
        required :script, String

        # @!attribute type
        #
        #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::Verbal::Type]
        required :type, enum: -> { SurgeAPI::TollFreeCampaignConsentFlow::Verbal::Type }

        # @!method initialize(script:, type:)
        #   @param script [String]
        #   @param type [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::Verbal::Type]

        # @see SurgeAPI::Models::TollFreeCampaignConsentFlow::Verbal#type
        module Type
          extend SurgeAPI::Internal::Type::Enum

          VERBAL = :verbal

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class WebForm < SurgeAPI::Internal::Type::BaseModel
        # @!attribute form_url
        #
        #   @return [String]
        required :form_url, String

        # @!attribute type
        #
        #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::WebForm::Type]
        required :type, enum: -> { SurgeAPI::TollFreeCampaignConsentFlow::WebForm::Type }

        # @!method initialize(form_url:, type:)
        #   @param form_url [String]
        #   @param type [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::WebForm::Type]

        # @see SurgeAPI::Models::TollFreeCampaignConsentFlow::WebForm#type
        module Type
          extend SurgeAPI::Internal::Type::Enum

          WEB_FORM = :web_form

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class WebFormScreenshot < SurgeAPI::Internal::Type::BaseModel
        # @!attribute screenshot
        #
        #   @return [SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot]
        required :screenshot, -> { SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot }

        # @!attribute type
        #
        #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot::Type]
        required :type, enum: -> { SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Type }

        # @!method initialize(screenshot:, type:)
        #   @param screenshot [SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot]
        #   @param type [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot::Type]

        # @see SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot#screenshot
        class Screenshot < SurgeAPI::Internal::Type::BaseModel
          # @!attribute reason
          #
          #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason]
          required :reason,
                   enum: -> { SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason }

          # @!attribute reason_other
          #
          #   @return [String, nil]
          optional :reason_other, String

          # @!method initialize(reason:, reason_other: nil)
          #   @param reason [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason]
          #   @param reason_other [String]

          # @see SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot#reason
          module Reason
            extend SurgeAPI::Internal::Type::Enum

            BEHIND_LOGIN = :behind_login
            UNDER_CONSTRUCTION = :under_construction
            OTHER = :other

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot#type
        module Type
          extend SurgeAPI::Internal::Type::Enum

          WEB_FORM = :web_form

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class Text < SurgeAPI::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::Text::Type]
        required :type, enum: -> { SurgeAPI::TollFreeCampaignConsentFlow::Text::Type }

        # @!attribute keywords
        #
        #   @return [Array<String>, nil]
        optional :keywords, SurgeAPI::Internal::Type::ArrayOf[String]

        # @!method initialize(type:, keywords: nil)
        #   @param type [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::Text::Type]
        #   @param keywords [Array<String>]

        # @see SurgeAPI::Models::TollFreeCampaignConsentFlow::Text#type
        module Type
          extend SurgeAPI::Internal::Type::Enum

          TEXT = :text

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class PaperForm < SurgeAPI::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::PaperForm::Type]
        required :type, enum: -> { SurgeAPI::TollFreeCampaignConsentFlow::PaperForm::Type }

        # @!method initialize(type:)
        #   @param type [Symbol, SurgeAPI::Models::TollFreeCampaignConsentFlow::PaperForm::Type]

        # @see SurgeAPI::Models::TollFreeCampaignConsentFlow::PaperForm#type
        module Type
          extend SurgeAPI::Internal::Type::Enum

          PAPER_FORM = :paper_form

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @!method self.variants
      #   @return [Array(SurgeAPI::Models::TollFreeCampaignConsentFlow::Verbal, SurgeAPI::Models::TollFreeCampaignConsentFlow::WebForm, SurgeAPI::Models::TollFreeCampaignConsentFlow::WebFormScreenshot, SurgeAPI::Models::TollFreeCampaignConsentFlow::Text, SurgeAPI::Models::TollFreeCampaignConsentFlow::PaperForm)]
    end
  end
end
