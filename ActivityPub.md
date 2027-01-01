# `ActivityPub`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/activity_pub.ex#L1)

An Elixir library that enables a Phoenix app to federate with the fediverse over [ActivityPub](https://www.w3.org/TR/activitypub/). It is the federation layer used by [Bonfire](https://bonfirenetworks.org) and [kazarma](https://kazar.ma/), and it is built to be used by other apps too.

Getting federation right means implementing ActivityPub, ActivityStreams, and many more specs, including signatures, discovery, fetching, delivery and retries. This library does that work, so your app's users can follow and be followed, post, reply, boost and react across servers. It doesn't dictate your app's data model. Incoming activities are normalised and temporarily stored as ActivityStreams JSON objects, and handed to your app through an adapter module. Outgoing ones are queued and delivered to each recipient's inbox. Your app decides what an activity means for its own users, posts and follows.

## Status

It runs in production on every Bonfire instance. The API is still evolving but in a backwards-compatible way.

## What it does

- Serves actors, objects and collections as ActivityStreams JSON, with the ActivityPub server-to-server inbox and outbox. 
- The client-to-server (C2S) API is available too.
- Finds and is found through WebFinger, so `@user@your.host` works from other servers.
- Signs what it sends with HTTP signatures (RFC 9421 or draft-cavage, whichever the receiving server uses) and Data Integrity proofs (FEP-8b32, `eddsa-jcs-2022`).
- Checks what it receives, with HTTP signatures (RFC 9421 or draft-cavage), Linked Data signatures (`RsaSignature2017`, the ones Mastodon emits) and Data Integrity proofs (FEP-8b32, `eddsa-jcs-2022` and `mldsa44-jcs-2024`, with keys from the actor's `assertionMethod`, FEP-521a).
- Fetches remote actors and objects, including the objects nested in an activity, and caches them.
- Delivers and receives through [Oban](https://hexdocs.pm/oban) queues, retries failed deliveries, and tracks which instances are unreachable.
- Enforces moderation at the instance level with MRF policies: rejecting or limiting instances, removing media, and filtering keywords.

It needs Elixir 1.20.2 or later, an Ecto repo and Oban.

## Related libraries

- [nodeinfo](https://github.com/bonfire-networks/nodeinfo): serves instance information with the [NodeInfo](https://nodeinfo.diaspora.software) standard, which other servers read to learn what software an instance runs (not a dependency: add it alongside)
- [http_signatures](https://github.com/bonfire-networks/http_signatures): signs and checks HTTP signatures, used by this library (a fork of Akkoma's)

And for an example of how to integrate this library's adapter into an app, you can look at [Bonfire's adapter](https://github.com/bonfire-networks/bonfire_federate_activitypub).

## Credits and licence

Parts of the code come from [Akkoma](https://akkoma.social). Licensed under the GNU AGPLv3 (see `LICENCE`).

## Installation

1. Add this library to your dependencies in `mix.exs`

```
defp deps do
  [...]
  {:activity_pub, git: "https://github.com/bonfire-networks/activity_pub.git", branch: "stable"} # branch can be "stable", or "develop" for the bleeding edge
end
```

2. Create an adapter module. To start, one created at `lib/my_app/adapter.ex` might look like this:

```elixir
defmodule MyApp.Adapter do
  @moduledoc """
  Adapter functions delegated from the `ActivityPub` Library
  """

  @behaviour ActivityPub.Federator.Adapter
end
```

Thanks to the `@behaviour`, Elixir warns you about each callback of `ActivityPub.Federator.Adapter` you have not implemented yet, such as `base_url/0`, `get_actor_by_id/1`, `get_actor_by_username/1` and `handle_activity/1`. Your app still starts. 

The behaviour module documents every callback, and which ones are optional. These callbacks are how the library reads your actors and objects, and how it hands incoming activities to your app. 

Then set it in config:

```
config :activity_pub, :adapter, MyApp.Adapter
```

3. Set your application repo in config

```
config :activity_pub, :repo, MyApp.Repo
```

4. Create a new ecto migration and call `ActivityPub.Migration.up/0` from it

5. Inject AP routes to your router by adding `use ActivityPub.Web.Router` to your app's router module

6. Copy the default AP config to your app's `config.exs`

```
config :activity_pub, :mrf_simple,
  media_removal: [],
  media_nsfw: [],
  report_removal: [],
  accept: [],
  avatar_removal: [],
  banner_removal: []

config :activity_pub, :instance,
  hostname: "example.com",
  federation_publisher_modules: [ActivityPub.Federator.APPublisher],
  federation_reachability_timeout_days: 7,
  federating: true,
  rewrite_policy: []

config :activity_pub, :http,
  proxy_url: nil,
  user_agent: "Your app name",
  send_user_agent: true,
  adapter: [
    ssl_options: [
      # Workaround for remote server certificate chain issues
      partial_chain: &:hackney_connect.partial_chain/1,
      # We don't support TLS v1.3 yet
      versions: [:tlsv1, :"tlsv1.1", :"tlsv1.2"]
    ]
  ]
  ```

7. Change the hostname value in the instance config block to your instance's hostname 

8. If you don't already have Oban set up, follow the [Oban installation instructions](https://hexdocs.pm/oban/installation.html#content) and add the AP queues:

```
config :my_app, Oban, queues: [federator_incoming: 50, federator_outgoing: 50, remote_fetcher: 20]
```

Now you should be able to compile and run your app and move over to integration.

This module is the entrypoint to the ActivityPub API for processing incoming and outgoing federated objects (normalising, saving the the Object storage, passing them to the adapter, and queueing outgoing activities to be pushed out).

In general, the functions in this module take object-like map.
That includes a struct as the input for actor parameters.  Use the functions in the `ActivityPub.Actor` module (`ActivityPub.Actor.get_cached/1` for example) to retrieve those.

# `accept`

Generates and federates an Accept activity via the data passed through `params`.

# `add`

Generates and federates an `Add` activity adding `object` to the collection `target`.

When `target` resolves to a collection this lib owns (per the minted
`{owner}/collections/{type}` convention, see `ActivityPub.GenericCollectionStore`), the membership is recorded in the fallback store. Otherwise the side-effect is left to the host via `Adapter.maybe_handle_activity/2` (e.g. a future Pins extension).

# `announce`

# `authorize_quote`

```elixir
@spec authorize_quote(%{
  :actor =&gt; ActivityPub.Actor.t(),
  :quote_post_ap_id =&gt; binary(),
  :quoted_object_ap_id =&gt; binary(),
  optional(atom()) =&gt; any()
}) :: {:ok, ActivityPub.Object.t()} | {:error, any()}
```

Generates a QuoteAuthorization stamp for an approved quote post.

# `block`

# `collection_owner_ap_id`

The ap_id of the actor who owns a collection `target`: from its `attributedTo` when embedded, from the stored collection object, or from our minted `{base}/collections/{type}/{uuid}` id, whose uuid is the owner's (for a singleton collection not yet materialised, e.g. keyPackages). Nil when none can be found.

# `create`

Generates and federates a Create activity via the data passed through `params`.

# `create_intransitive`

Create an Object that is also an Activity (i.e. do not wrap in a Create activity) 

# `delete`

# `flag`

# `follow`

Generates and federates a Follow activity.

Note: the follow should be reflected as a Follow on the host database side only after receiving an `Accept` activity in response (though you could register it as a Request if your app has that concept)

# `invite`

Generates and federates an `Invite` from `actor` to the actors in `to`, for `object` (eg. an `Event`).

`object` may be an `ActivityPub.Object`, a map with an `"id"`, or an id. It is stored by its id, and goes out as the object we hold (so an `Event` is inside the `Invite`, for an invitee whose server has not seen it yet). `cc`, `bcc` and `target` are optional: Mobilizon reads who is invited to a group from `target`.

# `join`

Generates and federates a `Join` of a group.

Like `follow/2`, the membership should be reflected on the host side only once the group answers with an `Accept`, unless the group declares that it admits anyone.

# `leave`

Generates and federates a `Leave` of a group.

# `like`

Record a Like

# `lock`

Closes a thread to further replies, as `Lock`.

Lemmy's shape, which Mbin, PieFed and NodeBB read: the locked POST as `object`, the moderator's reason in `summary`, and the community in `audience` when a moderator acts for one. An author closing their own thread needs no `audience` — the actor IS the object's `attributedTo`, which any receiver can verify.

Addressed like the object it closes, since the people who need to know a thread is shut are the ones who could see it.

# `move`

# `quote_authorization`

# `quote_authorization`

# `quote_request`

Generates and federates a QuoteRequest activity.

# `reject`

Generates and federates a Reject activity via the data passed through `params`.

# `remove`

Generates and federates a `Remove` activity removing `object` from the collection `target`.
See `add/2`.

# `resolve_collection`

Resolves a collection `target` (an `%Object{}`, ap_id, or map) to how its membership is handled: `{:store, collection}` for a lib-owned collection, `{:adapter, ap_id}` when an extension owns it, or `:unknown`.

# `tentative_accept`

Generates and federates a `TentativeAccept`, a provisional "yes" ("interested", "maybe") to what `object` is: an `Event` to answer for, or the id of the `Invite` being answered (as Hubzilla and Friendica have it).

Unlike `accept/2`, it records no state on the object answered: that may be a remote one we hold no activity for. `object` may be an `ActivityPub.Object`, a map with an `"id"`, or an id; only its id is sent. `to` is who it is addressed to (eg. the organiser alone), with `cc` and `bcc` optional.

# `unannounce`

Generates and federates an Undo of an Announce.

Limitations: the `Announce` is looked up by the `actor` given, so an `Undo` only ever takes back a boost of that actor (callers pass the verified actor of the `Undo`, never the one named inside it); only the latest of a repeated boost is deleted. When no `Announce` row is held, an incoming `Undo` (given as `incoming_activity` in `opts`) is still stored and handed to the adapter, since `ActivityPub.Pruner` deletes remote `Announce` rows while the host keeps the boost itself; a local unannounce with no `Announce` row is refused, as our own rows are never pruned.

# `unblock`

# `undelete`

Takes back the latest `Delete` of `object`, as `Undo{Delete}`: how Lemmy restores a deleted (archived) community, whose `deleted` flag nothing else clears.

# `undo`

Generates and federates an `Undo` of an activity its `actor` sent earlier (a `Join`, `TentativeAccept`, `Accept`, `Reject`...), via the data passed through `params`.

`object` is the activity undone, as an `ActivityPub.Object`, a map of its data, or its id (embedded when we hold it, else sent as the id). Unless `to` is given, the `Undo` goes to whoever the undone activity went to, with `cc` and `bcc` optional.

# `unflag`

Withdraws a report: an `Undo` of the stored `Flag`, from the actor who sent it and to whoever it went to, since only its sender may undo it.

# `unfollow`

Generates and federates an Unfollow activity.

Limitations: the `Follow` is looked up by the `actor` and `object` given, so an `Undo` only ever takes back a follow of that actor (callers pass the verified actor of the `Undo`, never the one named inside it). When the `Follow` row is not held, an incoming `Undo` (given as `incoming_activity` in `opts`) is still stored and handed to the adapter, since `ActivityPub.Pruner` deletes remote `Follow` rows while the host keeps the follow itself; a local unfollow of a follow with no row is not done (our own rows are never pruned) and returns the basic `Follow` data, as before.

# `unlike`

Generates and federates an Undo of a Like.

Limitations: the `Like` is looked up by the `actor` given, so an `Undo` only ever takes back a like of that actor (callers pass the verified actor of the `Undo`, never the one named inside it). When no `Like` row is held, an incoming `Undo` (given as `incoming_activity` in `opts`) is still stored and handed to the adapter, since `ActivityPub.Pruner` deletes remote `Like` rows while the host keeps the like itself; a local unlike with no `Like` row is refused, as our own rows are never pruned.

# `unlock`

Reopens a thread closed by `lock/2`, as `Undo{Lock}` — the same shape Lemmy uses to reverse one.

# `update`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
