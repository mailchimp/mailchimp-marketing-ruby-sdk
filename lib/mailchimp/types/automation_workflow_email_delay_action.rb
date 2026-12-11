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

require_relative "../../mailchimp"

module Mailchimp
  module Types
    module AutomationWorkflowEmailDelayAction
      extend Mailchimp::Internal::Types::Enum

      PREVIOUS_CAMPAIGN_SENT = "previous_campaign_sent"
      PREVIOUS_CAMPAIGN_OPENED = "previous_campaign_opened"
      PREVIOUS_CAMPAIGN_NOT_OPENED = "previous_campaign_not_opened"
      PREVIOUS_CAMPAIGN_CLICKED_ANY = "previous_campaign_clicked_any"
      PREVIOUS_CAMPAIGN_NOT_CLICKED_ANY = "previous_campaign_not_clicked_any"
      PREVIOUS_CAMPAIGN_SPECIFIC_CLICKED = "previous_campaign_specific_clicked"
      ECOMM_BOUGHT_ANY = "ecomm_bought_any"
      ECOMM_BOUGHT_PRODUCT = "ecomm_bought_product"
      ECOMM_BOUGHT_CATEGORY = "ecomm_bought_category"
      ECOMM_NOT_BOUGHT_ANY = "ecomm_not_bought_any"
      ECOMM_ABANDONED_CART = "ecomm_abandoned_cart"
      CAMPAIGN_SENT = "campaign_sent"
      OPENED_EMAIL = "opened_email"
      NOT_OPENED_EMAIL = "not_opened_email"
      CLICKED_EMAIL = "clicked_email"
      NOT_CLICKED_EMAIL = "not_clicked_email"
      CAMPAIGN_SPECIFIC_CLICKED = "campaign_specific_clicked"
      MANUAL = "manual"
      SIGNUP = "signup"
      MERGE_CHANGED = "merge_changed"
      GROUP_ADD = "group_add"
      GROUP_REMOVE = "group_remove"
      MANDRILL_SENT = "mandrill_sent"
      MANDRILL_OPENED = "mandrill_opened"
      MANDRILL_CLICKED = "mandrill_clicked"
      MANDRILL_ANY = "mandrill_any"
      API = "api"
      GOAL = "goal"
      ANNUAL = "annual"
      BIRTHDAY = "birthday"
      DATE = "date"
      DATE_ADDED = "date_added"
      TAG_ADD = "tag_add"
    end
  end
end
