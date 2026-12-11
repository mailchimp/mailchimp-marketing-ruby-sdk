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
  module Audiences
    module Types
      class GetAudienceContactListRequest < Internal::Types::Model
        field :audience_id, -> { String }, optional: false, nullable: false

        field :fields, -> { String }, optional: true, nullable: false

        field :exclude_fields, -> { String }, optional: true, nullable: false

        field :count, -> { Integer }, optional: true, nullable: false

        field :cursor, -> { String }, optional: true, nullable: false

        field :created_before, -> { String }, optional: true, nullable: false

        field :created_since, -> { String }, optional: true, nullable: false

        field :updated_before, -> { String }, optional: true, nullable: false

        field :updated_since, -> { String }, optional: true, nullable: false

        field :sort_field, -> { Mailchimp::Audiences::Types::GetAudienceContactListRequestSortField }, optional: true, nullable: false

        field :sort_dir, -> { Mailchimp::Audiences::Types::GetAudienceContactListRequestSortDir }, optional: true, nullable: false
      end
    end
  end
end
