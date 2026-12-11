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
    module AutomationWorkflowEmailTriggerSettingsWorkflowType
      extend Mailchimp::Internal::Types::Enum

      ABANDONED_BROWSE = "abandonedBrowse"
      ABANDONED_CART = "abandonedCart"
      API = "api"
      BEST_CUSTOMERS = "bestCustomers"
      CATEGORY_FOLLOWUP = "categoryFollowup"
      DATE_ADDED = "dateAdded"
      EMAIL_FOLLOWUP = "emailFollowup"
      EMAIL_SERIES = "emailSeries"
      GROUP_ADD = "groupAdd"
      GROUP_REMOVE = "groupRemove"
      MANDRILL = "mandrill"
      PRODUCT_FOLLOWUP = "productFollowup"
      PURCHASE_FOLLOWUP = "purchaseFollowup"
      RECURRING_EVENT = "recurringEvent"
      SPECIAL_EVENT = "specialEvent"
      VISIT_URL = "visitUrl"
      WELCOME_SERIES = "welcomeSeries"
    end
  end
end
