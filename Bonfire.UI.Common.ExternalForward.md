# `Bonfire.UI.Common.ExternalForward`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/external_forward.ex#L1)

Lets a form post end at another site or app under `form-action 'self'`.

Browsers other than Firefox apply a page's `form-action` to every redirect that follows its form, so an external redirect after a form post leaves the person on the page with the form, with no message. This happens after signing in to an OAuth client, subscribing at a payment gateway, or following someone from another instance.

`Bonfire.UI.Common.Plugs.ContentSecurityPolicy`, which sets that policy, registers `maybe_forward/1` to run before each response is sent. It turns such a redirect into one to a local page (`path/0`), where the form's redirects end. That page then forwards by itself, which is a new navigation that `form-action` doesn't cover.

The target travels in an encrypted cookie that is used once, not in the page's address: it can carry a sign-in code, and an address that forwards anywhere would be an open redirect.

# `maybe_forward`

Before a response is sent: sends an external redirect that answers a form post through the page at `path/0`. Any other response is returned unchanged.

# `path`

The page that forwards by itself.

# `take_target`

The target saved for this browser, if any, and the conn with it forgotten, so it is used once.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
