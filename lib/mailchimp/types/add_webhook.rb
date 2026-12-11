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
    # Configure a webhook for the given list.
    class AddWebhook < Internal::Types::Model
      field :events, -> { Mailchimp::Types::AddWebhookEvents }, optional: true, nullable: false

      field :sources, -> { Mailchimp::Types::AddWebhookSources }, optional: true, nullable: false

      field :url, -> { String }, optional: true, nullable: false
    end
  end
end
