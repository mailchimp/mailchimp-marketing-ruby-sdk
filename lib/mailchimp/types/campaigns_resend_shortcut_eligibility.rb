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
    # Determines if the campaign qualifies for the Campaign Resend Shortcuts. Only included when query parameter
    # `include_resend_shortcuts` is `true`.
    class CampaignsResendShortcutEligibility < Internal::Types::Model
      field :to_new_subscribers, -> { Mailchimp::Types::CampaignsResendShortcutEligibilityToNewSubscribers }, optional: true, nullable: false

      field :to_non_clickers, -> { Mailchimp::Types::CampaignsResendShortcutEligibilityToNonClickers }, optional: true, nullable: false

      field :to_non_openers, -> { Mailchimp::Types::CampaignsResendShortcutEligibilityToNonOpeners }, optional: true, nullable: false

      field :to_non_purchasers, -> { Mailchimp::Types::CampaignsResendShortcutEligibilityToNonPurchasers }, optional: true, nullable: false
    end
  end
end
