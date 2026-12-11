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
      # Batch update list members.
      class BatchSubscribeOrUnsubscribeListsResponse < Internal::Types::Model
        field :links, -> { Internal::Types::Array[Mailchimp::Lists::Types::BatchSubscribeOrUnsubscribeListsResponseLinksItem] }, optional: true, nullable: false, api_name: "_links"

        field :error_count, -> { Integer }, optional: true, nullable: false

        field :errors, -> { Internal::Types::Array[Mailchimp::Lists::Types::BatchSubscribeOrUnsubscribeListsResponseErrorsItem] }, optional: true, nullable: false

        field :new_members, -> { Internal::Types::Array[Mailchimp::Types::ListsPost] }, optional: true, nullable: false

        field :total_created, -> { Integer }, optional: true, nullable: false

        field :total_updated, -> { Integer }, optional: true, nullable: false

        field :updated_members, -> { Internal::Types::Array[Mailchimp::Types::ListsPost] }, optional: true, nullable: false
      end
    end
  end
end
