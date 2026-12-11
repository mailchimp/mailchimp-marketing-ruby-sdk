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
      # An array of a specific type
      class Array
        include Mailchimp::Internal::Types::Type

        attr_reader :type

        class << self
          # Instantiates a new `Array` of a given type
          #
          # @param type [Object] The member type of this array
          #
          # @return [Mailchimp::Internal::Types::Array]
          def [](type)
            new(type)
          end
        end

        # @api private
        def initialize(type)
          @type = type
        end

        # Coerces a value into this array
        #
        # @param value [Object]
        # @option strict [Boolean]
        # @return [::Array]
        def coerce(value, strict: strict?)
          unless value.is_a?(::Array)
            raise Errors::TypeError, "cannot coerce `#{value.class}` to Array<#{type}>" if strict

            return value
          end

          value.map do |element|
            Utils.coerce(type, element, strict: strict)
          end
        end
      end
    end
  end
end
