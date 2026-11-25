# typed: strong

module SurgeAPI
  module Models
    # A consent flow returned on toll-free campaign responses.
    module TollFreeCampaignConsentFlow
      extend SurgeAPI::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            SurgeAPI::TollFreeCampaignConsentFlow::Verbal,
            SurgeAPI::TollFreeCampaignConsentFlow::WebForm,
            SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot,
            SurgeAPI::TollFreeCampaignConsentFlow::Text,
            SurgeAPI::TollFreeCampaignConsentFlow::PaperForm
          )
        end

      class Verbal < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              SurgeAPI::TollFreeCampaignConsentFlow::Verbal,
              SurgeAPI::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :script

        sig do
          returns(
            SurgeAPI::TollFreeCampaignConsentFlow::Verbal::Type::TaggedSymbol
          )
        end
        attr_accessor :type

        sig do
          params(
            script: String,
            type: SurgeAPI::TollFreeCampaignConsentFlow::Verbal::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(script:, type:)
        end

        sig do
          override.returns(
            {
              script: String,
              type:
                SurgeAPI::TollFreeCampaignConsentFlow::Verbal::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, SurgeAPI::TollFreeCampaignConsentFlow::Verbal::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          VERBAL =
            T.let(
              :verbal,
              SurgeAPI::TollFreeCampaignConsentFlow::Verbal::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                SurgeAPI::TollFreeCampaignConsentFlow::Verbal::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class WebForm < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              SurgeAPI::TollFreeCampaignConsentFlow::WebForm,
              SurgeAPI::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :form_url

        sig do
          returns(
            SurgeAPI::TollFreeCampaignConsentFlow::WebForm::Type::TaggedSymbol
          )
        end
        attr_accessor :type

        sig do
          params(
            form_url: String,
            type: SurgeAPI::TollFreeCampaignConsentFlow::WebForm::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(form_url:, type:)
        end

        sig do
          override.returns(
            {
              form_url: String,
              type:
                SurgeAPI::TollFreeCampaignConsentFlow::WebForm::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                SurgeAPI::TollFreeCampaignConsentFlow::WebForm::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          WEB_FORM =
            T.let(
              :web_form,
              SurgeAPI::TollFreeCampaignConsentFlow::WebForm::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                SurgeAPI::TollFreeCampaignConsentFlow::WebForm::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class WebFormScreenshot < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot,
              SurgeAPI::Internal::AnyHash
            )
          end

        sig do
          returns(
            SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot
          )
        end
        attr_reader :screenshot

        sig do
          params(
            screenshot:
              SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::OrHash
          ).void
        end
        attr_writer :screenshot

        sig do
          returns(
            SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Type::TaggedSymbol
          )
        end
        attr_accessor :type

        sig do
          params(
            screenshot:
              SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::OrHash,
            type:
              SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(screenshot:, type:)
        end

        sig do
          override.returns(
            {
              screenshot:
                SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot,
              type:
                SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        class Screenshot < SurgeAPI::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot,
                SurgeAPI::Internal::AnyHash
              )
            end

          sig do
            returns(
              SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason::TaggedSymbol
            )
          end
          attr_accessor :reason

          sig { returns(T.nilable(String)) }
          attr_reader :reason_other

          sig { params(reason_other: String).void }
          attr_writer :reason_other

          sig do
            params(
              reason:
                SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason::OrSymbol,
              reason_other: String
            ).returns(T.attached_class)
          end
          def self.new(reason:, reason_other: nil)
          end

          sig do
            override.returns(
              {
                reason:
                  SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason::TaggedSymbol,
                reason_other: String
              }
            )
          end
          def to_hash
          end

          module Reason
            extend SurgeAPI::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            BEHIND_LOGIN =
              T.let(
                :behind_login,
                SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason::TaggedSymbol
              )
            UNDER_CONSTRUCTION =
              T.let(
                :under_construction,
                SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason::TaggedSymbol
              )
            OTHER =
              T.let(
                :other,
                SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Screenshot::Reason::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        module Type
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          WEB_FORM =
            T.let(
              :web_form,
              SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                SurgeAPI::TollFreeCampaignConsentFlow::WebFormScreenshot::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class Text < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              SurgeAPI::TollFreeCampaignConsentFlow::Text,
              SurgeAPI::Internal::AnyHash
            )
          end

        sig do
          returns(
            SurgeAPI::TollFreeCampaignConsentFlow::Text::Type::TaggedSymbol
          )
        end
        attr_accessor :type

        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :keywords

        sig { params(keywords: T::Array[String]).void }
        attr_writer :keywords

        sig do
          params(
            type: SurgeAPI::TollFreeCampaignConsentFlow::Text::Type::OrSymbol,
            keywords: T::Array[String]
          ).returns(T.attached_class)
        end
        def self.new(type:, keywords: nil)
        end

        sig do
          override.returns(
            {
              type:
                SurgeAPI::TollFreeCampaignConsentFlow::Text::Type::TaggedSymbol,
              keywords: T::Array[String]
            }
          )
        end
        def to_hash
        end

        module Type
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, SurgeAPI::TollFreeCampaignConsentFlow::Text::Type)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          TEXT =
            T.let(
              :text,
              SurgeAPI::TollFreeCampaignConsentFlow::Text::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                SurgeAPI::TollFreeCampaignConsentFlow::Text::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      class PaperForm < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              SurgeAPI::TollFreeCampaignConsentFlow::PaperForm,
              SurgeAPI::Internal::AnyHash
            )
          end

        sig do
          returns(
            SurgeAPI::TollFreeCampaignConsentFlow::PaperForm::Type::TaggedSymbol
          )
        end
        attr_accessor :type

        sig do
          params(
            type:
              SurgeAPI::TollFreeCampaignConsentFlow::PaperForm::Type::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(type:)
        end

        sig do
          override.returns(
            {
              type:
                SurgeAPI::TollFreeCampaignConsentFlow::PaperForm::Type::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        module Type
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                SurgeAPI::TollFreeCampaignConsentFlow::PaperForm::Type
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PAPER_FORM =
            T.let(
              :paper_form,
              SurgeAPI::TollFreeCampaignConsentFlow::PaperForm::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                SurgeAPI::TollFreeCampaignConsentFlow::PaperForm::Type::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      sig do
        override.returns(
          T::Array[SurgeAPI::TollFreeCampaignConsentFlow::Variants]
        )
      end
      def self.variants
      end
    end
  end
end
