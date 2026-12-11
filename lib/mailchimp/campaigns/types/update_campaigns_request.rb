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

module Mailchimp
  module Campaigns
    module Types
      class UpdateCampaignsRequest < Internal::Types::Model
        field :campaign_id, -> { String }, optional: false, nullable: false

        field :recipients, -> { Mailchimp::Campaigns::Types::UpdateCampaignsRequestRecipients }, optional: true, nullable: false

        field :rss_opts, -> { Mailchimp::Campaigns::Types::UpdateCampaignsRequestRssOpts }, optional: true, nullable: false

        field :settings, -> { Mailchimp::Campaigns::Types::UpdateCampaignsRequestSettings }, optional: true, nullable: false

        field :social_card, -> { Mailchimp::Campaigns::Types::UpdateCampaignsRequestSocialCard }, optional: true, nullable: false

        field :tracking, -> { Mailchimp::Types::CampaignTrackingOptions }, optional: true, nullable: false

        field :variate_settings, -> { Mailchimp::Campaigns::Types::UpdateCampaignsRequestVariateSettings }, optional: true, nullable: false
      end
    end
  end
end
