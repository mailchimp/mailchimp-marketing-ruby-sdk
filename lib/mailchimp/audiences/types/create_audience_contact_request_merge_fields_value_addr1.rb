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
  module Audiences
    module Types
      class CreateAudienceContactRequestMergeFieldsValueAddr1 < Internal::Types::Model
        field :addr1, -> { String }, optional: false, nullable: false

        field :addr2, -> { String }, optional: true, nullable: false

        field :city, -> { String }, optional: false, nullable: false

        field :state, -> { String }, optional: false, nullable: false

        field :zip, -> { String }, optional: false, nullable: false

        field :country, -> { String }, optional: true, nullable: false
      end
    end
  end
end
