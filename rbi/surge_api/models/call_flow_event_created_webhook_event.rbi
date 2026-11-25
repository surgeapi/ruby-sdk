# typed: strong

module SurgeAPI
  module Models
    class CallFlowEventCreatedWebhookEvent < SurgeAPI::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            SurgeAPI::CallFlowEventCreatedWebhookEvent,
            SurgeAPI::Internal::AnyHash
          )
        end

      # The ID of the account in which this event occurred
      sig { returns(String) }
      attr_accessor :account_id

      # The data associated with the event
      sig { returns(SurgeAPI::CallFlowEventCreatedWebhookEvent::Data) }
      attr_reader :data

      sig do
        params(
          data: SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::OrHash
        ).void
      end
      attr_writer :data

      # The timestamp when this event occurred, in ISO8601 format
      sig { returns(Time) }
      attr_accessor :timestamp

      # The type of the event. Always `call_flow_event.created` for this event.
      sig { returns(Symbol) }
      attr_accessor :type

      sig do
        params(
          account_id: String,
          data: SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::OrHash,
          timestamp: Time,
          type: Symbol
        ).returns(T.attached_class)
      end
      def self.new(
        # The ID of the account in which this event occurred
        account_id:,
        # The data associated with the event
        data:,
        # The timestamp when this event occurred, in ISO8601 format
        timestamp:,
        # The type of the event. Always `call_flow_event.created` for this event.
        type: :"call_flow_event.created"
      )
      end

      sig do
        override.returns(
          {
            account_id: String,
            data: SurgeAPI::CallFlowEventCreatedWebhookEvent::Data,
            timestamp: Time,
            type: Symbol
          }
        )
      end
      def to_hash
      end

      class Data < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              SurgeAPI::CallFlowEventCreatedWebhookEvent::Data,
              SurgeAPI::Internal::AnyHash
            )
          end

        # The inbound call that reached the node
        sig { returns(SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call) }
        attr_reader :call

        sig do
          params(
            call: SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call::OrHash
          ).void
        end
        attr_writer :call

        # The published call flow version used for this call
        sig do
          returns(SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::CallFlow)
        end
        attr_reader :call_flow

        sig do
          params(
            call_flow:
              SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::CallFlow::OrHash
          ).void
        end
        attr_writer :call_flow

        # The latest matched gather result for each IVR node, keyed by node ID
        sig do
          returns(
            T::Hash[
              Symbol,
              SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Input
            ]
          )
        end
        attr_accessor :inputs

        # Metadata configured on the node, or an empty object
        sig do
          returns(
            T::Hash[
              Symbol,
              T.nilable(
                SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Metadata::Variants
              )
            ]
          )
        end
        attr_accessor :metadata

        # The event name configured on the node
        sig { returns(String) }
        attr_accessor :name

        # The data associated with the event
        sig do
          params(
            call:
              SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call::OrHash,
            call_flow:
              SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::CallFlow::OrHash,
            inputs:
              T::Hash[
                Symbol,
                SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Input::OrHash
              ],
            metadata:
              T::Hash[
                Symbol,
                T.nilable(
                  SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Metadata::Variants
                )
              ],
            name: String
          ).returns(T.attached_class)
        end
        def self.new(
          # The inbound call that reached the node
          call:,
          # The published call flow version used for this call
          call_flow:,
          # The latest matched gather result for each IVR node, keyed by node ID
          inputs:,
          # Metadata configured on the node, or an empty object
          metadata:,
          # The event name configured on the node
          name:
        )
        end

        sig do
          override.returns(
            {
              call: SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call,
              call_flow:
                SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::CallFlow,
              inputs:
                T::Hash[
                  Symbol,
                  SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Input
                ],
              metadata:
                T::Hash[
                  Symbol,
                  T.nilable(
                    SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Metadata::Variants
                  )
                ],
              name: String
            }
          )
        end
        def to_hash
        end

        class Call < SurgeAPI::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call,
                SurgeAPI::Internal::AnyHash
              )
            end

          # The unique identifier for the call
          sig { returns(String) }
          attr_accessor :id

          sig do
            returns(
              SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call::Contact
            )
          end
          attr_reader :contact

          sig do
            params(
              contact:
                SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call::Contact::OrHash
            ).void
          end
          attr_writer :contact

          # The caller's E.164 number
          sig { returns(T.nilable(String)) }
          attr_accessor :from

          sig { returns(Time) }
          attr_accessor :initiated_at

          # The Surge phone number ID
          sig { returns(T.nilable(String)) }
          attr_accessor :phone_number_id

          # The Surge number called
          sig { returns(T.nilable(String)) }
          attr_accessor :to

          # The inbound call that reached the node
          sig do
            params(
              id: String,
              contact:
                SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call::Contact::OrHash,
              from: T.nilable(String),
              initiated_at: Time,
              phone_number_id: T.nilable(String),
              to: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # The unique identifier for the call
            id:,
            contact:,
            # The caller's E.164 number
            from:,
            initiated_at:,
            # The Surge phone number ID
            phone_number_id:,
            # The Surge number called
            to:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                contact:
                  SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call::Contact,
                from: T.nilable(String),
                initiated_at: Time,
                phone_number_id: T.nilable(String),
                to: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          class Contact < SurgeAPI::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Call::Contact,
                  SurgeAPI::Internal::AnyHash
                )
              end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(T.nilable(String)) }
            attr_accessor :email

            sig { returns(T.nilable(String)) }
            attr_accessor :first_name

            sig { returns(T.nilable(String)) }
            attr_accessor :last_name

            sig { returns(T::Hash[Symbol, T.anything]) }
            attr_accessor :metadata

            sig { returns(String) }
            attr_accessor :phone_number

            sig do
              params(
                id: String,
                email: T.nilable(String),
                first_name: T.nilable(String),
                last_name: T.nilable(String),
                metadata: T::Hash[Symbol, T.anything],
                phone_number: String
              ).returns(T.attached_class)
            end
            def self.new(
              id:,
              email:,
              first_name:,
              last_name:,
              metadata:,
              phone_number:
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  email: T.nilable(String),
                  first_name: T.nilable(String),
                  last_name: T.nilable(String),
                  metadata: T::Hash[Symbol, T.anything],
                  phone_number: String
                }
              )
            end
            def to_hash
            end
          end
        end

        class CallFlow < SurgeAPI::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::CallFlow,
                SurgeAPI::Internal::AnyHash
              )
            end

          # The call flow ID
          sig { returns(String) }
          attr_accessor :id

          sig { returns(Integer) }
          attr_accessor :version

          # The published call flow version used for this call
          sig { params(id: String, version: Integer).returns(T.attached_class) }
          def self.new(
            # The call flow ID
            id:,
            version:
          )
          end

          sig { override.returns({ id: String, version: Integer }) }
          def to_hash
          end
        end

        class Input < SurgeAPI::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Input,
                SurgeAPI::Internal::AnyHash
              )
            end

          # Digits entered by the caller
          sig { returns(T.nilable(String)) }
          attr_accessor :digits

          # Matched option key
          sig { returns(T.nilable(String)) }
          attr_accessor :option

          # Recognized speech
          sig { returns(T.nilable(String)) }
          attr_accessor :speech

          sig do
            params(
              digits: T.nilable(String),
              option: T.nilable(String),
              speech: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # Digits entered by the caller
            digits:,
            # Matched option key
            option:,
            # Recognized speech
            speech:
          )
          end

          sig do
            override.returns(
              {
                digits: T.nilable(String),
                option: T.nilable(String),
                speech: T.nilable(String)
              }
            )
          end
          def to_hash
          end
        end

        module Metadata
          extend SurgeAPI::Internal::Type::Union

          Variants =
            T.type_alias { T.nilable(T.any(String, Float, T::Boolean)) }

          sig do
            override.returns(
              T::Array[
                SurgeAPI::CallFlowEventCreatedWebhookEvent::Data::Metadata::Variants
              ]
            )
          end
          def self.variants
          end
        end
      end
    end
  end
end
