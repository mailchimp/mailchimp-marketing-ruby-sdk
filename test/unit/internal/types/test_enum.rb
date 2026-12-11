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

describe Mailchimp::Internal::Types::Enum do
  module EnumTest
    module ExampleEnum
      extend Mailchimp::Internal::Types::Enum

      FOO = :foo
      BAR = :bar

      finalize!
    end
  end

  describe "#values" do
    it "defines values" do
      assert_equal %i[foo bar].sort, EnumTest::ExampleEnum.values.sort
    end
  end

  describe "#coerce" do
    it "coerces an existing member" do
      assert_equal :foo, EnumTest::ExampleEnum.coerce(:foo)
    end

    it "coerces a string version of a member" do
      assert_equal :foo, EnumTest::ExampleEnum.coerce("foo")
    end

    it "returns the value if not a member with strictness off" do
      assert_equal 1, EnumTest::ExampleEnum.coerce(1)
    end

    it "raises an error if value is not a member with strictness on" do
      assert_raises Mailchimp::Internal::Errors::TypeError do
        EnumTest::ExampleEnum.coerce(1, strict: true)
      end
    end
  end
end
