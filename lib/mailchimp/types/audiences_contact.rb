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
    # An instance of a contact.
    class AudiencesContact < Internal::Types::Model
      field :audience_id, -> { String }, optional: true, nullable: false

      field :created_at, -> { String }, optional: true, nullable: false

      field :email_channel, -> { Mailchimp::Types::AudiencesContactEmailChannel }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :language, -> { Mailchimp::Types::AudiencesContactLanguage }, optional: true, nullable: false

      field :last_updated_at, -> { String }, optional: true, nullable: false

      field :merge_fields, -> { Internal::Types::Hash[String, Mailchimp::Types::AudiencesContactMergeFieldsValue] }, optional: true, nullable: false

      field :sms_channel, -> { Mailchimp::Types::AudiencesContactSmsChannel }, optional: true, nullable: false

      field :source, -> { Mailchimp::Types::AudiencesContactSource }, optional: true, nullable: false

      field :status, -> { Mailchimp::Types::AudiencesContactStatus }, optional: true, nullable: false

      field :tags, -> { Internal::Types::Array[String] }, optional: true, nullable: false
    end
  end
end
