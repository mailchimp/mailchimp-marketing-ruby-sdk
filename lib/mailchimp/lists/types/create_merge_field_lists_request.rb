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
      class CreateMergeFieldListsRequest < Internal::Types::Model
        field :list_id, -> { String }, optional: false, nullable: false

        field :default_value, -> { String }, optional: true, nullable: false

        field :display_order, -> { Integer }, optional: true, nullable: false

        field :help_text, -> { String }, optional: true, nullable: false

        field :name, -> { String }, optional: false, nullable: false

        field :options, -> { Mailchimp::Lists::Types::CreateMergeFieldListsRequestOptions }, optional: true, nullable: false

        field :public, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :required, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :tag, -> { String }, optional: true, nullable: false

        field :type, -> { Mailchimp::Lists::Types::CreateMergeFieldListsRequestType }, optional: false, nullable: false
      end
    end
  end
end
