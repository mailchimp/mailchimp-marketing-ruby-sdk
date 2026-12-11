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
  module Root
    module Types
      # The [average campaign
      # statistics](https://mailchimp.com/resources/research/email-marketing-benchmarks/?utm_source=mc-api&utm_medium=docs&utm_campaign=apidocs)
      # for all campaigns in the account's specified industry.
      class ListRootResponseIndustryStats < Internal::Types::Model
        field :bounce_rate, -> { Float }, optional: true, nullable: false

        field :click_rate, -> { Float }, optional: true, nullable: false

        field :open_rate, -> { Float }, optional: true, nullable: false
      end
    end
  end
end
