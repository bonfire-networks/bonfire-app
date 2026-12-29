# `Bonfire.Me.Users.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/live_handlers/users_live_handler.ex#L1)

# `cancel_force_logout_account`

Remove force-logout flags for all users of an account

# `cancel_force_logout_user`

Remove the force-logout flag for a user, re-allowing login

# `deselect_user_everywhere`

Takes a user out of every session that has it selected, keeping their account signed in, eg. once the user is queued for deletion: disconnects its open pages, and on their next request the sessions go to the profile switcher. A user already forced out stays fully logged out.

# `disconnect_account_everywhere`

Disconnects every open page and streaming connection of an account and its users, without keeping anyone out: each reconnects if its session or token is still valid. For when some of those have just ended, eg. after a password change.

# `disconnect_account_session`

This function disconnects the user and account, erases the session and CSRF token, and starts a new session

# `disconnect_sockets`

# `disconnect_user_session`

This function disconnects the user but leaves the account session alone

# `force_logout_account`

Force-logout all sessions for an account AND all its users

# `force_logout_user`

Force-logout a user: disconnect their active WebSocket and add to cache blocklist (60-day TTL) so any existing cookie sessions are invalidated on the next request

# `handle_event`

# `sigil_p`
*macro* 

# `to_tuple`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
