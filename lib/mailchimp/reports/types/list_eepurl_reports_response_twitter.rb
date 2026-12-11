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
      # A summary of Twitter activity for a campaign.
      class ListEepurlReportsResponseTwitter < Internal::Types::Model
        field :first_tweet, -> { String }, optional: true, nullable: false

        field :last_tweet, -> { String }, optional: true, nullable: false

        field :retweets, -> { Integer }, optional: true, nullable: false

        field :statuses, -> { Internal::Types::Array[Mailchimp::Reports::Types::ListEepurlReportsResponseTwitterStatusesItem] }, optional: true, nullable: false

        field :tweets, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
