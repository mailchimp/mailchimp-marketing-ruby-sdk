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
    # An individual store in an account.
    class ECommerceStore < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::ECommerceStoreLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :address, -> { Mailchimp::Types::ECommerceStoreAddress }, optional: true, nullable: false

      field :automations, -> { Mailchimp::Types::ECommerceStoreAutomations }, optional: true, nullable: false

      field :connected_site, -> { Mailchimp::Types::ECommerceStoreConnectedSite }, optional: true, nullable: false

      field :created_at, -> { String }, optional: true, nullable: false

      field :currency_code, -> { String }, optional: true, nullable: false

      field :domain, -> { String }, optional: true, nullable: false

      field :email_address, -> { String }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :is_syncing, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :list_id, -> { String }, optional: true, nullable: false

      field :list_is_active, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :money_format, -> { String }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :phone, -> { String }, optional: true, nullable: false

      field :platform, -> { String }, optional: true, nullable: false

      field :primary_locale, -> { String }, optional: true, nullable: false

      field :timezone, -> { String }, optional: true, nullable: false

      field :updated_at, -> { String }, optional: true, nullable: false
    end
  end
end
