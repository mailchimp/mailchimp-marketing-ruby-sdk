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
    # A summary of an individual landing page's settings and content.
    class LandingPageReport < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::LandingPageReportLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :clicks, -> { Integer }, optional: true, nullable: false

      field :conversion_rate, -> { Float }, optional: true, nullable: false

      field :ecommerce, -> { Mailchimp::Types::LandingPageReportEcommerce }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :list_id, -> { String }, optional: true, nullable: false

      field :list_name, -> { String }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :published_at, -> { String }, optional: true, nullable: false

      field :signup_tags, -> { Internal::Types::Array[Mailchimp::Types::LandingPageReportSignupTagsItem] }, optional: true, nullable: false

      field :status, -> { String }, optional: true, nullable: false

      field :subscribes, -> { Integer }, optional: true, nullable: false

      field :timeseries, -> { Mailchimp::Types::LandingPageReportTimeseries }, optional: true, nullable: false

      field :title, -> { String }, optional: true, nullable: false

      field :unique_visits, -> { Integer }, optional: true, nullable: false

      field :unpublished_at, -> { String }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false

      field :visits, -> { Integer }, optional: true, nullable: false

      field :web_id, -> { Integer }, optional: true, nullable: false
    end
  end
end
