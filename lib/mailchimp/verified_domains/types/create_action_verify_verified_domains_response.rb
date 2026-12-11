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
  module VerifiedDomains
    module Types
      # The verified domains currently on the account.
      class CreateActionVerifyVerifiedDomainsResponse < Internal::Types::Model
        field :authenticated, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :domain, -> { String }, optional: true, nullable: false

        field :is_free_email_provider, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :status, -> { Mailchimp::VerifiedDomains::Types::CreateActionVerifyVerifiedDomainsResponseStatus }, optional: true, nullable: false

        field :verification_email, -> { String }, optional: true, nullable: false

        field :verification_sent, -> { String }, optional: true, nullable: false

        field :verified, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
