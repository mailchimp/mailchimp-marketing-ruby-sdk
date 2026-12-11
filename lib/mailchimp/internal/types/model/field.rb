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
  module Internal
    module Types
      class Model
        # Definition of a field on a model
        class Field
          SENSITIVE_FIELD_NAMES = %i[
            password secret token api_key apikey access_token refresh_token
            client_secret client_id credential bearer authorization
          ].freeze

          attr_reader :name, :type, :optional, :nullable, :api_name, :value, :default

          def initialize(name:, type:, optional: false, nullable: false, api_name: nil, value: nil, default: nil)
            @name = name.to_sym
            @type = type
            @optional = optional
            @nullable = nullable
            @api_name = api_name || name.to_s
            @value = value
            @default = default
          end

          def literal?
            !value.nil?
          end

          def sensitive?
            SENSITIVE_FIELD_NAMES.include?(@name) ||
              SENSITIVE_FIELD_NAMES.any? { |sensitive| @name.to_s.include?(sensitive.to_s) }
          end
        end
      end
    end
  end
end
