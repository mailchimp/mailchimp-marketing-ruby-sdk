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
    # Stats for the list. Many of these are cached for at least five minutes.
    class SubscriberListStats < Internal::Types::Model
      field :avg_sub_rate, -> { Float }, optional: true, nullable: false

      field :avg_unsub_rate, -> { Float }, optional: true, nullable: false

      field :campaign_count, -> { Integer }, optional: true, nullable: false

      field :campaign_last_sent, -> { String }, optional: true, nullable: false

      field :cleaned_count, -> { Integer }, optional: true, nullable: false

      field :cleaned_count_since_send, -> { Integer }, optional: true, nullable: false

      field :click_rate, -> { Float }, optional: true, nullable: false

      field :last_sub_date, -> { String }, optional: true, nullable: false

      field :last_unsub_date, -> { String }, optional: true, nullable: false

      field :member_count, -> { Integer }, optional: true, nullable: false

      field :member_count_since_send, -> { Integer }, optional: true, nullable: false

      field :merge_field_count, -> { Integer }, optional: true, nullable: false

      field :open_rate, -> { Float }, optional: true, nullable: false

      field :target_sub_rate, -> { Float }, optional: true, nullable: false

      field :total_contacts, -> { Integer }, optional: true, nullable: false

      field :unsubscribe_count, -> { Integer }, optional: true, nullable: false

      field :unsubscribe_count_since_send, -> { Integer }, optional: true, nullable: false
    end
  end
end
