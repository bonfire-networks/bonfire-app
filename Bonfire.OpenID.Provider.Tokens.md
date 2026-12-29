# `Bonfire.OpenID.Provider.Tokens`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/provider/tokens.ex#L1)

Read/manage a user's own OAuth access tokens (backed by Boruta).

# `get_active_for_user`

Fetches one of the user's tokens by id, only while it is still usable.

Where `get_for_user/2` answers "what was this token", this answers "may we still act on it": anything that needs the token's own value, such as a push notification that carries it so a client can call back, must stop the moment the authorisation is revoked or expires. Asking at the point of use is what makes revocation take effect with nothing wired to it.

# `get_for_user`

Fetches one of the user's tokens by id, regardless of revoked/expired state
(so the response to a just-invalidated token still resolves).

# `invalidate_for_user`

Revokes (invalidates) one of the user's tokens, making it immediately unusable.

Delegates to Boruta's `revoke/1` so the token cache is invalidated too, then
returns the updated token for the response.

# `list_for_user`

Lists the user's active (non-revoked, non-expired) access tokens, newest first.

## Options
- `:limit` - max number of tokens (default 20)
- `:max_id` - return tokens older than this token id
- `:min_id` / `:since_id` - return tokens newer than this token id

# `revoke_all_for_users`

Signs these users out of all their apps, eg. after a password change: revokes every token of theirs that wasn't already, and returns how many.

Includes expired access tokens, as those can have a refresh token that still works, and authorization codes that weren't exchanged yet.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
