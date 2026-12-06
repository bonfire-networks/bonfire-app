# `Bonfire.Notify.Bells`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/bells.ex#L1)

Bells: someone asking to be notified about what happens on a person, a group or a thread (`Bonfire.Notify.Data.Bell`).

Off until the person enables one: following or joining never does. What a bell covers comes from what it is on: a person's or group's new posts, or a thread's replies. A bell covers only what it is on: one on a group is not told of posts in the group's topics, which have bells of their own (a post in a topic is tagged with the topic, not its group). Someone with a bell on both a group and its topic is notified once per post, as subscribers are deduplicated. The fan-out asks `subscribers/2` on every publish, so the post's own activity lands in each subscriber's notifications, and everything after that (preferences, delivery, seen state) is what any notification gets.

Edges are built and deleted through `Bonfire.Social.Edges`, asked rather than called since this extension does not depend on `bonfire_social`, and without it there is nothing to be notified about.

# `count`

How many notifications this person has on: `:all` of them, or only those on what they `:followed` (people, groups, and posts they didn't write), leaving out the ones their own posts and comments enabled. For the confirmations of the two unsubscribe buttons. One query.

# `disable`

Disables this person's bell on a person, group or thread, if there was one.

# `disable_all`

Turns off `:all` of this person's notifications, or only those on what they `:followed`, leaving their own posts' on. Deletes the edges, as `disable/2` does for one, in one query. `{:ok, count}`.

# `enable`

Enables this person's bell on a person, group or thread. `{:ok, bell}`, also when it was already enabled.

# `enable_thread_notifications_changeset`

The bell a new post or comment rings for its author, as a changeset to insert along with it, so they hear about the replies below it even when they're not mentioned, and can turn that off for this post with its bell.

`nil` for an author who isn't local, when their `[:notifications, :notify_any_replies]` switch is off, or when one of their bells is already on a post above it (`ancestor_ids`), since that one covers the replies below this one too.

# `enabled?`

Whether this person has a bell enabled on a person, group or thread.

# `enabled_ids`

Which of these objects this person has notifications on for, in one query: for a list of relationships (a Mastodon client's `notifying`).

# `query`

Bells as an edge query, the way `Bonfire.Social.Edges` asks an edge's context for one.

# `subscribers`

Whoever has a bell on any of these objects, except the author of what is being published and anyone deleted, each with their character loaded. Any subject with a character, not only a user: whatever has a notifications feed can have a bell. One query, through the bells' own index.

Subjects rather than feed ids, shaped like the others the fan-out notifies (`Feeds.fan_out_feeds/6`'s `notify_users`), so it takes each notifications feed from the loaded character and hands them on to delivery.

Which objects is the caller's to decide, since it knows what is being published: a new post's author and groups, or a reply's thread root.

With `authorship: true`, each comes as `{subject, wrote_it?}`: whether the post their notifications are on (any of them, where there are several) is one they wrote. For a reply, that is what tells a reply below something they wrote from one in a discussion they follow (`Activities.experienced_as/3`'s `wrote_above:`). Same query, with one more join.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
