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
    # Details about an individual conversation. Conversation tracking is a feature available to paid accounts that lets
    # you view replies to your campaigns in your Mailchimp account.
    class Conversation < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::ConversationLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :campaign_id, -> { String }, optional: true, nullable: false

      field :from_email, -> { String }, optional: true, nullable: false

      field :from_label, -> { String }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :last_message, -> { Mailchimp::Types::ConversationLastMessage }, optional: true, nullable: false

      field :list_id, -> { String }, optional: true, nullable: false

      field :message_count, -> { Integer }, optional: true, nullable: false

      field :subject, -> { String }, optional: true, nullable: false

      field :unread_messages, -> { Integer }, optional: true, nullable: false
    end
  end
end
