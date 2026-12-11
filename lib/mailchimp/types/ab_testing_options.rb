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
    # [A/B Testing](https://mailchimp.com/help/about-ab-tests/) options for a campaign.
    class AbTestingOptions < Internal::Types::Model
      field :from_name_a, -> { String }, optional: true, nullable: false

      field :from_name_b, -> { String }, optional: true, nullable: false

      field :pick_winner, -> { Mailchimp::Types::AbTestingOptionsPickWinner }, optional: true, nullable: false

      field :reply_email_a, -> { String }, optional: true, nullable: false

      field :reply_email_b, -> { String }, optional: true, nullable: false

      field :send_time_a, -> { String }, optional: true, nullable: false

      field :send_time_b, -> { String }, optional: true, nullable: false

      field :send_time_winner, -> { String }, optional: true, nullable: false

      field :split_size, -> { Integer }, optional: true, nullable: false

      field :split_test, -> { Mailchimp::Types::AbTestingOptionsSplitTest }, optional: true, nullable: false

      field :subject_a, -> { String }, optional: true, nullable: false

      field :subject_b, -> { String }, optional: true, nullable: false

      field :wait_time, -> { Integer }, optional: true, nullable: false

      field :wait_units, -> { Mailchimp::Types::AbTestingOptionsWaitUnits }, optional: true, nullable: false
    end
  end
end
