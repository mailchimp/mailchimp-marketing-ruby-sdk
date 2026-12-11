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
      class UpdateStoreCartEcommerceRequest < Internal::Types::Model
        field :store_id, -> { String }, optional: false, nullable: false

        field :cart_id, -> { String }, optional: false, nullable: false

        field :campaign_id, -> { String }, optional: true, nullable: false

        field :checkout_url, -> { String }, optional: true, nullable: false

        field :currency_code, -> { String }, optional: true, nullable: false

        field :customer, -> { Mailchimp::Types::EcommerceStoresCartsPatch }, optional: true, nullable: false

        field :id, -> { Mailchimp::Ecommerce::Types::UpdateStoreCartEcommerceRequestID }, optional: true, nullable: false

        field :lines, -> { Internal::Types::Array[Mailchimp::Ecommerce::Types::UpdateStoreCartEcommerceRequestLinesItem] }, optional: true, nullable: false

        field :order_total, -> { Mailchimp::Ecommerce::Types::UpdateStoreCartEcommerceRequestOrderTotal }, optional: true, nullable: false

        field :tax_total, -> { Mailchimp::Ecommerce::Types::UpdateStoreCartEcommerceRequestTaxTotal }, optional: true, nullable: false
      end
    end
  end
end
