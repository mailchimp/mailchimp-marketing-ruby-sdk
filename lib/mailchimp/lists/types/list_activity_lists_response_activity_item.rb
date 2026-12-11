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
  module Lists
    module Types
      # One day's worth of list activity. Doesn't include Automation activity.
      class ListActivityListsResponseActivityItem < Internal::Types::Model
        field :links, -> { Internal::Types::Array[Mailchimp::Lists::Types::ListActivityListsResponseActivityItemLinksItem] }, optional: true, nullable: false, api_name: "_links"

        field :day, -> { String }, optional: true, nullable: false

        field :emails_sent, -> { Integer }, optional: true, nullable: false

        field :hard_bounce, -> { Integer }, optional: true, nullable: false

        field :other_adds, -> { Integer }, optional: true, nullable: false

        field :other_removes, -> { Integer }, optional: true, nullable: false

        field :recipient_clicks, -> { Integer }, optional: true, nullable: false

        field :soft_bounce, -> { Integer }, optional: true, nullable: false

        field :subs, -> { Integer }, optional: true, nullable: false

        field :unique_opens, -> { Integer }, optional: true, nullable: false

        field :unsubs, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
