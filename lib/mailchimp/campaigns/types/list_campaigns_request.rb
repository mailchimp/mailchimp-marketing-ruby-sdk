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
      class ListCampaignsRequest < Internal::Types::Model
        field :fields, -> { String }, optional: true, nullable: false

        field :exclude_fields, -> { String }, optional: true, nullable: false

        field :count, -> { Integer }, optional: true, nullable: false

        field :offset, -> { Integer }, optional: true, nullable: false

        field :type, -> { Mailchimp::Campaigns::Types::ListCampaignsRequestType }, optional: true, nullable: false

        field :status, -> { Mailchimp::Campaigns::Types::ListCampaignsRequestStatus }, optional: true, nullable: false

        field :before_send_time, -> { String }, optional: true, nullable: false

        field :since_send_time, -> { String }, optional: true, nullable: false

        field :before_create_time, -> { String }, optional: true, nullable: false

        field :since_create_time, -> { String }, optional: true, nullable: false

        field :list_id, -> { String }, optional: true, nullable: false

        field :folder_id, -> { String }, optional: true, nullable: false

        field :member_id, -> { String }, optional: true, nullable: false

        field :sort_field, -> { Mailchimp::Campaigns::Types::ListCampaignsRequestSortField }, optional: true, nullable: false

        field :sort_dir, -> { Mailchimp::Campaigns::Types::ListCampaignsRequestSortDir }, optional: true, nullable: false

        field :include_resend_shortcut_eligibility, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :include_resend_shortcut_usage, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
