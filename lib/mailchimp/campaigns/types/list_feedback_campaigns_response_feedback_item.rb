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
      # A specific feedback message from a specific campaign.
      class ListFeedbackCampaignsResponseFeedbackItem < Internal::Types::Model
        field :links, -> { Internal::Types::Array[Mailchimp::Campaigns::Types::ListFeedbackCampaignsResponseFeedbackItemLinksItem] }, optional: true, nullable: false, api_name: "_links"

        field :block_id, -> { Integer }, optional: true, nullable: false

        field :campaign_id, -> { String }, optional: true, nullable: false

        field :created_at, -> { String }, optional: true, nullable: false

        field :created_by, -> { String }, optional: true, nullable: false

        field :feedback_id, -> { Integer }, optional: true, nullable: false

        field :is_complete, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :message, -> { String }, optional: false, nullable: false

        field :parent_id, -> { Integer }, optional: true, nullable: false

        field :source, -> { Mailchimp::Campaigns::Types::ListFeedbackCampaignsResponseFeedbackItemSource }, optional: true, nullable: false

        field :updated_at, -> { String }, optional: true, nullable: false
      end
    end
  end
end
