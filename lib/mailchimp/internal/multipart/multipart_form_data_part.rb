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

require "securerandom"

module Mailchimp
  module Internal
    module Multipart
      # @api private
      class FormDataPart
        attr_reader :name, :contents, :filename, :headers

        # @param name [String] The name of the form field
        # @param value [String, Integer, Float, Boolean, File, #read] The value of the field
        # @param filename [String, nil] Optional filename for file uploads
        # @param headers [Hash<String, String>, nil] Optional additional headers
        def initialize(name:, value:, filename: nil, headers: nil)
          @name = name
          @contents = convert_to_content(value)
          @filename = filename
          @headers = headers
        end

        # Converts the part to a hash suitable for serialization.
        #
        # @return [Hash] A hash representation of the part
        def to_hash
          result = {
            name: @name,
            contents: @contents
          }
          result[:filename] = @filename if @filename
          result[:headers] = @headers if @headers
          result
        end

        private

        # Converts various types of values to a content representation
        # @param value [String, Integer, Float, Boolean, #read] The value to convert
        # @return [String] The string representation of the value
        def convert_to_content(value)
          if value.respond_to?(:read)
            value.read
          else
            Internal::Types::Utils.serialize_times(value).to_s
          end
        end
      end
    end
  end
end
