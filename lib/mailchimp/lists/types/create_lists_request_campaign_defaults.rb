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

require_relative "../../../mailchimp"

module Mailchimp
  module Lists
    module Types
      # [Default values for
      # campaigns](https://mailchimp.com/help/edit-your-emails-subject-preview-text-from-name-or-from-email-address/)
      # created for this list.
      class CreateListsRequestCampaignDefaults < Internal::Types::Model
        field :from_email, -> { String }, optional: false, nullable: false

        field :from_name, -> { String }, optional: false, nullable: false

        field :language, -> { String }, optional: false, nullable: false

        field :subject, -> { String }, optional: false, nullable: false
      end
    end
  end
end
