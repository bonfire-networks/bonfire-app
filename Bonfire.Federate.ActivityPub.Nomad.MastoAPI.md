# `Bonfire.Federate.ActivityPub.Nomad.MastoAPI`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/nomad/masto_api.ex#L2)

`Nomad`'s transport for a user from elsewhere, through their own server's Mastodon API (through Hunter), with the token in the opts (`mastodon_api_token`). Their server is the host of their actor.

Hunter raises on any answer that is not a 2xx, so each call here gives `{:error, {:mastodon_api, reason}}` instead.

# `feed_contains?`

For `FeedLoader.nomad(:feed_contains?, ...)`: the post among their home timeline's latest statuses; only `:my` (their home) is a feed the API shows.

# `follow`

# `publish`

Posts a status from `Posts.publish/1`'s opts: the text of the HTML body (the Mastodon API takes plain text, and makes its own links of hashtags and mentions), public unless a boundary says otherwise.

# `run`

Runs the function of this module a context named (eg. `mastodon_api: :follow`), with the client for the opts in `args` first, then the args.

# `thread_contains?`

For `Threads.nomad(:thread_contains?, ...)`: the reply among the post's descendants (its context).

# `unfollow`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
