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
      # The days of the week to send a daily RSS Campaign.
      class UpdateCampaignsRequestRssOptsScheduleDailySend < Internal::Types::Model
        field :friday, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :monday, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :saturday, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :sunday, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :thursday, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :tuesday, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :wednesday, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
