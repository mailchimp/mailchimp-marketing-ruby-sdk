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
      # [RSS](https://mailchimp.com/help/share-your-blog-posts-with-mailchimp/) options, specific to an RSS campaign.
      class CreateCampaignsRequestRssOpts < Internal::Types::Model
        field :constrain_rss_img, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :feed_url, -> { String }, optional: false, nullable: false

        field :frequency, -> { Mailchimp::Campaigns::Types::CreateCampaignsRequestRssOptsFrequency }, optional: false, nullable: false

        field :schedule, -> { Mailchimp::Campaigns::Types::CreateCampaignsRequestRssOptsSchedule }, optional: true, nullable: false
      end
    end
  end
end
