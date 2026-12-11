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

require_relative "../../mailchimp"

module Mailchimp
  module Types
    # The status of a batch request
    class Batch < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::BatchLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :completed_at, -> { Mailchimp::Types::BatchCompletedAt }, optional: true, nullable: false

      field :errored_operations, -> { Integer }, optional: true, nullable: false

      field :finished_operations, -> { Integer }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :response_body_url, -> { String }, optional: true, nullable: false

      field :status, -> { Mailchimp::Types::BatchStatus }, optional: true, nullable: false

      field :submitted_at, -> { String }, optional: true, nullable: false

      field :total_operations, -> { Integer }, optional: true, nullable: false
    end
  end
end
