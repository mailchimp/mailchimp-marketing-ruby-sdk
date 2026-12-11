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
    # The details of a survey question's report.
    class SurveyQuestionReport < Internal::Types::Model
      field :average_rating, -> { Float }, optional: true, nullable: false

      field :contact_counts, -> { Mailchimp::Types::SurveyQuestionReportContactCounts }, optional: true, nullable: false

      field :has_other, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :is_required, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :merge_field, -> { Mailchimp::Types::SurveyQuestionReportMergeField }, optional: true, nullable: false

      field :options, -> { Internal::Types::Array[Mailchimp::Types::SurveyQuestionReportOptionsItem] }, optional: true, nullable: false

      field :other_label, -> { String }, optional: true, nullable: false

      field :placeholder_label, -> { String }, optional: true, nullable: false

      field :query, -> { String }, optional: true, nullable: false

      field :range_high_label, -> { String }, optional: true, nullable: false

      field :range_low_label, -> { String }, optional: true, nullable: false

      field :subscribe_checkbox_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :subscribe_checkbox_label, -> { String }, optional: true, nullable: false

      field :survey_id, -> { String }, optional: true, nullable: false

      field :total_responses, -> { Integer }, optional: true, nullable: false

      field :type, -> { Mailchimp::Types::SurveyQuestionReportType }, optional: true, nullable: false
    end
  end
end
