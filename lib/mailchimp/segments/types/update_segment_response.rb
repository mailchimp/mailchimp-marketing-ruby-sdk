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
  module Segments
    module Types
      # A segment. It is an advanced segment, or a read-only segment that a different Mailchimp tool made. In this API
      # version, Mailchimp does not change or remove existing fields, but Mailchimp can add new fields. Make sure that
      # your client ignores fields that it does not know.
      class UpdateSegmentResponse < Internal::Types::Model
        field :created_at, -> { String }, optional: true, nullable: false

        field :definition, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

        field :id, -> { String }, optional: true, nullable: false

        field :list_id, -> { String }, optional: true, nullable: false

        field :read_only, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :name, -> { String }, optional: true, nullable: false
      end
    end
  end
end
