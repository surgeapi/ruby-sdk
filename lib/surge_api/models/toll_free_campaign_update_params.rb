# frozen_string_literal: true

module SurgeAPI
  module Models
    class TollFreeCampaignUpdateParams < SurgeAPI::Internal::Type::BaseModel
      # @!attribute consent_flows
      #
      #   @return [Array<SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Verbal, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Text, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::PaperForm>, nil]
      optional :consent_flows,
               -> { SurgeAPI::Internal::Type::ArrayOf[union: SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow] }

      # @!attribute description
      #   An explanation of how the toll-free number will be used.
      #
      #   @return [String, nil]
      optional :description, String

      # @!attribute includes
      #
      #   @return [Array<Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::Include>, nil]
      optional :includes,
               -> { SurgeAPI::Internal::Type::ArrayOf[enum: SurgeAPI::TollFreeCampaignUpdateParams::Include] }

      # @!attribute message_samples
      #
      #   @return [Array<String>, nil]
      optional :message_samples, SurgeAPI::Internal::Type::ArrayOf[String]

      # @!attribute privacy_policy_url
      #
      #   @return [String, nil]
      optional :privacy_policy_url, String

      # @!attribute terms_and_conditions_url
      #
      #   @return [String, nil]
      optional :terms_and_conditions_url, String

      # @!attribute use_cases
      #
      #   @return [Array<Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::UseCase>, nil]
      optional :use_cases,
               -> { SurgeAPI::Internal::Type::ArrayOf[enum: SurgeAPI::TollFreeCampaignUpdateParams::UseCase] }

      # @!method initialize(consent_flows: nil, description: nil, includes: nil, message_samples: nil, privacy_policy_url: nil, terms_and_conditions_url: nil, use_cases: nil)
      #   Parameters for updating a toll-free campaign.
      #
      #   @param consent_flows [Array<SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Verbal, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Text, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::PaperForm>]
      #
      #   @param description [String] An explanation of how the toll-free number will be used.
      #
      #   @param includes [Array<Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::Include>]
      #
      #   @param message_samples [Array<String>]
      #
      #   @param privacy_policy_url [String]
      #
      #   @param terms_and_conditions_url [String]
      #
      #   @param use_cases [Array<Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::UseCase>]

      module ConsentFlow
        extend SurgeAPI::Internal::Type::Union

        variant -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::Verbal }

        variant -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::WebForm }

        variant -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::Text }

        variant -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::PaperForm }

        class Verbal < SurgeAPI::Internal::Type::BaseModel
          # @!attribute script
          #
          #   @return [String]
          required :script, String

          # @!attribute type
          #
          #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Verbal::Type]
          required :type, enum: -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::Verbal::Type }

          # @!method initialize(script:, type:)
          #   @param script [String]
          #   @param type [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Verbal::Type]

          # @see SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Verbal#type
          module Type
            extend SurgeAPI::Internal::Type::Enum

            VERBAL = :verbal

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class WebForm < SurgeAPI::Internal::Type::BaseModel
          # @!attribute owner
          #
          #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Owner]
          required :owner, enum: -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Owner }

          # @!attribute type
          #
          #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Type]
          required :type, enum: -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Type }

          # @!attribute form_url
          #
          #   @return [String, nil]
          optional :form_url, String

          # @!attribute screenshot
          #
          #   @return [SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Screenshot, nil]
          optional :screenshot, -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Screenshot }

          # @!method initialize(owner:, type:, form_url: nil, screenshot: nil)
          #   @param owner [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Owner]
          #   @param type [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Type]
          #   @param form_url [String]
          #   @param screenshot [SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Screenshot]

          # @see SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm#owner
          module Owner
            extend SurgeAPI::Internal::Type::Enum

            BRAND = :brand
            PLATFORM = :platform

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm#type
          module Type
            extend SurgeAPI::Internal::Type::Enum

            WEB_FORM = :web_form

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm#screenshot
          class Screenshot < SurgeAPI::Internal::Type::BaseModel
            # @!attribute reason
            #
            #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Screenshot::Reason]
            required :reason,
                     enum: -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Screenshot::Reason }

            # @!attribute urls
            #
            #   @return [Array<String>]
            required :urls, SurgeAPI::Internal::Type::ArrayOf[String]

            # @!attribute reason_other
            #
            #   @return [String, nil]
            optional :reason_other, String

            # @!method initialize(reason:, urls:, reason_other: nil)
            #   @param reason [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Screenshot::Reason]
            #   @param urls [Array<String>]
            #   @param reason_other [String]

            # @see SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm::Screenshot#reason
            module Reason
              extend SurgeAPI::Internal::Type::Enum

              BEHIND_LOGIN = :behind_login
              UNDER_CONSTRUCTION = :under_construction
              OTHER = :other

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class Text < SurgeAPI::Internal::Type::BaseModel
          # @!attribute file_urls
          #
          #   @return [Array<String>]
          required :file_urls, SurgeAPI::Internal::Type::ArrayOf[String]

          # @!attribute type
          #
          #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Text::Type]
          required :type, enum: -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::Text::Type }

          # @!attribute keywords
          #
          #   @return [Array<String>, nil]
          optional :keywords, SurgeAPI::Internal::Type::ArrayOf[String]

          # @!method initialize(file_urls:, type:, keywords: nil)
          #   @param file_urls [Array<String>]
          #   @param type [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Text::Type]
          #   @param keywords [Array<String>]

          # @see SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Text#type
          module Type
            extend SurgeAPI::Internal::Type::Enum

            TEXT = :text

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class PaperForm < SurgeAPI::Internal::Type::BaseModel
          # @!attribute file_urls
          #
          #   @return [Array<String>]
          required :file_urls, SurgeAPI::Internal::Type::ArrayOf[String]

          # @!attribute type
          #
          #   @return [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::PaperForm::Type]
          required :type, enum: -> { SurgeAPI::TollFreeCampaignUpdateParams::ConsentFlow::PaperForm::Type }

          # @!method initialize(file_urls:, type:)
          #   @param file_urls [Array<String>]
          #   @param type [Symbol, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::PaperForm::Type]

          # @see SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::PaperForm#type
          module Type
            extend SurgeAPI::Internal::Type::Enum

            PAPER_FORM = :paper_form

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Verbal, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::WebForm, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::Text, SurgeAPI::Models::TollFreeCampaignUpdateParams::ConsentFlow::PaperForm)]
      end

      module Include
        extend SurgeAPI::Internal::Type::Enum

        AGE_GATED = :age_gated

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      module UseCase
        extend SurgeAPI::Internal::Type::Enum

        TWO_FACTOR_AUTHENTICATION = :two_factor_authentication
        ACCOUNT_NOTIFICATION = :account_notification
        CUSTOMER_CARE = :customer_care
        CHARITY = :charity
        DELIVERY_NOTIFICATION = :delivery_notification
        FRAUD_ALERT = :fraud_alert
        EVENT = :event
        HIGHER_EDUCATION = :higher_education
        K12_EDUCATION = :k12_education
        MARKETING = :marketing
        POLLING_VOTING = :polling_voting
        POLITICAL = :political
        PUBLIC_SERVICE_ANNOUNCEMENT = :public_service_announcement
        SECURITY_ALERT = :security_alert

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
