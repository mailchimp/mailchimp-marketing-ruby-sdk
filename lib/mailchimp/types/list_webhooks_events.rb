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
    # The events that can trigger the webhook and whether they are enabled.
    class ListWebhooksEvents < Internal::Types::Model
      field :campaign, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :cleaned, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :profile, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :subscribe, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :unsubscribe, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :upemail, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :sms_subscribe, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :sms_unsubscribe, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :upsms, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :sms_campaign, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
