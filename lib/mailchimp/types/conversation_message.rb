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
    # An individual message in a conversation. Conversation tracking is a feature available to paid accounts that lets
    # you view replies to your campaigns in your Mailchimp account.
    class ConversationMessage < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::ConversationMessageLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :conversation_id, -> { String }, optional: true, nullable: false

      field :from_email, -> { String }, optional: true, nullable: false

      field :from_label, -> { String }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :list_id, -> { Integer }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: false

      field :read, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :subject, -> { String }, optional: true, nullable: false

      field :timestamp, -> { String }, optional: true, nullable: false
    end
  end
end
