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
  module Ecommerce
    module Types
      class CreateStoreEcommerceRequest < Internal::Types::Model
        field :address, -> { Mailchimp::Ecommerce::Types::CreateStoreEcommerceRequestAddress }, optional: true, nullable: false

        field :currency_code, -> { String }, optional: false, nullable: false

        field :domain, -> { String }, optional: true, nullable: false

        field :email_address, -> { String }, optional: true, nullable: false

        field :id, -> { String }, optional: false, nullable: false

        field :is_syncing, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :list_id, -> { String }, optional: false, nullable: false

        field :money_format, -> { String }, optional: true, nullable: false

        field :name, -> { String }, optional: false, nullable: false

        field :phone, -> { String }, optional: true, nullable: false

        field :platform, -> { String }, optional: true, nullable: false

        field :primary_locale, -> { String }, optional: true, nullable: false

        field :timezone, -> { String }, optional: true, nullable: false
      end
    end
  end
end
