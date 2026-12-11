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
  module Lists
    module Types
      class UpdateListsRequest < Internal::Types::Model
        field :list_id, -> { String }, optional: false, nullable: false

        field :campaign_defaults, -> { Mailchimp::Lists::Types::UpdateListsRequestCampaignDefaults }, optional: true, nullable: false

        field :contact, -> { Mailchimp::Lists::Types::UpdateListsRequestContact }, optional: true, nullable: false

        field :double_optin, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :email_type_option, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :marketing_permissions, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :name, -> { String }, optional: true, nullable: false

        field :notify_on_subscribe, -> { String }, optional: true, nullable: false

        field :notify_on_unsubscribe, -> { String }, optional: true, nullable: false

        field :permission_reminder, -> { String }, optional: true, nullable: false

        field :use_archive_bar, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
