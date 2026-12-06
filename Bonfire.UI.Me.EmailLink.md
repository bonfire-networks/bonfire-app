# `Bonfire.UI.Me.EmailLink`
[🔗](https://github.com/bonfire-networks/bonfire_ui_me/blob/main/lib/views/email_link/email_link.ex#L1)

What the views behind an emailed link (signup confirmation, magic-link sign-in, password reset) have in common.

# `confirm_page`

Renders the page an emailed link opens, with a button that posts back to `path`. The link's token is not used until that POST, so a mail scanner that only opens the link can't use it up.

`path` is the link's own path. The `go`, `redirect_uri` and `as_user` query params of the request are added to the button's action, so they survive. Options are `:title`, `:intro` and `:button`, the page's texts.

# `failure`

The page a link lands on when its token cannot be used: the form to ask for a new link, with the reason as an alert. `result` is what checking or using the token returned, and `kind` (`:sign_in` or `:reset`) is only for the log.

The reason is one of `:expired` (never used, and out of time), `:used` (used before, and past its grace period) or `:invalid` (unknown, or replaced by a newer email). Only someone holding the token sees it, so it says nothing about which emails have an account.

# `log_link`

One log line about an emailed link being opened, used or refused, so a report such as "my link expired" can be checked against what happened: the kind of link, the outcome, a short fingerprint of the token (never the token) and the user agent. Mail scanners open links, and their user agent tells them from a person.

# `neutral_form_error?`

Whether a changeset only has errors on `:form`, such as "not_found" or "confirmation_disabled". The person typed a valid email address and we just won't email anyone. Callers answer exactly as if a link was sent, so nobody can tell who has an account. Errors on the `:email` field (bad format and so on) are not neutral, and keep showing the form.

# `stash_go`

Keeps the `go` of an emailed link in the session as soon as the link is used, so it survives the whole sign-in or setup that follows, the switch-user and create-profile pages included.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
