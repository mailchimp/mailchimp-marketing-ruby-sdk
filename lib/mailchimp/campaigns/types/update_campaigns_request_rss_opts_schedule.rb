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
      # The schedule for sending the RSS Campaign.
      class UpdateCampaignsRequestRssOptsSchedule < Internal::Types::Model
        field :daily_send, -> { Mailchimp::Campaigns::Types::UpdateCampaignsRequestRssOptsScheduleDailySend }, optional: true, nullable: false

        field :hour, -> { Integer }, optional: true, nullable: false

        field :monthly_send_date, -> { Float }, optional: true, nullable: false

        field :weekly_send_day, -> { Mailchimp::Campaigns::Types::UpdateCampaignsRequestRssOptsScheduleWeeklySendDay }, optional: true, nullable: false
      end
    end
  end
end
