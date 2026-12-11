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
      class ListListsRequest < Internal::Types::Model
        field :fields, -> { String }, optional: true, nullable: false

        field :exclude_fields, -> { String }, optional: true, nullable: false

        field :count, -> { Integer }, optional: true, nullable: false

        field :offset, -> { Integer }, optional: true, nullable: false

        field :before_date_created, -> { String }, optional: true, nullable: false

        field :since_date_created, -> { String }, optional: true, nullable: false

        field :before_campaign_last_sent, -> { String }, optional: true, nullable: false

        field :since_campaign_last_sent, -> { String }, optional: true, nullable: false

        field :email, -> { String }, optional: true, nullable: false

        field :sort_field, -> { Mailchimp::Lists::Types::ListListsRequestSortField }, optional: true, nullable: false

        field :sort_dir, -> { Mailchimp::Lists::Types::ListListsRequestSortDir }, optional: true, nullable: false

        field :has_ecommerce_store, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :include_total_contacts, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
