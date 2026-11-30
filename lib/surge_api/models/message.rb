# frozen_string_literal: true

module SurgeAPI
  module Models
    # @see SurgeAPI::Resources::Messages#create
    class Message < SurgeAPI::Internal::Type::BaseModel
      # @!attribute created_at
      #   When the message was added to the conversation, in ISO8601 UTC format. Null for
      #   scheduled messages until they are created. For imported messages, this is the
      #   original creation time.
      #
      #   @return [Time, nil]
      required :created_at, Time, nil?: true

      # @!attribute id
      #   Unique identifier for the object.
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute attachments
      #
      #   @return [Array<SurgeAPI::Models::Message::Attachment>, nil]
      optional :attachments, -> { SurgeAPI::Internal::Type::ArrayOf[SurgeAPI::Message::Attachment] }

      # @!attribute blast_id
      #   The ID of the blast this message belongs to, if any. This can be used to
      #   attribute messages back to a specific blast.
      #
      #   @return [String, nil]
      optional :blast_id, String, nil?: true

      # @!attribute body
      #   The message body.
      #
      #   @return [String, nil]
      optional :body, String, nil?: true

      # @!attribute conversation
      #   A conversation with a Contact
      #
      #   @return [SurgeAPI::Models::Message::Conversation, nil]
      optional :conversation, -> { SurgeAPI::Message::Conversation }

      # @!attribute failure_reason
      #   The reason the message failed, or null if no failure reason is set.
      #
      #   @return [String, nil]
      optional :failure_reason, String, nil?: true

      # @!attribute metadata
      #   Set of key-value pairs that will be stored with the object.
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :metadata, SurgeAPI::Internal::Type::HashOf[String]

      # @!attribute status
      #   The current status of the message.
      #
      #   @return [Symbol, SurgeAPI::Models::Message::Status, nil]
      optional :status, enum: -> { SurgeAPI::Message::Status }

      # @!method initialize(created_at:, id: nil, attachments: nil, blast_id: nil, body: nil, conversation: nil, failure_reason: nil, metadata: nil, status: nil)
      #   Some parameter documentations has been truncated, see
      #   {SurgeAPI::Models::Message} for more details.
      #
      #   A Message is a communication sent to a Contact.
      #
      #   @param created_at [Time, nil] When the message was added to the conversation, in ISO8601 UTC format. Null for
      #
      #   @param id [String] Unique identifier for the object.
      #
      #   @param attachments [Array<SurgeAPI::Models::Message::Attachment>]
      #
      #   @param blast_id [String, nil] The ID of the blast this message belongs to, if any. This can be used to attribu
      #
      #   @param body [String, nil] The message body.
      #
      #   @param conversation [SurgeAPI::Models::Message::Conversation] A conversation with a Contact
      #
      #   @param failure_reason [String, nil] The reason the message failed, or null if no failure reason is set.
      #
      #   @param metadata [Hash{Symbol=>String}] Set of key-value pairs that will be stored with the object.
      #
      #   @param status [Symbol, SurgeAPI::Models::Message::Status] The current status of the message.

      class Attachment < SurgeAPI::Internal::Type::BaseModel
        # @!attribute id
        #   Unique identifier for the object.
        #
        #   @return [String, nil]
        optional :id, String

        # @!attribute type
        #   The type of attachment.
        #
        #   @return [Symbol, SurgeAPI::Models::Message::Attachment::Type, nil]
        optional :type, enum: -> { SurgeAPI::Message::Attachment::Type }

        # @!attribute url
        #   The URL of the attachment.
        #
        #   @return [String, nil]
        optional :url, String

        # @!method initialize(id: nil, type: nil, url: nil)
        #   An Attachment is a file that can be sent with a message.
        #
        #   @param id [String] Unique identifier for the object.
        #
        #   @param type [Symbol, SurgeAPI::Models::Message::Attachment::Type] The type of attachment.
        #
        #   @param url [String] The URL of the attachment.

        # The type of attachment.
        #
        # @see SurgeAPI::Models::Message::Attachment#type
        module Type
          extend SurgeAPI::Internal::Type::Enum

          FILE = :file
          IMAGE = :image
          LINK = :link
          CONTACT = :contact
          VIDEO = :video

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see SurgeAPI::Models::Message#conversation
      class Conversation < SurgeAPI::Internal::Type::BaseModel
        # @!attribute id
        #   Unique identifier for the object.
        #
        #   @return [String]
        required :id, String

        # @!attribute contact
        #   A contact who has consented to receive messages
        #
        #   @return [SurgeAPI::Models::Contact]
        required :contact, -> { SurgeAPI::Contact }

        # @!attribute phone_number
        #   This is the phone number tied to the Surge account.
        #
        #   @return [SurgeAPI::Models::Message::Conversation::PhoneNumber, nil]
        optional :phone_number, -> { SurgeAPI::Message::Conversation::PhoneNumber }

        # @!method initialize(id:, contact:, phone_number: nil)
        #   A conversation with a Contact
        #
        #   @param id [String] Unique identifier for the object.
        #
        #   @param contact [SurgeAPI::Models::Contact] A contact who has consented to receive messages
        #
        #   @param phone_number [SurgeAPI::Models::Message::Conversation::PhoneNumber] This is the phone number tied to the Surge account.

        # @see SurgeAPI::Models::Message::Conversation#phone_number
        class PhoneNumber < SurgeAPI::Internal::Type::BaseModel
          # @!attribute id
          #   Unique identifier for the phone number
          #
          #   @return [String]
          required :id, String

          # @!attribute metadata
          #   Set of key-value pairs that will be stored with the object.
          #
          #   @return [Hash{Symbol=>String}]
          required :metadata, SurgeAPI::Internal::Type::HashOf[String]

          # @!attribute name
          #   A human-readable name for the phone number
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!attribute number
          #   The sender address: an E.164 phone number, a short code, or an alphanumeric
          #   sender ID.
          #
          #   @return [String]
          required :number, String

          # @!attribute type
          #   Whether the phone number is alphanumeric, demo, local, short code, or toll-free
          #
          #   @return [Symbol, SurgeAPI::Models::Message::Conversation::PhoneNumber::Type]
          required :type, enum: -> { SurgeAPI::Message::Conversation::PhoneNumber::Type }

          # @!method initialize(id:, metadata:, name:, number:, type:)
          #   Some parameter documentations has been truncated, see
          #   {SurgeAPI::Models::Message::Conversation::PhoneNumber} for more details.
          #
          #   This is the phone number tied to the Surge account.
          #
          #   @param id [String] Unique identifier for the phone number
          #
          #   @param metadata [Hash{Symbol=>String}] Set of key-value pairs that will be stored with the object.
          #
          #   @param name [String, nil] A human-readable name for the phone number
          #
          #   @param number [String] The sender address: an E.164 phone number, a short code, or an alphanumeric send
          #
          #   @param type [Symbol, SurgeAPI::Models::Message::Conversation::PhoneNumber::Type] Whether the phone number is alphanumeric, demo, local, short code, or toll-free

          # Whether the phone number is alphanumeric, demo, local, short code, or toll-free
          #
          # @see SurgeAPI::Models::Message::Conversation::PhoneNumber#type
          module Type
            extend SurgeAPI::Internal::Type::Enum

            ALPHANUMERIC = :alphanumeric
            DEMO = :demo
            LOCAL = :local
            SHORT_CODE = :short_code
            TOLL_FREE = :toll_free

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end

      # The current status of the message.
      #
      # @see SurgeAPI::Models::Message#status
      module Status
        extend SurgeAPI::Internal::Type::Enum

        PENDING = :pending
        RECEIVED = :received
        SENT = :sent
        DELIVERED = :delivered
        FAILED = :failed

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
