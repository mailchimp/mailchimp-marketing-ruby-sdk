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
    # A survey section. On PATCH, include the section id to update it; omit the section from the sections array to
    # delete it (and any question it contains).
    class SurveySectionRequest < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :type, -> { Mailchimp::Types::SurveySectionRequestType }, optional: false, nullable: false

      field :text, -> { String }, optional: true, nullable: false

      field :options, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false

      field :question, -> { Mailchimp::Types::SurveySectionRequestQuestion }, optional: true, nullable: false
    end
  end
end
