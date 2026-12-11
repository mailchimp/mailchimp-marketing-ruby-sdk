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

require "test_helper"

describe Mailchimp::Internal::Types::Array do
  module TestArray
    StringArray = Mailchimp::Internal::Types::Array[String]
  end

  describe "#initialize" do
    it "sets the type" do
      assert_equal String, TestArray::StringArray.type
    end
  end

  describe "#coerce" do
    it "does not perform coercion if not an array" do
      assert_equal 1, TestArray::StringArray.coerce(1)
    end

    it "raises an error if not an array and strictness is on" do
      assert_raises Mailchimp::Internal::Errors::TypeError do
        TestArray::StringArray.coerce(1, strict: true)
      end
    end

    it "coerces the elements" do
      assert_equal %w[foobar 1 true], TestArray::StringArray.coerce(["foobar", 1, true])
    end

    it "raises an error if element of array is not coercable and strictness is on" do
      assert_raises Mailchimp::Internal::Errors::TypeError do
        TestArray::StringArray.coerce([Object.new], strict: true)
      end
    end
  end
end
