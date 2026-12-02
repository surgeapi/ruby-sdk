# frozen_string_literal: true

require_relative "../test_helper"

class SurgeAPI::Test::Resources::PhoneNumbersTest < SurgeAPI::Test::ResourceTest
  def test_retrieve
    skip("Mock server tests are disabled")

    response = @surge.phone_numbers.retrieve("pn_01jsjwe4d9fx3tpymgtg958d9w")

    assert_pattern do
      response => SurgeAPI::PhoneNumber
    end

    assert_pattern do
      response => {
        id: String,
        campaign: SurgeAPI::PhoneNumber::Campaign | nil,
        campaign_id: String | nil,
        metadata: ^(SurgeAPI::Internal::Type::HashOf[String]),
        name: String | nil,
        number: String,
        type: SurgeAPI::PhoneNumber::Type,
        caller_id_name_id: String | nil
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @surge.phone_numbers.update("pn_01jsjwe4d9fx3tpymgtg958d9w")

    assert_pattern do
      response => SurgeAPI::PhoneNumber
    end

    assert_pattern do
      response => {
        id: String,
        campaign: SurgeAPI::PhoneNumber::Campaign | nil,
        campaign_id: String | nil,
        metadata: ^(SurgeAPI::Internal::Type::HashOf[String]),
        name: String | nil,
        number: String,
        type: SurgeAPI::PhoneNumber::Type,
        caller_id_name_id: String | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @surge.phone_numbers.list("acct_01j9a43avnfqzbjfch6pygv1td")

    assert_pattern do
      response => SurgeAPI::Internal::Cursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => SurgeAPI::PhoneNumber
    end

    assert_pattern do
      row => {
        id: String,
        campaign: SurgeAPI::PhoneNumber::Campaign | nil,
        campaign_id: String | nil,
        metadata: ^(SurgeAPI::Internal::Type::HashOf[String]),
        name: String | nil,
        number: String,
        type: SurgeAPI::PhoneNumber::Type,
        caller_id_name_id: String | nil
      }
    end
  end

  def test_list_available_numbers
    skip("Mock server tests are disabled")

    response = @surge.phone_numbers.list_available_numbers("acct_01j9a43avnfqzbjfch6pygv1td")

    assert_pattern do
      response => SurgeAPI::Internal::Cursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => SurgeAPI::Models::PhoneNumberListAvailableNumbersResponse
    end

    assert_pattern do
      row => {
        country: SurgeAPI::Models::PhoneNumberListAvailableNumbersResponse::Country,
        number: String,
        type: SurgeAPI::Models::PhoneNumberListAvailableNumbersResponse::Type
      }
    end
  end

  def test_purchase
    skip("Mock server tests are disabled")

    response = @surge.phone_numbers.purchase("acct_01j9a43avnfqzbjfch6pygv1td")

    assert_pattern do
      response => SurgeAPI::PhoneNumber
    end

    assert_pattern do
      response => {
        id: String,
        campaign: SurgeAPI::PhoneNumber::Campaign | nil,
        campaign_id: String | nil,
        metadata: ^(SurgeAPI::Internal::Type::HashOf[String]),
        name: String | nil,
        number: String,
        type: SurgeAPI::PhoneNumber::Type,
        caller_id_name_id: String | nil
      }
    end
  end

  def test_release
    skip("Mock server tests are disabled")

    response = @surge.phone_numbers.release("pn_01j9a43avnfqzbjfch6pygv1td")

    assert_pattern do
      response => SurgeAPI::PhoneNumber
    end

    assert_pattern do
      response => {
        id: String,
        campaign: SurgeAPI::PhoneNumber::Campaign | nil,
        campaign_id: String | nil,
        metadata: ^(SurgeAPI::Internal::Type::HashOf[String]),
        name: String | nil,
        number: String,
        type: SurgeAPI::PhoneNumber::Type,
        caller_id_name_id: String | nil
      }
    end
  end
end
