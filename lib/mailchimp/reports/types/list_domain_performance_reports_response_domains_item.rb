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
  module Reports
    module Types
      # A single email domain's performance
      class ListDomainPerformanceReportsResponseDomainsItem < Internal::Types::Model
        field :bounces, -> { Integer }, optional: true, nullable: false

        field :bounces_pct, -> { Float }, optional: true, nullable: false

        field :clicks, -> { Integer }, optional: true, nullable: false

        field :clicks_pct, -> { Float }, optional: true, nullable: false

        field :delivered, -> { Integer }, optional: true, nullable: false

        field :domain, -> { String }, optional: true, nullable: false

        field :emails_pct, -> { Float }, optional: true, nullable: false

        field :emails_sent, -> { Integer }, optional: true, nullable: false

        field :opens, -> { Integer }, optional: true, nullable: false

        field :opens_pct, -> { Float }, optional: true, nullable: false

        field :unsubs, -> { Integer }, optional: true, nullable: false

        field :unsubs_pct, -> { Float }, optional: true, nullable: false
      end
    end
  end
end
