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
  module Reports
    module Types
      class ListOpenDetailsReportsRequest < Internal::Types::Model
        field :campaign_id, -> { String }, optional: false, nullable: false

        field :fields, -> { String }, optional: true, nullable: false

        field :exclude_fields, -> { String }, optional: true, nullable: false

        field :count, -> { Integer }, optional: true, nullable: false

        field :offset, -> { Integer }, optional: true, nullable: false

        field :since, -> { String }, optional: true, nullable: false

        field :sort_field, -> { Mailchimp::Reports::Types::ListOpenDetailsReportsRequestSortField }, optional: true, nullable: false

        field :sort_dir, -> { Mailchimp::Reports::Types::ListOpenDetailsReportsRequestSortDir }, optional: true, nullable: false

        field :filter_bots, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
