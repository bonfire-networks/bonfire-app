# `Bonfire.OpenID.Web.Consent`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/web/consent.ex#L1)

Helpers for the OAuth/OpenID scope-consent screen.

Consent is remembered in a long-lived cache (keyed by user + client + scopes) so the
screen is only shown the first time a user authorizes a given client for a given set of
scopes. A persisted schema can replace this cache later.

# `consented?`

Has the given user already consented to this client + scopes?

# `remember_consent`

Remember that the user consented to this client + scopes.

# `remember_consent_all`

Remember consent for any client + scopes for this user (used to bypass the screen in tests that aren't exercising consent).

# `scope_list`

Split a space-separated scope string into a list of scope names.

# `scopes_for_display`

Build a list of `%{name, label}` for display, from a requested scope string and the client's authorized scopes (which carry human-readable labels).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
