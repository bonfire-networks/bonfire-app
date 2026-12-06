# `Bonfire.UI.Social.EmbedThreads`
[🔗](https://github.com/bonfire-networks/bonfire_ui_social/blob/main/lib/views/threads/embed_threads.ex#L1)

Finds, or creates, the Media post that a page embedding the comments widget is discussed under.

Reading an existing thread is always allowed. A missing one is created only when both hold: a real account to attribute it to (see `creator/1`), and a host the operator allowlisted in `IFRAME_ALLOWED_ORIGINS` (or a loopback page on a dev/test instance, which is then kept local-only).

# `creator`

Who a newly created Media post is attributed to: the configured import author, else the signed-in viewer (`nil` when neither).

# `get_or_create`

The Media post for `uri` (an embedding page's URL), created when missing and allowed.

`params` are the embed's request params (`embed_parent`, `published_at`). A missing thread is created only for a page its origin serves (a loopback preview on a dev/test instance excepted), and, with `rate_limit_ip:` in `opts`, at most a few attempts a minute from that IP. Returns `{:ok, media}`, `{:error, :no_creator}`, `{:error, :host_not_allowed}`, `{:error, :rate_limited}`, or `{:error, reason}` when creation failed (also when the page is not served).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
