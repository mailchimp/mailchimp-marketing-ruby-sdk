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
    # For sent campaigns, a summary of opens, clicks, and e-commerce data.
    class CampaignsReportSummary < Internal::Types::Model
      field :click_rate, -> { Float }, optional: true, nullable: false

      field :clicks, -> { Integer }, optional: true, nullable: false

      field :ecommerce, -> { Mailchimp::Types::CampaignsReportSummaryEcommerce }, optional: true, nullable: false

      field :open_rate, -> { Float }, optional: true, nullable: false

      field :opens, -> { Integer }, optional: true, nullable: false

      field :subscriber_clicks, -> { Integer }, optional: true, nullable: false

      field :unique_opens, -> { Integer }, optional: true, nullable: false
    end
  end
end
