# frozen_string_literal: true

module SurgeAPI
  module Models
    module UnwrapWebhookEvent
      extend SurgeAPI::Internal::Type::Union

      discriminator :type

      variant :"call.ended", -> { SurgeAPI::CallEndedWebhookEvent }

      variant :"call_flow_event.created", -> { SurgeAPI::CallFlowEventCreatedWebhookEvent }

      variant :"caller_id_name.approved", -> { SurgeAPI::CallerIDNameApprovedWebhookEvent }

      variant :"caller_id_name.rejected", -> { SurgeAPI::CallerIDNameRejectedWebhookEvent }

      variant :"caller_id_name.submitted", -> { SurgeAPI::CallerIDNameSubmittedWebhookEvent }

      variant :"campaign.approved", -> { SurgeAPI::CampaignApprovedWebhookEvent }

      variant :"campaign.rejected", -> { SurgeAPI::CampaignRejectedWebhookEvent }

      variant :"campaign.submitted", -> { SurgeAPI::CampaignSubmittedWebhookEvent }

      variant :"campaign.warning", -> { SurgeAPI::CampaignWarningWebhookEvent }

      variant :"contact.opted_in", -> { SurgeAPI::ContactOptedInWebhookEvent }

      variant :"contact.opted_out", -> { SurgeAPI::ContactOptedOutWebhookEvent }

      variant :"conversation.created", -> { SurgeAPI::ConversationCreatedWebhookEvent }

      variant :"link.followed", -> { SurgeAPI::LinkFollowedWebhookEvent }

      variant :"message.delivered", -> { SurgeAPI::MessageDeliveredWebhookEvent }

      variant :"message.failed", -> { SurgeAPI::MessageFailedWebhookEvent }

      variant :"message.received", -> { SurgeAPI::MessageReceivedWebhookEvent }

      variant :"message.sent", -> { SurgeAPI::MessageSentWebhookEvent }

      variant :"number_import.failed", -> { SurgeAPI::NumberImportFailedWebhookEvent }

      variant :"phone_number.attached_to_campaign", -> { SurgeAPI::PhoneNumberAttachedToCampaignWebhookEvent }

      variant :"phone_number.imported", -> { SurgeAPI::PhoneNumberImportedWebhookEvent }

      variant :"recording.completed", -> { SurgeAPI::RecordingCompletedWebhookEvent }

      variant :"voicemail.received", -> { SurgeAPI::VoicemailReceivedWebhookEvent }

      # @!method self.variants
      #   @return [Array(SurgeAPI::Models::CallEndedWebhookEvent, SurgeAPI::Models::CallFlowEventCreatedWebhookEvent, SurgeAPI::Models::CallerIDNameApprovedWebhookEvent, SurgeAPI::Models::CallerIDNameRejectedWebhookEvent, SurgeAPI::Models::CallerIDNameSubmittedWebhookEvent, SurgeAPI::Models::CampaignApprovedWebhookEvent, SurgeAPI::Models::CampaignRejectedWebhookEvent, SurgeAPI::Models::CampaignSubmittedWebhookEvent, SurgeAPI::Models::CampaignWarningWebhookEvent, SurgeAPI::Models::ContactOptedInWebhookEvent, SurgeAPI::Models::ContactOptedOutWebhookEvent, SurgeAPI::Models::ConversationCreatedWebhookEvent, SurgeAPI::Models::LinkFollowedWebhookEvent, SurgeAPI::Models::MessageDeliveredWebhookEvent, SurgeAPI::Models::MessageFailedWebhookEvent, SurgeAPI::Models::MessageReceivedWebhookEvent, SurgeAPI::Models::MessageSentWebhookEvent, SurgeAPI::Models::NumberImportFailedWebhookEvent, SurgeAPI::Models::PhoneNumberAttachedToCampaignWebhookEvent, SurgeAPI::Models::PhoneNumberImportedWebhookEvent, SurgeAPI::Models::RecordingCompletedWebhookEvent, SurgeAPI::Models::VoicemailReceivedWebhookEvent)]
    end
  end
end
