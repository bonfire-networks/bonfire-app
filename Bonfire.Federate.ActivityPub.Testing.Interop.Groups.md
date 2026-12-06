# `Bonfire.Federate.ActivityPub.Testing.Interop.Groups`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/testing/interop_groups.ex#L3)

Group-specific interop probes, on top of `Bonfire.Federate.ActivityPub.Testing.Interop`.

# `fixtures_dir`

Best-effort fixture directory for a group handle, named by SOFTWARE rather than instance host (fixtures are shared per implementation, eg. "lemmy").

A guess from the hostname — pass `fixtures:` to override when the host doesn't match the software (eg. a PieFed instance on its own domain).

# `group_flow`

Runs the full group (for any 1b12 platform) observation flow and reports what we learned:

1. fetch the community actor (records its shape: attributedTo/moderators, postingRestrictedToMods, featured)
2. fetch its moderators collection if advertised
3. follow it as `as:` user, so we start receiving fan-out
4. wait `wait:` seconds, then report every activity that arrived from that host

`I.Groups.group_flow("!lemmyworldtest@lemmy.world", as: me, wait: 180)`

Run it with `AP_CAPTURE_JSON` set and every document involved, fetched or delivered, is recorded verbatim by `Interop.capture/2`. 

What to look for in the report, per the plan's open questions: are announces `Announce{Create{…}}` (embedded activity) or `Announce{<id>}`; is `audience` set and does the group also appear in to/cc; are thread-starters `Page` with `name` or `Note`; do Like/Delete/moderation activities arrive announced too.

# `host`

The host part of a group handle or URI.

# `hosted_group`

A group on this instance that anyone may join and read, created by `creator`, for a remote to follow in the live tests. Returns the same map as `Bonfire.Classify.Simulate.fancy_fake_category!/2`: `:category`, `:username`, `:canonical_url` and `:friendly_url`.

# `hosted_group_flow`

The OUTBOUND half, which no automated test covers: does a remote FILE what one of OUR groups announces?

Every other probe here has us following them, which only shows what they send. This needs the remote to follow US, and since a tunnel host is not somewhere anyone can be asked to keep an account, you do the follow by hand while this waits.

    # terminal: a tunnelled dev instance, on a bore port the remote has no failure history for
    just dev-federate-tunnel 7

    # in its IEx, with capture on so deliveries and their responses are recorded
    I.Groups.hosted_group_flow(as: "myuser", wait: 600)

It prints the group's handle, waits for a `Follow` to arrive, publishes a post once one does, and then reports every delivery with the receiver's status and body. What it CANNOT tell you is whether the remote filed the post: check that in the remote's own UI, because our 2xx only means it accepted the payload.

⚠️ a remote that has been unable to reach this host backs off per instance (Lemmy waits `1.25^(fail_count - 1)` seconds, capped at a day), so a host used in earlier runs may be silently unreachable for hours. That is what `BORE_PORT`/the bore port argument is for.

# `post_held?`

Whether this instance holds the post at `post_url`: an AP object for it, with a local post made from it.

# `posting_restricted?`

Whether the group only accepts posts from its moderators (`postingRestrictedToMods`, a Lemmy extension also emitted by Mbin/PieFed/NodeBB).

Worth checking before any posting probe: against such a group NO non-mod post can be accepted, so a failure there says nothing about our addressing.

# `remote_member_post_in_group!`

Someone on the dance's other instance (`context[:remote][:user]`) joins a group hosted here and posts in it from there, as their group-page composer does (`group_live.sface`'s smart input opts). The group is `group` (what `hosted_group/1` gives), or a new open, global one made by `context[:local][:user]`: open, as the post has to reach the group's instance and be announced.

Gives `%{group:, remote_post_id:, post_url:}`, and raises when the post did not reach this instance.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
