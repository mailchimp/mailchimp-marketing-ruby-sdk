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
    # A [merge field](https://mailchimp.com/developer/marketing/docs/merge-fields/) for an audience.
    class SurveyQuestionReportMergeField < Internal::Types::Model
      field :id, -> { Integer }, optional: true, nullable: false

      field :label, -> { String }, optional: true, nullable: false

      field :type, -> { Mailchimp::Types::SurveyQuestionReportMergeFieldType }, optional: true, nullable: false
    end
  end
end
