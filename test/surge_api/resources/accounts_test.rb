# frozen_string_literal: true

require_relative "../test_helper"

class SurgeAPI::Test::Resources::AccountsTest < SurgeAPI::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @surge.accounts.create(name: "Account #2840 - DT Precision Auto")

    assert_pattern do
      response => SurgeAPI::Account
    end

    assert_pattern do
      response => {
        id: String,
        brand_name: String | nil,
        name: String,
        organization: SurgeAPI::Organization,
        time_zone: String | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @surge.accounts.retrieve("acct_01jpqjvfg9enpt7pyxd60pcmxj")

    assert_pattern do
      response => SurgeAPI::Account
    end

    assert_pattern do
      response => {
        id: String,
        brand_name: String | nil,
        name: String,
        organization: SurgeAPI::Organization,
        time_zone: String | nil
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @surge.accounts.update("acct_01jpqjvfg9enpt7pyxd60pcmxj")

    assert_pattern do
      response => SurgeAPI::Account
    end

    assert_pattern do
      response => {
        id: String,
        brand_name: String | nil,
        name: String,
        organization: SurgeAPI::Organization,
        time_zone: String | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @surge.accounts.list

    assert_pattern do
      response => SurgeAPI::Internal::Cursor
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => SurgeAPI::Account
    end

    assert_pattern do
      row => {
        id: String,
        brand_name: String | nil,
        name: String,
        organization: SurgeAPI::Organization,
        time_zone: String | nil
      }
    end
  end

  def test_archive
    skip("Mock server tests are disabled")

    response = @surge.accounts.archive("acct_01jpqjvfg9enpt7pyxd60pcmxj")

    assert_pattern do
      response => SurgeAPI::Account
    end

    assert_pattern do
      response => {
        id: String,
        brand_name: String | nil,
        name: String,
        organization: SurgeAPI::Organization,
        time_zone: String | nil
      }
    end
  end

  def test_retrieve_status
    skip("Mock server tests are disabled")

    response = @surge.accounts.retrieve_status("acct_01jpqjvfg9enpt7pyxd60pcmxj")

    assert_pattern do
      response => SurgeAPI::AccountStatus
    end

    assert_pattern do
      response => {
        capabilities: ^(SurgeAPI::Internal::Type::HashOf[SurgeAPI::AccountStatus::Capability])
      }
    end
  end

  def test_retrieve_usage_required_params
    skip("Mock server tests are disabled")

    response =
      @surge.accounts.retrieve_usage(
        "acct_01j9a43avnfqzbjfch6pygv1td",
        end_time: "2026-04-09T16:03:00Z",
        start_time: "2026-04-09T15:03:00Z"
      )

    assert_pattern do
      response => SurgeAPI::AccountUsage
    end

    assert_pattern do
      response => {
        end_time: Time,
        line_items: ^(SurgeAPI::Internal::Type::ArrayOf[SurgeAPI::AccountUsage::LineItem]),
        start_time: Time,
        total: String
      }
    end
  end
end
