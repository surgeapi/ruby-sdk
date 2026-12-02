# frozen_string_literal: true

require_relative "../test_helper"

class SurgeAPI::Test::Resources::BlockedContactsTest < SurgeAPI::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @surge.blocked_contacts.create("account_id", phone_number: "+18015551234")

    assert_pattern do
      response => SurgeAPI::BlockedContact
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        phone_number: String,
        reason: String | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @surge.blocked_contacts.list("account_id")

    assert_pattern do
      response => SurgeAPI::Internal::Cursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => SurgeAPI::BlockedContact
    end

    assert_pattern do
      row => {
        id: String,
        created_at: Time,
        phone_number: String,
        reason: String | nil
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @surge.blocked_contacts.delete("id")

    assert_pattern do
      response => SurgeAPI::BlockedContact
    end

    assert_pattern do
      response => {
        id: String,
        created_at: Time,
        phone_number: String,
        reason: String | nil
      }
    end
  end
end
