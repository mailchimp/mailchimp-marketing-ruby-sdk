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
    # The average campaign statistics for your industry.
    class CampaignReportIndustryStats < Internal::Types::Model
      field :abuse_rate, -> { Float }, optional: true, nullable: false

      field :bounce_rate, -> { Float }, optional: true, nullable: false

      field :click_rate, -> { Float }, optional: true, nullable: false

      field :open_rate, -> { Float }, optional: true, nullable: false

      field :type, -> { String }, optional: true, nullable: false

      field :unopen_rate, -> { Float }, optional: true, nullable: false

      field :unsub_rate, -> { Float }, optional: true, nullable: false
    end
  end
end
