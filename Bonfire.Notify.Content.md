# `Bonfire.Notify.Content`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/content.ex#L1)

What a notification says: one activity turned into the fields a channel puts on the wire.

Assembled once per activity in the fan-out job, in whichever languages its recipients read, and each delivery job carries the finished payload. That is the shape `ActivityPub.Federator.APPublisher` uses for outgoing federation, where one `publish` prepares the payload and each `publish_one` only sends it, and it is here for the same reason: what a notification says is the same for everyone who gets it, so loading and preloading the activity once per delivery would pay N times for one piece of work.

Per-verb delivery data (whether the body may be shown, how long the push is worth keeping, how urgent it is, what it collapses with) is a config map keyed by verb slug, so a verb's behaviour is declared rather than coded. A verb declared `preview: false` gives who it is from and nothing of what it says, which is how a private message reaches a push service without its text.

Describing the activity itself is not done here: who did what, what it said, where it points and a picture of whoever did it all come from `Bonfire.Social.Activities.describe/1`, which the in-app flash uses too, so a flash and a push say the same thing about the same activity. What is left here is what is genuinely about delivering it: the per-verb rules above, shortening the body to what a payload will take, and which id a client should collapse on.

# `about_id`

Whose notification this is about, to tell "replied to you" from "replied to a discussion", decided as the notifications feed's rows decide it (`Bonfire.Social.Notifications.about_id/2`).

# `for_delivery`

What to say and how to send it, as `%{content:, opts:}`.

Both at once because both turn on the verb, and resolving it twice would read the same config and ask the same question twice. `content` is what a client shows: title, body, icon, url, `tag` (what it collapses on, so a burst about one object replaces itself rather than stacking), verb and activity id. `opts` is what a push transport takes: `ttl` in seconds, so a mention is still worth arriving tomorrow and a like is not, `urgency`, and `topic`, which lets the push service replace an undelivered push about the same thing rather than queue another.

Says it in whatever language the process locale is set to, which is how one activity is assembled once per locale its recipients read rather than once per recipient.

With the `experience` it was to its recipients (what the fan-out grouped them by) and whether it is about them (`about_id/1`), the title says it in the words of their notifications feed ("mentioned you", "replied to you"), from the phrase the category declares for it (`Bonfire.Social.Notifications.phrase_for/3`), and otherwise with the plain verb.

# `preloaded`

The activity with what saying it needs loaded, including what it was to each reader (who it names, whose post it answers), so the fan-out loads it once and both groups its recipients and assembles the content from the same load.

An activity arrives in two states: loaded by id in the fan-out job, or already whole from a caller that had it in memory. Nothing is re-fetched for the second, since a loaded assoc is left alone.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
