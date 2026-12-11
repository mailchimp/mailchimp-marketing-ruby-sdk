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
    # The settings specific to A/B test campaigns.
    class CampaignsVariateSettings < Internal::Types::Model
      field :combinations, -> { Internal::Types::Array[Mailchimp::Types::CampaignsVariateSettingsCombinationsItem] }, optional: true, nullable: false

      field :contents, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :from_names, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :reply_to_addresses, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :send_times, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :subject_lines, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :test_size, -> { Integer }, optional: true, nullable: false

      field :wait_time, -> { Integer }, optional: true, nullable: false

      field :winner_criteria, -> { Mailchimp::Types::CampaignsVariateSettingsWinnerCriteria }, optional: true, nullable: false

      field :winning_campaign_id, -> { String }, optional: true, nullable: false

      field :winning_combination_id, -> { String }, optional: true, nullable: false
    end
  end
end
