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
    # Individuals who are currently or have been previously subscribed to this list, including members who have bounced
    # or unsubscribed.
    class ListsPost < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::ListsPostLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :contact_id, -> { String }, optional: true, nullable: false

      field :date_added, -> { String }, optional: true, nullable: false

      field :email_address, -> { String }, optional: true, nullable: false

      field :email_client, -> { String }, optional: true, nullable: false

      field :email_type, -> { String }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :interests, -> { Internal::Types::Hash[String, Internal::Types::Boolean] }, optional: true, nullable: false

      field :ip_opt, -> { String }, optional: true, nullable: false

      field :ip_signup, -> { String }, optional: true, nullable: false

      field :language, -> { String }, optional: true, nullable: false

      field :last_changed, -> { String }, optional: true, nullable: false

      field :last_note, -> { Mailchimp::Types::ListsPostLastNote }, optional: true, nullable: false

      field :list_id, -> { String }, optional: true, nullable: false

      field :location, -> { Mailchimp::Types::ListsPostLocation }, optional: true, nullable: false

      field :member_rating, -> { Integer }, optional: true, nullable: false

      field :merge_fields, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :stats, -> { Mailchimp::Types::ListsPostStats }, optional: true, nullable: false

      field :status, -> { Mailchimp::Types::ListsPostStatus }, optional: true, nullable: false

      field :tags, -> { Internal::Types::Array[Mailchimp::Types::ListsPostTagsItem] }, optional: true, nullable: false

      field :tags_count, -> { Integer }, optional: true, nullable: false

      field :timestamp_opt, -> { String }, optional: true, nullable: false

      field :timestamp_signup, -> { String }, optional: true, nullable: false

      field :unique_email_id, -> { String }, optional: true, nullable: false

      field :vip, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
