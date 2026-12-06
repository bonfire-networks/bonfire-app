# `Bonfire.UI.Me.Sudo`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/sudo.ex#L1)

Conn-side sudo proof: read and stamp the session's factors map, and check an action's requirement against it. The domain logic lives in `Bonfire.Me.SensitiveActions`.

# `factors`

The session's factors map.

# `met?`

Whether this session meets the action's factor requirement for this account.

# `next_challenge`

The strongest required factor this session hasn't freshly earned, or :met.

# `renew_session_for`

Session lifecycle when a login lands: cross-account applies logout semantics (renew_session clears everything, so proof never migrates between accounts; the go target survives in its own cookie); same-account keeps just the session-ID rotation.

# `revoke_other_sessions`

Ends the account's other sessions (after a password or email change) while this one, restamped as starting now, stays signed in.

# `revoked?`

Whether this conn's session was ended for this (already loaded) account.

# `stamp`

Records an earned factor into the session (no-op for nil, e.g. SSO logins until {:sso, provider} ships).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
