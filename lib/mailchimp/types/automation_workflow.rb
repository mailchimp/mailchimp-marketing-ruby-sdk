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
    # A summary of an individual Automation workflow's settings and content.
    class AutomationWorkflow < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::AutomationWorkflowLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :create_time, -> { String }, optional: true, nullable: false

      field :emails_sent, -> { Integer }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :recipients, -> { Mailchimp::Types::AutomationWorkflowRecipients }, optional: true, nullable: false

      field :report_summary, -> { Mailchimp::Types::AutomationWorkflowReportSummary }, optional: true, nullable: false

      field :settings, -> { Mailchimp::Types::AutomationWorkflowSettings }, optional: true, nullable: false

      field :start_time, -> { String }, optional: true, nullable: false

      field :status, -> { Mailchimp::Types::AutomationWorkflowStatus }, optional: true, nullable: false

      field :tracking, -> { Mailchimp::Types::AutomationWorkflowTracking }, optional: true, nullable: false

      field :trigger_settings, -> { Mailchimp::Types::AutomationWorkflowTriggerSettings }, optional: true, nullable: false
    end
  end
end
