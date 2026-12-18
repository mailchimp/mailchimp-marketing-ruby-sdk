# frozen_string_literal: true

# Integration tests for the mailchimp-marketing gem.
#
# These tests install the built gem (see ../run.sh) and make real requests to
# https://api.mailchimp.com. They run in order because later steps use IDs from
# earlier ones, and they clean up the member and contact they create.

require "digest"
require "minitest/autorun"
require "mailchimp"

TOKEN = ENV.fetch("MAILCHIMP_MARKETING_INTEGRATION_TEST_TOKEN", "")
BASE_EMAIL = ENV.fetch("MAILCHIMP_MARKETING_INTEGRATION_TEST_EMAIL", "")

raise "MAILCHIMP_MARKETING_INTEGRATION_TEST_TOKEN and MAILCHIMP_MARKETING_INTEGRATION_TEST_EMAIL must be set" if TOKEN.empty? || BASE_EMAIL.empty?

# Tag each run's addresses so parallel or repeated runs never collide.
RUN_ID = if ENV["GITHUB_RUN_ID"].to_s.empty?
           (Time.now.to_f * 1000).to_i.to_s
         else
           "#{ENV.fetch("GITHUB_RUN_ID")}-#{ENV.fetch("GITHUB_RUN_ATTEMPT", "1")}"
         end

def tagged_email(tag)
  local, domain = BASE_EMAIL.split("@")
  "#{local}+ruby-#{tag}-#{RUN_ID}@#{domain}".downcase
end

def subscriber_hash(email)
  Digest::MD5.hexdigest(email.downcase)
end

CLIENT = Mailchimp::Client.new(token: TOKEN)

MEMBER_EMAIL = tagged_email("member")
CONTACT_EMAIL = tagged_email("contact")

# Shared between the ordered steps below. An audience's ID is the same as its list's ID.
State = Struct.new(:list_id, :contact_id, :member_created, :member_deleted, :contact_forgotten)
STATE = State.new(nil, nil, false, false, false)

puts "Member: #{MEMBER_EMAIL}"
puts "Contact: #{CONTACT_EMAIL}"

# If a step fails partway through, still remove what this run created.
Minitest.after_run do
  if STATE.contact_id && !STATE.contact_forgotten
    begin
      CLIENT.audiences.post_audiences_contacts_actions_forget(audience_id: STATE.list_id, contact_id: STATE.contact_id)
    rescue StandardError => e
      warn "Cleanup: forgetting the contact failed: #{e}"
    end
  end
  if STATE.member_created && !STATE.member_deleted
    begin
      CLIENT.lists.create_member_action_delete_permanent(list_id: STATE.list_id, subscriber_hash: subscriber_hash(MEMBER_EMAIL))
    rescue StandardError => e
      warn "Cleanup: deleting the member failed: #{e}"
    end
  end
end

describe "Mailchimp Marketing API" do
  # Run the steps in the order they're written.
  i_suck_and_my_tests_are_order_dependent!

  it "GET /3.0/ping" do
    response = CLIENT.ping.list

    refute_nil response.health_status, "ping returned no health_status"
  end

  it "GET /3.0/lists, creating a list if there are none" do
    # The pager starts at offset 1 unless offset is given.
    first = CLIENT.lists.list(count: 1, offset: 0).first

    if first&.id
      STATE.list_id = first.id
    else
      local, domain = BASE_EMAIL.split("@")
      created = CLIENT.lists.create(
        name: "SDK integration tests",
        contact: {
          company: "Mailchimp",
          address1: "405 N Angier Ave NE",
          city: "Atlanta",
          state: "GA",
          zip: "30308",
          country: "US"
        },
        permission_reminder: "You are receiving this because this address is used for SDK integration tests.",
        campaign_defaults: {
          from_name: "Mailchimp SDK integration tests",
          from_email: "#{local}@#{domain}",
          subject: "SDK integration tests",
          language: "en"
        },
        email_type_option: false
      )

      refute_nil created.id, "creating a list returned no id"
      STATE.list_id = created.id
    end
  end

  it "GET /3.0/lists/{list_id}" do
    list = CLIENT.lists.get(list_id: STATE.list_id)

    assert_equal STATE.list_id, list.id
  end

  it "POST /3.0/lists/{list_id}/members" do
    member = CLIENT.lists.create_member(
      list_id: STATE.list_id,
      email_address: MEMBER_EMAIL,
      status: "subscribed"
    )
    STATE.member_created = true

    assert_equal MEMBER_EMAIL, member.email_address&.downcase
    assert_equal "subscribed", member.status
  end

  it "POST /3.0/audiences/{audience_id}/contacts" do
    contact = CLIENT.audiences.create_audience_contact(
      audience_id: STATE.list_id,
      email_channel: {
        email: CONTACT_EMAIL,
        marketing_consent: { status: "confirmed" }
      }
    )

    refute_nil contact.id, "creating a contact returned no id"
    STATE.contact_id = contact.id
  end

  it "GET /3.0/audiences/{audience_id}/contacts/{contact_id} has source API - Generic" do
    contact = CLIENT.audiences.get_audience_contact(audience_id: STATE.list_id, contact_id: STATE.contact_id)

    assert_equal STATE.contact_id, contact.id
    assert_equal "API - Generic", contact.source&.name
  end

  it "PATCH /3.0/audiences/{audience_id}/contacts/{contact_id} sets FNAME" do
    contact = CLIENT.audiences.patch_audience_contact(
      audience_id: STATE.list_id,
      contact_id: STATE.contact_id,
      merge_fields: { "FNAME" => "Freddie" }
    )

    assert_equal "Freddie", contact.merge_fields&.[]("FNAME")
  end

  it "POST /3.0/audiences/{audience_id}/contacts/{contact_id}/actions/forget" do
    CLIENT.audiences.post_audiences_contacts_actions_forget(audience_id: STATE.list_id, contact_id: STATE.contact_id)
    STATE.contact_forgotten = true
  end

  it "POST /3.0/lists/{list_id}/members/{subscriber_hash}/actions/delete-permanent" do
    CLIENT.lists.create_member_action_delete_permanent(
      list_id: STATE.list_id,
      subscriber_hash: subscriber_hash(MEMBER_EMAIL)
    )
    STATE.member_deleted = true
  end

  it "GET /3.0/batches" do
    batches = CLIENT.batches.list(count: 1, offset: 0).first(1)

    assert_kind_of Array, batches
  end

  it "GET /3.0/ecommerce/stores" do
    stores = CLIENT.ecommerce.list_stores(count: 1, offset: 0).first(1)

    assert_kind_of Array, stores
  end
end
