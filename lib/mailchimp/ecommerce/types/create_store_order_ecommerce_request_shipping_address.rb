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
  module Ecommerce
    module Types
      # The shipping address for the order.
      class CreateStoreOrderEcommerceRequestShippingAddress < Internal::Types::Model
        field :address1, -> { String }, optional: true, nullable: false

        field :address2, -> { String }, optional: true, nullable: false

        field :city, -> { String }, optional: true, nullable: false

        field :company, -> { String }, optional: true, nullable: false

        field :country, -> { String }, optional: true, nullable: false

        field :country_code, -> { String }, optional: true, nullable: false

        field :latitude, -> { Mailchimp::Ecommerce::Types::CreateStoreOrderEcommerceRequestShippingAddressLatitude }, optional: true, nullable: false

        field :longitude, -> { Mailchimp::Ecommerce::Types::CreateStoreOrderEcommerceRequestShippingAddressLongitude }, optional: true, nullable: false

        field :name, -> { String }, optional: true, nullable: false

        field :phone, -> { String }, optional: true, nullable: false

        field :postal_code, -> { String }, optional: true, nullable: false

        field :province, -> { String }, optional: true, nullable: false

        field :province_code, -> { String }, optional: true, nullable: false
      end
    end
  end
end
