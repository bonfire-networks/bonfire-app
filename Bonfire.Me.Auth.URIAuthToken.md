# `Bonfire.Me.Auth.URIAuthToken`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/accounts/uri_auth_token.ex#L1)

Tokens for URLs that feed readers and downloads fetch without a session cookie (Atom, RSS and ICS feeds, Markdown exports): a `?token=` on the URL stands for the user who got it.

A token is signed through `Bonfire.Me.Auth.BearerToken` with its own salt, for one user and one name (a feed name such as `"my"`, or `"markdown"`), and optionally one scope (the subject or object the URL is about), and records when it was issued. It does not expire, and a password change does not end it (a feed reader cannot sign in again). The user ends tokens with `rotate/2` (one name) or `rotate_all/1` (every name): each stores a "revoked before" time in the user's settings, and a token issued before it is refused.

Limitations: a token is a bearer credential, so anyone with the URL reads what the user may read from it, until it is rotated. It cannot be ended by itself, only together with the other tokens of its name (every scope of it), and it is not recorded anywhere but in the URLs it was given out in.

# `load_user`

The user a token stands for, or `nil` when it is not valid for this name and scope or was rotated. Loads the user as `Users.get_current/1` does for a session (one query), and reads the "revoked before" times from the settings that load brings, so checking them adds none. Does not check the account's sessions, so a password change leaves the token valid.

# `revoked?`

Whether a token for this name, issued at `issued_at`, was ended by `rotate/2` or `rotate_all/1`. Reads the user's loaded settings: no query.

# `rotate`

Ends every token issued so far for this user and name, whatever its scope: `{:ok, revoked_before}` (the time, in microseconds). A token signed after this works.

# `rotate_all`

Ends every token issued so far for this user, for every name: `{:ok, revoked_before}`. A token signed after this works.

# `sign`

Signs a token for this user (or user id) and name (a string or an atom). With a `scope` (eg. the username in a feed's URL, or the id of the object a URL is for), the token only reads as valid for that same scope, so one token cannot be used on another subject's or object's URL; rotating still ends the tokens of every scope of the name together, as nothing is stored per scope. A name that is not about one subject leaves it `nil`.

# `verify`

Reads the token as signed for this name and scope: `{:ok, user_id, issued_at}`, or `:error` for a token that is forged, for another name or scope (a token with no scope is not valid for a scope, nor the reverse), or not a token. Does not check whether it was rotated, nor load anything: see `load_user/3`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
