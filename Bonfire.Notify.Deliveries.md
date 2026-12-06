# `Bonfire.Notify.Deliveries`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/deliveries.ex#L1)

Turning "these people, on these devices" into one queued delivery each.

The notification is assembled here, once per language its recipients read and per what it was to them (a mention, a reply to their post, a reply in a thread they follow), and each delivery job carries what it says. `ActivityPub.Federator.APPublisher` fans out the same way, preparing the outgoing JSON once and giving each `publish_one` job what one inbox needs, and the reason is the same: what a notification says is the same for everyone who gets it, so assembling it per delivery would pay N times over for one piece of work. Only the language differs, and there are far fewer languages than recipients.

What each job carries is the content rather than finished bytes, because the *shape* is not the same for everyone: a Mastodon client reads a different payload than our own service worker, and which one a target is is known at delivery. Encoding is cheap and happens there; the expensive part, loading and describing the activity, still happens once.

Deliveries are queued, whether the fan-out itself ran inline or in a job, because sending is what fails: a push service can be slow, rate-limited or down, and each device needs its own retry rather than one failure taking the others down with it. The exception is a channel that says it is immediate (`Bonfire.Notify.Channel.immediate?/1`), like showing a notification to whoever is connected, which is worth nothing late and has nothing to retry, so it is delivered here with the same assembled content.

# `enqueue`

Enqueues one delivery per target, assembling what to say once per recipient language.

Takes the targets to reach, the activity to say it about, and the recipients they belong to, whose loaded settings are where the languages come from, so grouping by language costs no query.

# `in_locale`

Runs `fun` in `locale`, then puts back the language the process had, since whatever runs next in it expects that one (this module goes on to assemble other languages). `nil` runs it as it is.

# `language_of`

The language this person reads, from the settings they were loaded with, so it costs no query. `nil` when they chose none.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
