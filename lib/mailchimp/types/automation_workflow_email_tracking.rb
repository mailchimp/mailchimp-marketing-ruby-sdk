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
    # The tracking options for a campaign.
    class AutomationWorkflowEmailTracking < Internal::Types::Model
      field :capsule, -> { Mailchimp::Types::AutomationWorkflowEmailTrackingCapsule }, optional: true, nullable: false

      field :clicktale, -> { String }, optional: true, nullable: false

      field :ecomm360, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :goal_tracking, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :google_analytics, -> { String }, optional: true, nullable: false

      field :html_clicks, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :opens, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :salesforce, -> { Mailchimp::Types::AutomationWorkflowEmailTrackingSalesforce }, optional: true, nullable: false

      field :text_clicks, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
