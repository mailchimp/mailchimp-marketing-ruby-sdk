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

module Mailchimp
  module Audiences
    module Types
      class PatchAudienceContactRequest < Internal::Types::Model
        field :audience_id, -> { String }, optional: false, nullable: false

        field :contact_id, -> { String }, optional: false, nullable: false

        field :merge_field_validation_mode, -> { Mailchimp::Audiences::Types::PatchAudienceContactRequestMergeFieldValidationMode }, optional: true, nullable: false

        field :data_mode, -> { Mailchimp::Audiences::Types::PatchAudienceContactRequestDataMode }, optional: true, nullable: false

        field :email_channel, -> { Mailchimp::Audiences::Types::PatchAudienceContactRequestEmailChannel }, optional: true, nullable: false

        field :language, -> { String }, optional: true, nullable: false

        field :merge_fields, -> { Internal::Types::Hash[String, Mailchimp::Audiences::Types::PatchAudienceContactRequestMergeFieldsValue] }, optional: true, nullable: false

        field :sms_channel, -> { Mailchimp::Audiences::Types::PatchAudienceContactRequestSmsChannel }, optional: true, nullable: false

        field :tags, -> { Internal::Types::Array[Mailchimp::Audiences::Types::PatchAudienceContactRequestTagsItem] }, optional: true, nullable: false
      end
    end
  end
end
