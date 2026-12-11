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
    # The contacts that the segment can include, by channel and subscription status. Use this object only in the root
    # group. If you do not include it, the segment can include all contacts on all channels: email, SMS, and WhatsApp.
    # In a request, one entry can select more than one subscription status. For example, `{"sendable": false}` selects
    # all statuses that cannot receive marketing on that channel. In a response, each entry selects exactly one
    # subscription status. If you send a response object in a request, it selects the same contacts.
    class SegmentDefinitionContacts < Internal::Types::Model
      field :email, -> { Mailchimp::Types::SegmentDefinitionContactsEmail }, optional: true, nullable: false

      field :sms, -> { Mailchimp::Types::SegmentDefinitionContactsSms }, optional: true, nullable: false

      field :whatsapp, -> { Mailchimp::Types::SegmentDefinitionContactsWhatsapp }, optional: true, nullable: false
    end
  end
end
