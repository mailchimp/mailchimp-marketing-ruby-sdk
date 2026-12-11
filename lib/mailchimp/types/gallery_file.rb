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
    # An individual file listed in the File Manager.
    class GalleryFile < Internal::Types::Model
      field :links, -> { Internal::Types::Array[Mailchimp::Types::GalleryFileLinksItem] }, optional: true, nullable: false, api_name: "_links"

      field :created_at, -> { String }, optional: true, nullable: false

      field :created_by, -> { String }, optional: true, nullable: false

      field :folder_id, -> { Integer }, optional: true, nullable: false

      field :full_size_url, -> { String }, optional: true, nullable: false

      field :height, -> { Integer }, optional: true, nullable: false

      field :id, -> { Integer }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :size, -> { Integer }, optional: true, nullable: false

      field :thumbnail_url, -> { String }, optional: true, nullable: false

      field :type, -> { Mailchimp::Types::GalleryFileType }, optional: true, nullable: false

      field :width, -> { Integer }, optional: true, nullable: false
    end
  end
end
