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
      # Do particular authorization constraints around this collection limit creation of new instances?
      class ListListsResponseConstraints < Internal::Types::Model
        field :current_total_instances, -> { Integer }, optional: true, nullable: false

        field :max_instances, -> { Integer }, optional: false, nullable: false

        field :may_create, -> { Internal::Types::Boolean }, optional: false, nullable: false
      end
    end
  end
end
