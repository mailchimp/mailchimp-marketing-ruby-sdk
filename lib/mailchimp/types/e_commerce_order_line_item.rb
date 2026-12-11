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
    # Information about a specific order line.
    class ECommerceOrderLineItem < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::ECommerceOrderLineItemLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :discount, -> { Float }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :image_url, -> { String }, optional: true, nullable: false

      field :price, -> { Mailchimp::Types::ECommerceOrderLineItemPrice }, optional: true, nullable: false

      field :product_id, -> { String }, optional: true, nullable: false

      field :product_title, -> { String }, optional: true, nullable: false

      field :product_variant_id, -> { String }, optional: true, nullable: false

      field :product_variant_title, -> { String }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false
    end
  end
end
