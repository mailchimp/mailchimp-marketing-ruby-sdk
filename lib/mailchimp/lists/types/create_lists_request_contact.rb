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
      # [Contact information displayed in campaign footers](https://mailchimp.com/help/about-campaign-footers/) to
      # comply with international spam laws.
      class CreateListsRequestContact < Internal::Types::Model
        field :address1, -> { String }, optional: false, nullable: false

        field :address2, -> { String }, optional: true, nullable: false

        field :city, -> { String }, optional: false, nullable: false

        field :company, -> { String }, optional: false, nullable: false

        field :country, -> { String }, optional: false, nullable: false

        field :phone, -> { String }, optional: true, nullable: false

        field :state, -> { String }, optional: true, nullable: false

        field :zip, -> { String }, optional: true, nullable: false
      end
    end
  end
end
