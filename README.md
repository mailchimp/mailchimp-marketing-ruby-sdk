# Mailchimp Ruby Library


The Mailchimp Ruby library provides convenient access to the Mailchimp APIs from Ruby.

## Table of Contents

- [Reference](#reference)
- [Usage](#usage)
- [Environments](#environments)
- [Pagination](#pagination)
- [Errors](#errors)
- [Advanced](#advanced)
  - [Retries](#retries)
  - [Timeouts](#timeouts)
  - [Additional Headers](#additional-headers)
  - [Additional Query Parameters](#additional-query-parameters)
  - [Additional Body Properties](#additional-body-properties)
- [Contributing](#contributing)

## Reference

A full reference for this library is available [here](https://github.com/mailchimp/mailchimp-marketing-ruby-sdk/blob/HEAD/./reference.md).

## Usage

Instantiate and use the client with the following:

```ruby
require "mailchimp"

client = Mailchimp::Client.new(token: "<token>")

client.account_exports.create(include_stages: %w[audiences gallery_files])
```

## Environments

This SDK allows you to configure different environments or custom URLs for API requests. You can either use the predefined environments or specify your own custom URL.
### Environments
```ruby
require "mailchimp"

mailchimp = Mailchimp::Client.new(
    base_url: Mailchimp::Environment::DEFAULT
)
```

### Custom URL
```ruby
require "mailchimp"

client = Mailchimp::Client.new(
    base_url: "https://example.com"
)
```

## Pagination

List endpoints are paginated. A paginated method returns an iterator, not the response object: loop over it to get the items of every page, or call `pages` on it to get each page's full response, including fields besides the items. Each page is requested when it is needed, and an API error is raised where that request is sent.

```ruby
require "mailchimp"

# The method returns an iterator over the items of every page. No request is sent until you start
# iterating, so API errors are raised by the loop.
items = client.account_exports.list(
    ...
)
items.each do |item|
    puts "Got item: #{item}"
end

# Call `load_first_page` to send the first request now, so an API error for it is raised here.
items = client.account_exports.list(
    ...
).load_first_page

# Call `pages` to get each page's full response, including fields besides `exports`.
client.account_exports.list(
    ...
).pages.each do |page|
    puts "Got page: #{page.exports}"
end
```

## Errors

Failed API calls will raise errors that can be rescued from granularly.

```ruby
require "mailchimp"

client = Mailchimp::Client.new(
    base_url: "https://example.com"
)

begin
    result = client.account_exports.create
rescue Mailchimp::Errors::TimeoutError
    puts "API didn't respond before our timeout elapsed"
rescue Mailchimp::Errors::ConnectionError => e
    puts "Could not reach the API (connection refused, reset, DNS or TLS failure): #{e.message}"
rescue Mailchimp::Errors::ServiceUnavailableError
    puts "API returned status 503, is probably overloaded, try again later"
rescue Mailchimp::Errors::ServerError
    puts "API returned some other 5xx status, this is probably a bug"
rescue Mailchimp::Errors::ResponseError => e
    puts "API returned an unexpected status other than 5xx: #{e.code} #{e.message}"
rescue Mailchimp::Errors::ApiError => e
    puts "Some other error occurred when calling the API: #{e.message}"
end
```

## Advanced

### Retries

The SDK is instrumented with automatic retries. A request will be retried as long as the request is deemed
retryable and the number of retry attempts has not grown larger than the configured retry limit (default: 2).

A request is deemed retryable when any of the following HTTP status codes is returned:

- [408](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/408) (Timeout)
- [429](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/429) (Too Many Requests)
- [500](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/500) (Internal Server Error)
- [502](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/502) (Bad Gateway)
- [503](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/503) (Service Unavailable)
- [504](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/504) (Gateway Timeout)
- 521, 522, 524 (Cloudflare origin errors)


Use the `max_retries` option to configure this behavior.

```ruby
require "mailchimp"

client = Mailchimp::Client.new(
    base_url: "https://example.com",
    max_retries: 3  # Configure max retries (default is 2)
)
```

### Timeouts

The SDK defaults to a 60 second timeout. Use the `timeout` option to configure this behavior.

```ruby
require "mailchimp"

# Set the default timeout (in seconds) for every request made by the client.
client = Mailchimp::Client.new(
    base_url: "https://example.com",
    timeout: 30
)

# Override the timeout for an individual request.
response = client.account_exports.create(
    ...,
    request_options: { timeout_in_seconds: 10 }
)
```

### Additional Headers

If you would like to send additional headers as part of the request, use the `additional_headers` request option.

```ruby
require "mailchimp"

response = client.account_exports.create(
    ...,
    request_options: {
        additional_headers: {
            "X-Custom-Header" => "custom-value"
        }
    }
)
```

### Additional Query Parameters

If you would like to send additional query parameters as part of the request, use the `additional_query_parameters` request option.

```ruby
require "mailchimp"

response = client.account_exports.create(
    ...,
    request_options: {
        additional_query_parameters: {
            "custom_param" => "custom-value"
        }
    }
)
```

### Additional Body Properties

If you would like to send additional body properties as part of the request, use the `additional_body_parameters` request option.
Properties are merged into the serialized request body using their API (wire-format) names and override any field the SDK sets with the same name. If the endpoint has no body, one is created from these properties, except for GET and HEAD requests, which are always sent without a body (the properties are ignored).
This applies to JSON and form-urlencoded requests; it is not applied to multipart (file upload) requests.

```ruby
require "mailchimp"

response = client.account_exports.create(
    ...,
    request_options: {
        additional_body_parameters: {
            "custom_field" => "custom-value"
        }
    }
)
```

## Contributing

While we value open-source contributions to this SDK, this library is generated programmatically.
Additions made directly to this library would have to be moved over to our generation code,
otherwise they would be overwritten upon the next generated release. Feel free to open a PR as
a proof of concept, but know that we will not be able to merge it as-is. We suggest opening
an issue first to discuss with us!

On the other hand, contributions to the README are always very welcome!
