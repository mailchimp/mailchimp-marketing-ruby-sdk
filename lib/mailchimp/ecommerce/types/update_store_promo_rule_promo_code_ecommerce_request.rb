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
      class UpdateStorePromoRulePromoCodeEcommerceRequest < Internal::Types::Model
        field :store_id, -> { String }, optional: false, nullable: false

        field :promo_rule_id, -> { String }, optional: false, nullable: false

        field :promo_code_id, -> { String }, optional: false, nullable: false

        field :code, -> { String }, optional: true, nullable: false

        field :created_at_foreign, -> { String }, optional: true, nullable: false

        field :enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :id, -> { String }, optional: true, nullable: false

        field :redemption_url, -> { String }, optional: true, nullable: false

        field :updated_at_foreign, -> { String }, optional: true, nullable: false

        field :usage_count, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
