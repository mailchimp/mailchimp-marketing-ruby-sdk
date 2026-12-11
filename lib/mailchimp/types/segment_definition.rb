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
    # A node in a segment definition. A node is a group or a condition. A group contains the `match` property and
    # combines the nodes in its `conditions` array. A condition contains the `field` property and tests one contact
    # attribute. A node cannot contain both `match` and `field`. The root node of a definition is always a group. In a
    # request, the root group must contain `match` and `conditions`. This schema shows the properties of both node types
    # together. Limits: A definition can contain a maximum of 100 conditions, including the conditions in `filters`. A
    # definition can contain a maximum of 2 levels of groups. The root group is level 1. The Mailchimp segment builder
    # uses the same group limit. If a definition is more than a limit, the API returns a 400 error. In this API version,
    # Mailchimp does not change or remove existing fields, but Mailchimp can add new fields. Make sure that your client
    # ignores fields that it does not know.
    class SegmentDefinition < Internal::Types::Model
      field :conditions, -> { Internal::Types::Array[Internal::Types::Hash[String, Object]] }, optional: false, nullable: false

      field :contacts, -> { Mailchimp::Types::SegmentDefinitionContacts }, optional: true, nullable: false

      field :extra, -> { Object }, optional: true, nullable: false

      field :field, -> { String }, optional: true, nullable: false

      field :filters, -> { Internal::Types::Array[Internal::Types::Hash[String, Object]] }, optional: true, nullable: false

      field :location, -> { Mailchimp::Types::SegmentDefinitionLocation }, optional: true, nullable: false

      field :match, -> { Mailchimp::Types::SegmentDefinitionMatch }, optional: false, nullable: false

      field :op, -> { String }, optional: true, nullable: false

      field :schema_version, -> { Integer }, optional: true, nullable: false

      field :value, -> { Object }, optional: true, nullable: false

      field :value_op, -> { Mailchimp::Types::SegmentDefinitionValueOp }, optional: true, nullable: false
    end
  end
end
