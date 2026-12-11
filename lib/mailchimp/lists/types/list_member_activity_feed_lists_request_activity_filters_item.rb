# frozen_string_literal: true

# Copyright © 2026 Intuit Inc.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# SPDX-License-Identifier: Apache-2.0

require_relative "../../../mailchimp"

module Mailchimp
  module Lists
    module Types
      module ListMemberActivityFeedListsRequestActivityFiltersItem
        extend Mailchimp::Internal::Types::Enum

        BOUNCE = "bounce"
        CLICK = "click"
        CONVERSATION = "conversation"
        ECOMMERCE_SIGNUP = "ecommerce_signup"
        EVENT = "event"
        WEB_ENGAGEMENT = "web_engagement"
        GENERIC_SIGNUP = "generic_signup"
        LANDING_PAGE_SIGNUP = "landing_page_signup"
        MARKETING_PERMISSION = "marketing_permission"
        NOTE = "note"
        OPEN = "open"
        ORDER = "order"
        POSTCARD_SENT = "postcard_sent"
        SENT = "sent"
        SIGNUP = "signup"
        SQUATTER_SIGNUP = "squatter_signup"
        UNSUB = "unsub"
        WEBSITE_SIGNUP = "website_signup"
        SURVEY_RESPONSE = "survey_response"
        SMS_BULK_SENT = "sms_bulk_sent"
        INBOX_THREAD = "inbox_thread"
        QBO_PAYMENT_LINK = "qbo_payment_link"
        VIDEO_CALL_TRANSCRIPTS = "video_call_transcripts"
        WHATSAPP_BULK_SENT = "whatsapp_bulk_sent"
        WHATSAPP_DELIVERED = "whatsapp_delivered"
      end
    end
  end
end
