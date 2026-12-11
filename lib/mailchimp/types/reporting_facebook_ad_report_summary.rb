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
    # Report summary of facebook ad
    class ReportingFacebookAdReportSummary < Internal::Types::Model
      field :average_daily_budget, -> { Mailchimp::Types::ReportingFacebookAdReportSummaryAverageDailyBudget }, optional: true, nullable: false

      field :average_order_amount, -> { Mailchimp::Types::ReportingFacebookAdReportSummaryAverageOrderAmount }, optional: true, nullable: false

      field :click_rate, -> { Float }, optional: true, nullable: false

      field :clicks, -> { Integer }, optional: true, nullable: false

      field :comments, -> { Integer }, optional: true, nullable: false

      field :cost_per_click, -> { Mailchimp::Types::ReportingFacebookAdReportSummaryCostPerClick }, optional: true, nullable: false

      field :ecommerce, -> { Mailchimp::Types::ReportingFacebookAdReportSummaryEcommerce }, optional: true, nullable: false

      field :extended_at, -> { Mailchimp::Types::ReportingFacebookAdReportSummaryExtendedAt }, optional: true, nullable: false

      field :first_time_buyers, -> { Integer }, optional: true, nullable: false

      field :has_extended_ad_duration, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :impressions, -> { Integer }, optional: true, nullable: false

      field :likes, -> { Integer }, optional: true, nullable: false

      field :reach, -> { Integer }, optional: true, nullable: false

      field :return_on_investment, -> { Float }, optional: true, nullable: false

      field :shares, -> { Integer }, optional: true, nullable: false

      field :total_orders, -> { Integer }, optional: true, nullable: false

      field :total_products_sold, -> { Integer }, optional: true, nullable: false

      field :unique_clicks, -> { Integer }, optional: true, nullable: false
    end
  end
end
