# typed: strong

module SurgeAPI
  Account = SurgeAPI::Models::Account

  AccountArchiveParams = SurgeAPI::Models::AccountArchiveParams

  AccountCreateParams = SurgeAPI::Models::AccountCreateParams

  AccountListParams = SurgeAPI::Models::AccountListParams

  AccountRetrieveParams = SurgeAPI::Models::AccountRetrieveParams

  AccountRetrieveStatusParams = SurgeAPI::Models::AccountRetrieveStatusParams

  AccountRetrieveUsageParams = SurgeAPI::Models::AccountRetrieveUsageParams

  AccountStatus = SurgeAPI::Models::AccountStatus

  AccountUpdateParams = SurgeAPI::Models::AccountUpdateParams

  AccountUsage = SurgeAPI::Models::AccountUsage

  AttachmentGetFileParams = SurgeAPI::Models::AttachmentGetFileParams

  AudienceAddContactParams = SurgeAPI::Models::AudienceAddContactParams

  AudienceCreateParams = SurgeAPI::Models::AudienceCreateParams

  AudienceListContactsParams = SurgeAPI::Models::AudienceListContactsParams

  Blast = SurgeAPI::Models::Blast

  BlastCreateParams = SurgeAPI::Models::BlastCreateParams

  BlockedContact = SurgeAPI::Models::BlockedContact

  BlockedContactCreateParams = SurgeAPI::Models::BlockedContactCreateParams

  BlockedContactDeleteParams = SurgeAPI::Models::BlockedContactDeleteParams

  BlockedContactListParams = SurgeAPI::Models::BlockedContactListParams

  CallEndedWebhookEvent = SurgeAPI::Models::CallEndedWebhookEvent

  CallerIDNameApprovedWebhookEvent =
    SurgeAPI::Models::CallerIDNameApprovedWebhookEvent

  CallerIDNameRejectedWebhookEvent =
    SurgeAPI::Models::CallerIDNameRejectedWebhookEvent

  CallerIDNameSubmittedWebhookEvent =
    SurgeAPI::Models::CallerIDNameSubmittedWebhookEvent

  CallFlowEventCreatedWebhookEvent =
    SurgeAPI::Models::CallFlowEventCreatedWebhookEvent

  Campaign = SurgeAPI::Models::Campaign

  CampaignApprovedWebhookEvent = SurgeAPI::Models::CampaignApprovedWebhookEvent

  CampaignCreateParams = SurgeAPI::Models::CampaignCreateParams

  CampaignListParams = SurgeAPI::Models::CampaignListParams

  CampaignParams = SurgeAPI::Models::CampaignParams

  CampaignRejectedWebhookEvent = SurgeAPI::Models::CampaignRejectedWebhookEvent

  CampaignResendBrandVerificationMessageParams =
    SurgeAPI::Models::CampaignResendBrandVerificationMessageParams

  CampaignRetrieveParams = SurgeAPI::Models::CampaignRetrieveParams

  CampaignSubmittedWebhookEvent =
    SurgeAPI::Models::CampaignSubmittedWebhookEvent

  CampaignUpdateParams = SurgeAPI::Models::CampaignUpdateParams

  CampaignWarningWebhookEvent = SurgeAPI::Models::CampaignWarningWebhookEvent

  Contact = SurgeAPI::Models::Contact

  ContactCreateParams = SurgeAPI::Models::ContactCreateParams

  ContactListParams = SurgeAPI::Models::ContactListParams

  ContactOptedInWebhookEvent = SurgeAPI::Models::ContactOptedInWebhookEvent

  ContactOptedOutWebhookEvent = SurgeAPI::Models::ContactOptedOutWebhookEvent

  ContactRetrieveParams = SurgeAPI::Models::ContactRetrieveParams

  ContactUpdateParams = SurgeAPI::Models::ContactUpdateParams

  ConversationCreatedWebhookEvent =
    SurgeAPI::Models::ConversationCreatedWebhookEvent

  Error = SurgeAPI::Models::Error

  LinkFollowedWebhookEvent = SurgeAPI::Models::LinkFollowedWebhookEvent

  Message = SurgeAPI::Models::Message

  MessageCreateParams = SurgeAPI::Models::MessageCreateParams

  MessageDeliveredWebhookEvent = SurgeAPI::Models::MessageDeliveredWebhookEvent

  MessageFailedWebhookEvent = SurgeAPI::Models::MessageFailedWebhookEvent

  MessageListParams = SurgeAPI::Models::MessageListParams

  MessageParams = SurgeAPI::Models::MessageParams

  MessageReceivedWebhookEvent = SurgeAPI::Models::MessageReceivedWebhookEvent

  MessageRetrieveParams = SurgeAPI::Models::MessageRetrieveParams

  MessageSentWebhookEvent = SurgeAPI::Models::MessageSentWebhookEvent

  NumberImportFailedWebhookEvent =
    SurgeAPI::Models::NumberImportFailedWebhookEvent

  Organization = SurgeAPI::Models::Organization

  PhoneNumber = SurgeAPI::Models::PhoneNumber

  PhoneNumberAttachedToCampaignWebhookEvent =
    SurgeAPI::Models::PhoneNumberAttachedToCampaignWebhookEvent

  PhoneNumberImportedWebhookEvent =
    SurgeAPI::Models::PhoneNumberImportedWebhookEvent

  PhoneNumberListAvailableNumbersParams =
    SurgeAPI::Models::PhoneNumberListAvailableNumbersParams

  PhoneNumberListParams = SurgeAPI::Models::PhoneNumberListParams

  PhoneNumberPurchaseParams = SurgeAPI::Models::PhoneNumberPurchaseParams

  PhoneNumberReleaseParams = SurgeAPI::Models::PhoneNumberReleaseParams

  PhoneNumberRetrieveParams = SurgeAPI::Models::PhoneNumberRetrieveParams

  PhoneNumberUpdateParams = SurgeAPI::Models::PhoneNumberUpdateParams

  RecordingCompletedWebhookEvent =
    SurgeAPI::Models::RecordingCompletedWebhookEvent

  RecordingDeleteParams = SurgeAPI::Models::RecordingDeleteParams

  RecordingGetFileParams = SurgeAPI::Models::RecordingGetFileParams

  RecordingListParams = SurgeAPI::Models::RecordingListParams

  RecordingRetrieveParams = SurgeAPI::Models::RecordingRetrieveParams

  TollFreeCampaign = SurgeAPI::Models::TollFreeCampaign

  TollFreeCampaignConsentFlow = SurgeAPI::Models::TollFreeCampaignConsentFlow

  TollFreeCampaignCreateParams = SurgeAPI::Models::TollFreeCampaignCreateParams

  TollFreeCampaignListParams = SurgeAPI::Models::TollFreeCampaignListParams

  TollFreeCampaignParams = SurgeAPI::Models::TollFreeCampaignParams

  TollFreeCampaignRetrieveParams =
    SurgeAPI::Models::TollFreeCampaignRetrieveParams

  TollFreeCampaignUpdateParams = SurgeAPI::Models::TollFreeCampaignUpdateParams

  UnwrapWebhookEvent = SurgeAPI::Models::UnwrapWebhookEvent

  User = SurgeAPI::Models::User

  UserCreateParams = SurgeAPI::Models::UserCreateParams

  UserCreateTokenParams = SurgeAPI::Models::UserCreateTokenParams

  UserDeleteParams = SurgeAPI::Models::UserDeleteParams

  UserListParams = SurgeAPI::Models::UserListParams

  UserRetrieveParams = SurgeAPI::Models::UserRetrieveParams

  UserTokenResponse = SurgeAPI::Models::UserTokenResponse

  UserUpdateParams = SurgeAPI::Models::UserUpdateParams

  Verification = SurgeAPI::Models::Verification

  VerificationCheck = SurgeAPI::Models::VerificationCheck

  VerificationCheckParams = SurgeAPI::Models::VerificationCheckParams

  VerificationCreateParams = SurgeAPI::Models::VerificationCreateParams

  VoicemailReceivedWebhookEvent =
    SurgeAPI::Models::VoicemailReceivedWebhookEvent

  WebhookUnwrapParams = SurgeAPI::Models::WebhookUnwrapParams
end
