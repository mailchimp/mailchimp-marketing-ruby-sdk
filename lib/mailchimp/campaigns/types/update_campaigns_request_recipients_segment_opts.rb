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
      # An object representing all segmentation options. This object should contain a `saved_segment_id` to use an
      # existing segment, or you can create a new segment by including both `match` and `conditions` options.
      class UpdateCampaignsRequestRecipientsSegmentOpts < Internal::Types::Model
        field :conditions, -> { Internal::Types::Array[Mailchimp::Types::SegmentTypeItem] }, optional: true, nullable: false

        field :match, -> { Mailchimp::Campaigns::Types::UpdateCampaignsRequestRecipientsSegmentOptsMatch }, optional: true, nullable: false

        field :prebuilt_segment_id, -> { String }, optional: true, nullable: false

        field :saved_segment_id, -> { Mailchimp::Campaigns::Types::UpdateCampaignsRequestRecipientsSegmentOptsSavedSegmentID }, optional: true, nullable: false
      end
    end
  end
end
