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
    # High level reporting stats for an outreach.
    class FacebookAdReportSummary < Internal::Types::Model
      field :click_rate, -> { Float }, optional: true, nullable: false

      field :clicks, -> { Integer }, optional: true, nullable: false

      field :conversion_rate, -> { Float }, optional: true, nullable: false

      field :ecommerce, -> { Mailchimp::Types::FacebookAdReportSummaryEcommerce }, optional: true, nullable: false

      field :engagements, -> { Integer }, optional: true, nullable: false

      field :impressions, -> { Float }, optional: true, nullable: false

      field :open_rate, -> { Float }, optional: true, nullable: false

      field :opens, -> { Integer }, optional: true, nullable: false

      field :proxy_excluded_open_rate, -> { Float }, optional: true, nullable: false

      field :proxy_excluded_opens, -> { Integer }, optional: true, nullable: false

      field :proxy_excluded_unique_opens, -> { Integer }, optional: true, nullable: false

      field :reach, -> { Integer }, optional: true, nullable: false

      field :subscriber_clicks, -> { Integer }, optional: true, nullable: false

      field :subscribes, -> { Integer }, optional: true, nullable: false

      field :total_sent, -> { Integer }, optional: true, nullable: false

      field :unique_opens, -> { Integer }, optional: true, nullable: false

      field :unique_visits, -> { Integer }, optional: true, nullable: false

      field :visits, -> { Integer }, optional: true, nullable: false
    end
  end
end
