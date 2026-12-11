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
    # A survey question. On PATCH, include the question id to update it. Omitting question id creates a new question; it
    # does not delete an existing one. To delete a question, omit its section from the sections array.
    class SurveySectionRequestQuestion < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :query, -> { String }, optional: false, nullable: false

      field :type, -> { Mailchimp::Types::SurveySectionRequestQuestionType }, optional: false, nullable: false

      field :is_required, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :has_other, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :other_label, -> { String }, optional: true, nullable: false

      field :range_low_label, -> { String }, optional: true, nullable: false

      field :range_high_label, -> { String }, optional: true, nullable: false

      field :range_low_value, -> { Integer }, optional: true, nullable: false

      field :range_high_value, -> { Integer }, optional: true, nullable: false

      field :range_presentation, -> { String }, optional: true, nullable: false

      field :placeholder_label, -> { String }, optional: true, nullable: false

      field :subscribe_checkbox_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :subscribe_checkbox_label, -> { String }, optional: true, nullable: false

      field :should_auto_tag, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :options, -> { Internal::Types::Array[Mailchimp::Types::SurveySectionRequestQuestionOptionsItem] }, optional: true, nullable: false

      field :merge_field, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false
    end
  end
end
