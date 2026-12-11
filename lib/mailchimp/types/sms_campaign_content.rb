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
    # The content of an SMS campaign.
    class SmsCampaignContent < Internal::Types::Model
      field :message_body, -> { String }, optional: true, nullable: false

      field :estimated_segments, -> { Integer }, optional: true, nullable: false

      field :merge_fields, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :media, -> { Internal::Types::Array[Mailchimp::Types::SmsCampaignContentMediaItem] }, optional: true, nullable: false

      field :source, -> { Mailchimp::Types::SmsCampaignContentSource }, optional: true, nullable: false

      field :properties, -> { Mailchimp::Types::SmsCampaignContentProperties }, optional: true, nullable: false

      field :links, -> { Internal::Types::Array[Mailchimp::Types::SmsCampaignContentLinksItem] }, optional: true, nullable: false, api_name: "_links"
    end
  end
end
