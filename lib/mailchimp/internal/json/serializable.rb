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
    module JSON
      module Serializable
        # Loads data from JSON into its deserialized form
        #
        # @param str [String] Raw JSON to load into an object
        # @return [Object]
        def load(str)
          raise NotImplementedError
        end

        # Dumps data from its deserialized form into JSON
        #
        # @param value [Object] The deserialized value
        # @return [String]
        def dump(value)
          raise NotImplementedError
        end
      end
    end
  end
end
