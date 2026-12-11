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
require "open3"
require "rbconfig"

describe "SDK version metadata" do
  it "loads the version and HTTP client from only the public entrypoint" do
    program = <<~RUBY
      client = Mailchimp::Internal::Http::RawClient.new(base_url: "https://unused.invalid")
      puts Mailchimp::VERSION
      puts client.instance_variable_get(:@default_headers)[:"X-Fern-SDK-Version"]
    RUBY
    output, error, status = Open3.capture3(
      RbConfig.ruby, "-I", File.expand_path("../../lib", __dir__), "-r", "mailchimp", "-e", program
    )

    assert_predicate status, :success?, error
    assert_equal [Mailchimp::VERSION, Mailchimp::VERSION], output.lines.map(&:strip)
  end
end
