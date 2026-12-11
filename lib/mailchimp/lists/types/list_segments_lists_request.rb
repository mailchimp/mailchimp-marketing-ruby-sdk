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
      class ListSegmentsListsRequest < Internal::Types::Model
        field :list_id, -> { String }, optional: false, nullable: false

        field :fields, -> { String }, optional: true, nullable: false

        field :exclude_fields, -> { String }, optional: true, nullable: false

        field :count, -> { Integer }, optional: true, nullable: false

        field :offset, -> { Integer }, optional: true, nullable: false

        field :type, -> { String }, optional: true, nullable: false

        field :since_created_at, -> { String }, optional: true, nullable: false

        field :before_created_at, -> { String }, optional: true, nullable: false

        field :include_cleaned, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :include_transactional, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :include_unsubscribed, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :since_updated_at, -> { String }, optional: true, nullable: false

        field :before_updated_at, -> { String }, optional: true, nullable: false

        field :exclude_type, -> { Mailchimp::Lists::Types::ListSegmentsListsRequestExcludeType }, optional: true, nullable: false
      end
    end
  end
end
