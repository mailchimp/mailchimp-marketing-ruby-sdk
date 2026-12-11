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
      # Batch add/remove List members to/from static segment
      class BatchAddOrRemoveMembersListsResponse < Internal::Types::Model
        field :links, -> { Internal::Types::Array[Mailchimp::Lists::Types::BatchAddOrRemoveMembersListsResponseLinksItem] }, optional: true, nullable: false, api_name: "_links"

        field :error_count, -> { Integer }, optional: true, nullable: false

        field :errors, -> { Internal::Types::Array[Mailchimp::Lists::Types::BatchAddOrRemoveMembersListsResponseErrorsItem] }, optional: true, nullable: false

        field :members_added, -> { Internal::Types::Array[Mailchimp::Types::ListsPost] }, optional: true, nullable: false

        field :members_removed, -> { Internal::Types::Array[Mailchimp::Types::ListsPost] }, optional: true, nullable: false

        field :total_added, -> { Integer }, optional: true, nullable: false

        field :total_removed, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
