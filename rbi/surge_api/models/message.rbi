# typed: strong

module SurgeAPI
  module Models
    class Message < SurgeAPI::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(SurgeAPI::Message, SurgeAPI::Internal::AnyHash) }

      # When the message was added to the conversation, in ISO8601 UTC format. Null for
      # scheduled messages until they are created. For imported messages, this is the
      # original creation time.
      sig { returns(T.nilable(Time)) }
      attr_accessor :created_at

      # Unique identifier for the object.
      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      sig { returns(T.nilable(T::Array[SurgeAPI::Message::Attachment])) }
      attr_reader :attachments

      sig do
        params(
          attachments: T::Array[SurgeAPI::Message::Attachment::OrHash]
        ).void
      end
      attr_writer :attachments

      # The ID of the blast this message belongs to, if any. This can be used to
      # attribute messages back to a specific blast.
      sig { returns(T.nilable(String)) }
      attr_accessor :blast_id

      # The message body.
      sig { returns(T.nilable(String)) }
      attr_accessor :body

      # A conversation with a Contact
      sig { returns(T.nilable(SurgeAPI::Message::Conversation)) }
      attr_reader :conversation

      sig { params(conversation: SurgeAPI::Message::Conversation::OrHash).void }
      attr_writer :conversation

      # The reason the message failed, or null if no failure reason is set.
      sig { returns(T.nilable(String)) }
      attr_accessor :failure_reason

      # Set of key-value pairs that will be stored with the object.
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :metadata

      sig { params(metadata: T::Hash[Symbol, String]).void }
      attr_writer :metadata

      # The current status of the message.
      sig { returns(T.nilable(SurgeAPI::Message::Status::TaggedSymbol)) }
      attr_reader :status

      sig { params(status: SurgeAPI::Message::Status::OrSymbol).void }
      attr_writer :status

      # A Message is a communication sent to a Contact.
      sig do
        params(
          created_at: T.nilable(Time),
          id: String,
          attachments: T::Array[SurgeAPI::Message::Attachment::OrHash],
          blast_id: T.nilable(String),
          body: T.nilable(String),
          conversation: SurgeAPI::Message::Conversation::OrHash,
          failure_reason: T.nilable(String),
          metadata: T::Hash[Symbol, String],
          status: SurgeAPI::Message::Status::OrSymbol
        ).returns(T.attached_class)
      end
      def self.new(
        # When the message was added to the conversation, in ISO8601 UTC format. Null for
        # scheduled messages until they are created. For imported messages, this is the
        # original creation time.
        created_at:,
        # Unique identifier for the object.
        id: nil,
        attachments: nil,
        # The ID of the blast this message belongs to, if any. This can be used to
        # attribute messages back to a specific blast.
        blast_id: nil,
        # The message body.
        body: nil,
        # A conversation with a Contact
        conversation: nil,
        # The reason the message failed, or null if no failure reason is set.
        failure_reason: nil,
        # Set of key-value pairs that will be stored with the object.
        metadata: nil,
        # The current status of the message.
        status: nil
      )
      end

      sig do
        override.returns(
          {
            created_at: T.nilable(Time),
            id: String,
            attachments: T::Array[SurgeAPI::Message::Attachment],
            blast_id: T.nilable(String),
            body: T.nilable(String),
            conversation: SurgeAPI::Message::Conversation,
            failure_reason: T.nilable(String),
            metadata: T::Hash[Symbol, String],
            status: SurgeAPI::Message::Status::TaggedSymbol
          }
        )
      end
      def to_hash
      end

      class Attachment < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(SurgeAPI::Message::Attachment, SurgeAPI::Internal::AnyHash)
          end

        # Unique identifier for the object.
        sig { returns(T.nilable(String)) }
        attr_reader :id

        sig { params(id: String).void }
        attr_writer :id

        # The type of attachment.
        sig do
          returns(T.nilable(SurgeAPI::Message::Attachment::Type::TaggedSymbol))
        end
        attr_reader :type

        sig { params(type: SurgeAPI::Message::Attachment::Type::OrSymbol).void }
        attr_writer :type

        # The URL of the attachment.
        sig { returns(T.nilable(String)) }
        attr_reader :url

        sig { params(url: String).void }
        attr_writer :url

        # An Attachment is a file that can be sent with a message.
        sig do
          params(
            id: String,
            type: SurgeAPI::Message::Attachment::Type::OrSymbol,
            url: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Unique identifier for the object.
          id: nil,
          # The type of attachment.
          type: nil,
          # The URL of the attachment.
          url: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              type: SurgeAPI::Message::Attachment::Type::TaggedSymbol,
              url: String
            }
          )
        end
        def to_hash
        end

        # The type of attachment.
        module Type
          extend SurgeAPI::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, SurgeAPI::Message::Attachment::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FILE = T.let(:file, SurgeAPI::Message::Attachment::Type::TaggedSymbol)
          IMAGE =
            T.let(:image, SurgeAPI::Message::Attachment::Type::TaggedSymbol)
          LINK = T.let(:link, SurgeAPI::Message::Attachment::Type::TaggedSymbol)
          CONTACT =
            T.let(:contact, SurgeAPI::Message::Attachment::Type::TaggedSymbol)
          VIDEO =
            T.let(:video, SurgeAPI::Message::Attachment::Type::TaggedSymbol)

          sig do
            override.returns(
              T::Array[SurgeAPI::Message::Attachment::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class Conversation < SurgeAPI::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(SurgeAPI::Message::Conversation, SurgeAPI::Internal::AnyHash)
          end

        # Unique identifier for the object.
        sig { returns(String) }
        attr_accessor :id

        # A contact who has consented to receive messages
        sig { returns(SurgeAPI::Contact) }
        attr_reader :contact

        sig { params(contact: SurgeAPI::Contact::OrHash).void }
        attr_writer :contact

        # This is the phone number tied to the Surge account.
        sig { returns(T.nilable(SurgeAPI::Message::Conversation::PhoneNumber)) }
        attr_reader :phone_number

        sig do
          params(
            phone_number: SurgeAPI::Message::Conversation::PhoneNumber::OrHash
          ).void
        end
        attr_writer :phone_number

        # A conversation with a Contact
        sig do
          params(
            id: String,
            contact: SurgeAPI::Contact::OrHash,
            phone_number: SurgeAPI::Message::Conversation::PhoneNumber::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Unique identifier for the object.
          id:,
          # A contact who has consented to receive messages
          contact:,
          # This is the phone number tied to the Surge account.
          phone_number: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              contact: SurgeAPI::Contact,
              phone_number: SurgeAPI::Message::Conversation::PhoneNumber
            }
          )
        end
        def to_hash
        end

        class PhoneNumber < SurgeAPI::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                SurgeAPI::Message::Conversation::PhoneNumber,
                SurgeAPI::Internal::AnyHash
              )
            end

          # Unique identifier for the phone number
          sig { returns(String) }
          attr_accessor :id

          # Set of key-value pairs that will be stored with the object.
          sig { returns(T::Hash[Symbol, String]) }
          attr_accessor :metadata

          # A human-readable name for the phone number
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # The sender address: an E.164 phone number, a short code, or an alphanumeric
          # sender ID.
          sig { returns(String) }
          attr_accessor :number

          # Whether the phone number is alphanumeric, demo, local, short code, or toll-free
          sig do
            returns(
              SurgeAPI::Message::Conversation::PhoneNumber::Type::TaggedSymbol
            )
          end
          attr_accessor :type

          # This is the phone number tied to the Surge account.
          sig do
            params(
              id: String,
              metadata: T::Hash[Symbol, String],
              name: T.nilable(String),
              number: String,
              type: SurgeAPI::Message::Conversation::PhoneNumber::Type::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Unique identifier for the phone number
            id:,
            # Set of key-value pairs that will be stored with the object.
            metadata:,
            # A human-readable name for the phone number
            name:,
            # The sender address: an E.164 phone number, a short code, or an alphanumeric
            # sender ID.
            number:,
            # Whether the phone number is alphanumeric, demo, local, short code, or toll-free
            type:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                metadata: T::Hash[Symbol, String],
                name: T.nilable(String),
                number: String,
                type:
                  SurgeAPI::Message::Conversation::PhoneNumber::Type::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # Whether the phone number is alphanumeric, demo, local, short code, or toll-free
          module Type
            extend SurgeAPI::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  SurgeAPI::Message::Conversation::PhoneNumber::Type
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALPHANUMERIC =
              T.let(
                :alphanumeric,
                SurgeAPI::Message::Conversation::PhoneNumber::Type::TaggedSymbol
              )
            DEMO =
              T.let(
                :demo,
                SurgeAPI::Message::Conversation::PhoneNumber::Type::TaggedSymbol
              )
            LOCAL =
              T.let(
                :local,
                SurgeAPI::Message::Conversation::PhoneNumber::Type::TaggedSymbol
              )
            SHORT_CODE =
              T.let(
                :short_code,
                SurgeAPI::Message::Conversation::PhoneNumber::Type::TaggedSymbol
              )
            TOLL_FREE =
              T.let(
                :toll_free,
                SurgeAPI::Message::Conversation::PhoneNumber::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  SurgeAPI::Message::Conversation::PhoneNumber::Type::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end

      # The current status of the message.
      module Status
        extend SurgeAPI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, SurgeAPI::Message::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PENDING = T.let(:pending, SurgeAPI::Message::Status::TaggedSymbol)
        RECEIVED = T.let(:received, SurgeAPI::Message::Status::TaggedSymbol)
        SENT = T.let(:sent, SurgeAPI::Message::Status::TaggedSymbol)
        DELIVERED = T.let(:delivered, SurgeAPI::Message::Status::TaggedSymbol)
        FAILED = T.let(:failed, SurgeAPI::Message::Status::TaggedSymbol)

        sig do
          override.returns(T::Array[SurgeAPI::Message::Status::TaggedSymbol])
        end
        def self.values
        end
      end
    end
  end
end
