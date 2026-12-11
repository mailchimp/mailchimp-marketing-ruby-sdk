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

describe Mailchimp::Internal::Types::Union do
  class Rectangle < Mailchimp::Internal::Types::Model
    literal :type, "square"

    field :area, Float
  end

  class Circle < Mailchimp::Internal::Types::Model
    literal :type, "circle"

    field :area, Float
  end

  class Pineapple < Mailchimp::Internal::Types::Model
    literal :type, "pineapple"

    field :area, Float
  end

  module Shape
    extend Mailchimp::Internal::Types::Union

    discriminant :type

    member -> { Rectangle }, key: "rect"
    member -> { Circle }, key: "circle"
  end

  module StringOrInteger
    extend Mailchimp::Internal::Types::Union

    member String
    member Integer
  end

  describe "#coerce" do
    it "coerces hashes into member models with discriminated unions" do
      circle = Shape.coerce({ type: "circle", area: 4.0 })

      assert_instance_of Circle, circle
    end
  end

  describe "#type_member?" do
    it "defines Model members" do
      assert Shape.type_member?(Rectangle)
      assert Shape.type_member?(Circle)
      refute Shape.type_member?(Pineapple)
    end

    it "defines other members" do
      assert StringOrInteger.type_member?(String)
      assert StringOrInteger.type_member?(Integer)
      refute StringOrInteger.type_member?(Float)
      refute StringOrInteger.type_member?(Pineapple)
    end
  end
end
