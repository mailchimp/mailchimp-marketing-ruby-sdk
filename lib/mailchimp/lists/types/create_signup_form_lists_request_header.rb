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
      # Options for customizing your signup form header.
      class CreateSignupFormListsRequestHeader < Internal::Types::Model
        field :image_align, -> { Mailchimp::Lists::Types::CreateSignupFormListsRequestHeaderImageAlign }, optional: true, nullable: false

        field :image_alt, -> { String }, optional: true, nullable: false

        field :image_border_color, -> { String }, optional: true, nullable: false

        field :image_border_style, -> { Mailchimp::Lists::Types::CreateSignupFormListsRequestHeaderImageBorderStyle }, optional: true, nullable: false

        field :image_border_width, -> { String }, optional: true, nullable: false

        field :image_height, -> { String }, optional: true, nullable: false

        field :image_link, -> { String }, optional: true, nullable: false

        field :image_target, -> { Mailchimp::Lists::Types::CreateSignupFormListsRequestHeaderImageTarget }, optional: true, nullable: false

        field :image_url, -> { String }, optional: true, nullable: false

        field :image_width, -> { String }, optional: true, nullable: false

        field :text, -> { String }, optional: true, nullable: false
      end
    end
  end
end
