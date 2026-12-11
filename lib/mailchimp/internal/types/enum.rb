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
      # Module for defining enums
      module Enum
        include Type

        # @api private
        #
        # @return [Array<Object>]
        def values
          @values ||= constants.map { |c| const_get(c) }
        end

        # @api private
        def finalize!
          values
        end

        # @api private
        def strict?
          @strict ||= false
        end

        # @api private
        def strict!
          @strict = true
        end

        def coerce(value, strict: strict?)
          coerced_value = Utils.coerce(Symbol, value)

          return coerced_value if values.include?(coerced_value)

          raise Errors::TypeError, "`#{value}` not in enum #{self}" if strict

          value
        end

        # Parse JSON string and coerce to the enum value
        #
        # @param str [String] JSON string to parse
        # @return [String] The enum value
        def load(str)
          coerce(::JSON.parse(str))
        end

        def inspect
          "#{name}[#{values.join(", ")}]"
        end
      end
    end
  end
end
