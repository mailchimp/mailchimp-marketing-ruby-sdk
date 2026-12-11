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
  module Campaigns
    module Types
      # The settings specific to A/B test campaigns.
      class CreateCampaignsRequestVariateSettings < Internal::Types::Model
        field :from_names, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :reply_to_addresses, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :send_times, -> { Internal::Types::Array[Mailchimp::Campaigns::Types::CreateCampaignsRequestVariateSettingsSendTimesItem] }, optional: true, nullable: false

        field :subject_lines, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :test_size, -> { Integer }, optional: true, nullable: false

        field :wait_time, -> { Integer }, optional: true, nullable: false

        field :winner_criteria, -> { Mailchimp::Campaigns::Types::CreateCampaignsRequestVariateSettingsWinnerCriteria }, optional: false, nullable: false
      end
    end
  end
end
