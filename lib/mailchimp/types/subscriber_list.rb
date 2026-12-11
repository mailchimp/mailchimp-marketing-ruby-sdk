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
    # Information about a specific list.
    class SubscriberList < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::SubscriberListLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :beamer_address, -> { String }, optional: true, nullable: false

      field :campaign_defaults, -> { Mailchimp::Types::SubscriberListCampaignDefaults }, optional: true, nullable: false

      field :contact, -> { Mailchimp::Types::SubscriberListContact }, optional: true, nullable: false

      field :date_created, -> { String }, optional: true, nullable: false

      field :double_optin, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :email_type_option, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :has_welcome, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :list_rating, -> { Integer }, optional: true, nullable: false

      field :marketing_permissions, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :modules, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :notify_on_subscribe, -> { String }, optional: true, nullable: false

      field :notify_on_unsubscribe, -> { String }, optional: true, nullable: false

      field :permission_reminder, -> { String }, optional: true, nullable: false

      field :stats, -> { Mailchimp::Types::SubscriberListStats }, optional: true, nullable: false

      field :subscribe_url_long, -> { String }, optional: true, nullable: false

      field :subscribe_url_short, -> { String }, optional: true, nullable: false

      field :use_archive_bar, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :visibility, -> { Mailchimp::Types::SubscriberListVisibility }, optional: true, nullable: false

      field :web_id, -> { Integer }, optional: true, nullable: false
    end
  end
end
