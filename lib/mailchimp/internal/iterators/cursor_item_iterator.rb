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
    class CursorItemIterator < ItemIterator
      # Instantiates a CursorItemIterator, an Enumerable class which wraps calls to a cursor-based paginated API and yields individual items from it.
      #
      # @param initial_cursor [String] The initial cursor to use when iterating, if any.
      # @param cursor_field [Symbol, Array<Symbol>] The field (or nested path) in API responses to extract the next cursor from.
      # @param item_field [Symbol, Array<Symbol>] The field (or nested path) in API responses to extract the items to iterate over.
      # @param block [Proc] A block which is responsible for receiving a cursor to use and returning the given page from the API.
      # @return [Mailchimp::Internal::CursorItemIterator]
      def initialize(initial_cursor:, cursor_field:, item_field:, &block)
        super()
        @item_field = item_field
        @http_response = nil
        get_page = track_http_responses(block)
        @page_iterator = CursorPageIterator.new(initial_cursor:, cursor_field:, &get_page)
        # Items are read through their own page cursor so that reading `pages` never skips items.
        @item_pages = CursorPageIterator.new(initial_cursor:, cursor_field:, &get_page)
        @page = nil
        @item_index = 0
      end

      # Returns the CursorPageIterator mediating access to the underlying API.
      #
      # @return [Mailchimp::Internal::CursorPageIterator]
      def pages
        @page_iterator
      end
    end
  end
end
