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
    # A single SMS campaign.
    class SmsCampaign < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :web_id, -> { String }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :status, -> { String }, optional: true, nullable: false

      field :channel, -> { String }, optional: true, nullable: false

      field :list_id, -> { Integer }, optional: true, nullable: false

      field :recipient_count, -> { Integer }, optional: true, nullable: false

      field :create_time, -> { String }, optional: true, nullable: false

      field :send_time, -> { String }, optional: true, nullable: false

      field :updated_at, -> { String }, optional: true, nullable: false

      field :expire_time, -> { String }, optional: true, nullable: false

      field :is_send_now, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :folder_id, -> { String }, optional: true, nullable: false

      field :segments, -> { Internal::Types::Array[Integer] }, optional: true, nullable: false

      field :excluded_segments, -> { Internal::Types::Array[Integer] }, optional: true, nullable: false

      field :campaign_segments, -> { Mailchimp::Types::SmsCampaignCampaignSegments }, optional: true, nullable: false

      field :links, -> { Internal::Types::Array[Mailchimp::Types::SmsCampaignLinksItem] }, optional: true, nullable: false, api_name: "_links"
    end
  end
end
