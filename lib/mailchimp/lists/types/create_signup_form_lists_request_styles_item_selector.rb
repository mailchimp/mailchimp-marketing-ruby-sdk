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
      module CreateSignupFormListsRequestStylesItemSelector
        extend Mailchimp::Internal::Types::Enum

        PAGE_BACKGROUND = "page_background"
        PAGE_HEADER = "page_header"
        PAGE_OUTER_WRAPPER = "page_outer_wrapper"
        BODY_BACKGROUND = "body_background"
        BODY_LINK_STYLE = "body_link_style"
        FORMS_BUTTONS = "forms_buttons"
        FORMS_BUTTONS_HOVERED = "forms_buttons_hovered"
        FORMS_FIELD_LABEL = "forms_field_label"
        FORMS_FIELD_TEXT = "forms_field_text"
        FORMS_REQUIRED = "forms_required"
        FORMS_REQUIRED_LEGEND = "forms_required_legend"
        FORMS_HELP_TEXT = "forms_help_text"
        FORMS_ERRORS = "forms_errors"
        MONKEY_REWARDS_BADGE = "monkey_rewards_badge"
      end
    end
  end
end
