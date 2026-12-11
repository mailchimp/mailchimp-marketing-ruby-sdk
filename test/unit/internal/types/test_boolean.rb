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

describe Mailchimp::Internal::Types::Boolean do
  describe ".coerce" do
    it "coerces true/false" do
      assert Mailchimp::Internal::Types::Boolean.coerce(true)
      refute Mailchimp::Internal::Types::Boolean.coerce(false)
    end

    it "coerces an Integer" do
      assert Mailchimp::Internal::Types::Boolean.coerce(1)
      refute Mailchimp::Internal::Types::Boolean.coerce(0)
    end

    it "coerces a String" do
      assert Mailchimp::Internal::Types::Boolean.coerce("1")
      assert Mailchimp::Internal::Types::Boolean.coerce("true")
      refute Mailchimp::Internal::Types::Boolean.coerce("0")
    end

    it "passes through other values with strictness off" do
      obj = Object.new

      assert_equal obj, Mailchimp::Internal::Types::Boolean.coerce(obj)
    end

    it "raises an error with other values with strictness on" do
      assert_raises Mailchimp::Internal::Errors::TypeError do
        Mailchimp::Internal::Types::Boolean.coerce(Object.new, strict: true)
      end
    end
  end
end
