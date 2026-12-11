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
    # Information about a specific template.
    class TemplateInstance < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::TemplateInstanceLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :active, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :category, -> { String }, optional: true, nullable: false

      field :content_type, -> { Mailchimp::Types::TemplateInstanceContentType }, optional: true, nullable: false

      field :created_by, -> { String }, optional: true, nullable: false

      field :date_created, -> { String }, optional: true, nullable: false

      field :date_edited, -> { String }, optional: true, nullable: false

      field :drag_and_drop, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :edited_by, -> { String }, optional: true, nullable: false

      field :folder_id, -> { String }, optional: true, nullable: false

      field :id, -> { Integer }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :responsive, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :share_url, -> { String }, optional: true, nullable: false

      field :thumbnail, -> { String }, optional: true, nullable: false

      field :type, -> { String }, optional: true, nullable: false
    end
  end
end
