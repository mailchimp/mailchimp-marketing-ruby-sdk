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
    # A [merge field](https://mailchimp.com/developer/marketing/docs/merge-fields/) for an audience.
    class MergeField < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::MergeFieldLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :default_value, -> { String }, optional: true, nullable: false

      field :display_order, -> { Integer }, optional: true, nullable: false

      field :help_text, -> { String }, optional: true, nullable: false

      field :list_id, -> { String }, optional: true, nullable: false

      field :merge_field_limit, -> { Integer }, optional: true, nullable: false

      field :merge_id, -> { Integer }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :options, -> { Mailchimp::Types::MergeFieldOptions }, optional: true, nullable: false

      field :public, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :required, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :tag, -> { String }, optional: true, nullable: false

      field :total_items, -> { Integer }, optional: true, nullable: false

      field :type, -> { Mailchimp::Types::MergeFieldType }, optional: true, nullable: false
    end
  end
end
