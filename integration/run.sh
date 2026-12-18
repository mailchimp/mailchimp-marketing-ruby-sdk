#!/usr/bin/env bash
# Build the gem from the gemspec the way the release does, install it into a
# gem directory in this separate project, and run the integration tests against
# the live API.
#
# Required environment variables:
#   MAILCHIMP_MARKETING_INTEGRATION_TEST_TOKEN  API token for the test account
#   MAILCHIMP_MARKETING_INTEGRATION_TEST_EMAIL  An address on a real domain; tests add +tags to it
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
root="$(dirname "$here")"

: "${MAILCHIMP_MARKETING_INTEGRATION_TEST_TOKEN:?MAILCHIMP_MARKETING_INTEGRATION_TEST_TOKEN must be set}"
: "${MAILCHIMP_MARKETING_INTEGRATION_TEST_EMAIL:?MAILCHIMP_MARKETING_INTEGRATION_TEST_EMAIL must be set}"

cd "$here"
rm -rf pkg .gems

# The release runs `rake build`, which runs `gem build` on mailchimp.gemspec.
# The gemspec packages the files git tracks.
mkdir pkg
(cd "$root" && gem build mailchimp.gemspec --output "$here/pkg/mailchimp-marketing.gem")

# Install the gem and the test-only dependencies into ./.gems, and load gems
# only from there. (RuboCop skips dot directories.)
export GEM_HOME="$here/.gems"
export GEM_PATH="$GEM_HOME"
gem install --no-document --local pkg/mailchimp-marketing.gem
gem install --no-document minitest --version "~> 5.16"

ruby test/integration_test.rb --verbose
