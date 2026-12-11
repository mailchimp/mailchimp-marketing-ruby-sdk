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
    class FacebookAds < Internal::Types::Model
      field :canceled_at, -> { String }, optional: true, nullable: false

      field :create_time, -> { String }, optional: true, nullable: false

      field :has_segment, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :published_time, -> { String }, optional: true, nullable: false

      field :recipients, -> { Mailchimp::Types::FacebookAdRecipients }, optional: true, nullable: false

      field :report_summary, -> { Mailchimp::Types::FacebookAdReportSummary }, optional: true, nullable: false

      field :show_report, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :start_time, -> { String }, optional: true, nullable: false

      field :status, -> { Mailchimp::Types::FacebookAdStatus }, optional: true, nullable: false

      field :type, -> { Mailchimp::Types::FacebookAdType }, optional: true, nullable: false

      field :updated_at, -> { String }, optional: true, nullable: false

      field :web_id, -> { Integer }, optional: true, nullable: false

      field :email_source_name, -> { String }, optional: true, nullable: false

      field :end_time, -> { String }, optional: true, nullable: false

      field :needs_attention, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :paused_at, -> { String }, optional: true, nullable: false

      field :thumbnail, -> { String }, optional: true, nullable: false

      field :was_canceled_by_facebook, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :audience, -> { Mailchimp::Types::FacebookAdsAudience }, optional: true, nullable: false

      field :budget, -> { Mailchimp::Types::FacebookAdsBudget }, optional: true, nullable: false

      field :channel, -> { Mailchimp::Types::FacebookAdsChannel }, optional: true, nullable: false

      field :content, -> { Mailchimp::Types::FacebookAdsContent }, optional: true, nullable: false

      field :feedback, -> { Mailchimp::Types::FacebookAdsFeedback }, optional: true, nullable: false

      field :has_audience, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :has_content, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :is_connected, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :site, -> { Mailchimp::Types::FacebookAdsSite }, optional: true, nullable: false

      field :links, -> { Internal::Types::Array[Mailchimp::Types::FacebookAdsLinksItem] }, optional: true, nullable: false, api_name: "_links"
    end
  end
end
