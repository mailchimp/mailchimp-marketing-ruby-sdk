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
  module Templates
    module Types
      class ListTemplatesRequest < Internal::Types::Model
        field :fields, -> { String }, optional: true, nullable: false

        field :exclude_fields, -> { String }, optional: true, nullable: false

        field :count, -> { Integer }, optional: true, nullable: false

        field :offset, -> { Integer }, optional: true, nullable: false

        field :created_by, -> { String }, optional: true, nullable: false

        field :since_date_created, -> { String }, optional: true, nullable: false

        field :before_date_created, -> { String }, optional: true, nullable: false

        field :type, -> { String }, optional: true, nullable: false

        field :category, -> { String }, optional: true, nullable: false

        field :folder_id, -> { String }, optional: true, nullable: false

        field :sort_field, -> { Mailchimp::Templates::Types::ListTemplatesRequestSortField }, optional: true, nullable: false

        field :content_type, -> { Mailchimp::Templates::Types::ListTemplatesRequestContentType }, optional: true, nullable: false

        field :sort_dir, -> { Mailchimp::Templates::Types::ListTemplatesRequestSortDir }, optional: true, nullable: false
      end
    end
  end
end
