# Explanation

## What was the bug?

When `oauth2_token` was a dictionary instead of an `OAuth2Token` instance, the client did not refresh it and did not attach an `Authorization` header. As a result, API requests could be sent without authentication.

## Why did it happen?

The refresh logic only handled two cases: when the token was `None`, or when it was an expired `OAuth2Token`. A dictionary token is truthy and not an `OAuth2Token`, so it did not trigger a refresh. It also failed the `isinstance` check used to set the header, which meant no authentication header was added.

## Why does the fix solve it?

I updated the condition to refresh whenever the token is not an `OAuth2Token` instance or when it is expired. This ensures that invalid types (like a dict) are treated as unusable and replaced with a valid token. After refreshing, the header is always set using the valid token.

## One realistic edge case not covered

The tests do not cover a case where an `OAuth2Token` instance exists but contains an invalid or empty `access_token`. The current logic assumes any non-expired token instance is valid.