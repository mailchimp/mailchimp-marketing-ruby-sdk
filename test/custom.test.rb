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

# This is a custom test file, if you wish to add more tests
# to your SDK.
# Be sure to mark this file in `.fernignore`.
#
# If you include example requests/responses in your fern definition,
# you will have tests automatically generated for you.

# This test is run via command line: rake customtest
describe "Custom Test" do
  it "Default" do
    refute false
  end
end
