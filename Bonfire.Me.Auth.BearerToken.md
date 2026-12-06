# `Bonfire.Me.Auth.BearerToken`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/accounts/bearer_token.ex#L1)

Issues and verifies signed Phoenix.Token bearer tokens.

Uses `Phoenix.Token.sign/verify` (HMAC-signed, payload readable but tamper-proof).
Callers must supply their own `:salt` to namespace tokens and avoid collisions between
token types (e.g. API bearer vs iframe embed).

# `sign`

Issue a signed bearer token. Requires `salt:` option.

# `verify`

Verify a bearer token. Requires `salt:` option.

Pass `max_age: seconds` to enforce expiry, or omit for no expiry (default).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
