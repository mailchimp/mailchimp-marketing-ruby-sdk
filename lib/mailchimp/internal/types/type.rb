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
      # @abstract
      module Type
        include Mailchimp::Internal::JSON::Serializable

        # Coerces a value to this type
        #
        # @param value [unknown]
        # @option strict [Boolean] If we should strictly coerce this value
        def coerce(value, strict: strict?)
          raise NotImplementedError
        end

        # Returns if strictness is on for this type, defaults to `false`
        #
        # @return [Boolean]
        def strict?
          @strict ||= false
        end

        # Enable strictness by default for this type
        #
        # @return [void]
        def strict!
          @strict = true
          self
        end
      end
    end
  end
end
