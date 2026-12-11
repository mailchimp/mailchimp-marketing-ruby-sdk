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
  module Reporting
    module Types
      # Information about the contact.
      class ListSurveyQuestionAnswersReportingResponseAnswersItemContact < Internal::Types::Model
        field :avatar_url, -> { String }, optional: true, nullable: false

        field :consents_to_one_to_one_messaging, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :contact_id, -> { String }, optional: true, nullable: false

        field :email, -> { String }, optional: true, nullable: false

        field :email_id, -> { String }, optional: true, nullable: false

        field :full_name, -> { String }, optional: true, nullable: false

        field :phone, -> { String }, optional: true, nullable: false

        field :status, -> { Mailchimp::Reporting::Types::ListSurveyQuestionAnswersReportingResponseAnswersItemContactStatus }, optional: true, nullable: false
      end
    end
  end
end
