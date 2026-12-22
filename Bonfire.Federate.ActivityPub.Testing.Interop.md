# `Bonfire.Federate.ActivityPub.Testing.Interop`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/testing/interop.ex#L3)

Dev/test toolkit for probing federation interop against REAL remote instances, and recording what happens as fixtures.

Built for the group-federation interop passes (see the public group federation plan), but nothing here is group-specific, it can work for any remote actor.

Anything that can assert on its own belongs in a `live_federation` test calling these helpers (see `group_interop_live_test.exs`), use IEx for the steps that need a human on the remote side, or for exploration.

## Usage

Run a tunnelled dev instance so remotes can fetch back and verify our signatures:

    just dev-federate-tunnel
    # then in the IEx session:

    alias Bonfire.Federate.ActivityPub.Testing.Interop, as: I

    me = I.local_user("myusername")
    {:ok, community} = I.fetch("!technology@lemmy.world")
    I.follow("!technology@lemmy.world", as: me)
    # ... wait for their fan-out to arrive ...
    I.incoming(from: "lemmy.world")
    I.promote("captured/lemmy.world/Group-1.json", "lemmy/group_actor.json")

Or run a whole scripted flow and get a report:

    I.Groups.group_flow("!lemmyworldtest@lemmy.world", as: me, wait: 120)

## What is real vs what needs the capture hooks

`incoming/1` reads the `ap_object` table, so it sees activities we successfully INGESTED, as it cannot show payloads we rejected or failed to parse, and stored data is post-normalisation. For verbatim wire capture (including rejects, and including documents we FETCHED rather than received), run with `AP_CAPTURE_JSON=your/directory` which registers `capture/2` as the activity_pub lib's `:document_observer`.

# `addressed_to?`

Whether an activity (or its embedded object) is ADDRESSED to `ap_id`, in `audience`, `to` or `cc`.

How a post reaches a group: nothing in `object` names the group, so `references?/2` cannot see it. Implementations disagree about which of the three fields carries it and whether it sits on the activity or the object, so all six places count.

# `as_user!`

# `await`

Calls `fun` until it gives something other than `nil`, `false` or `[]`, and gives that; or `nil` once `seconds:` (default 60) have passed. `every:` is the ms between calls (default 5000). To poll a remote server, use `await_remote/2`.

    Interop.await(fn -> reply_in_context?(api, status_id, reply_ap_id) end, seconds: 600)

# `await_incoming`

Polls until an INGESTED incoming activity matches, or the timeout passes. Returns the `ActivityPub.Object` or nil.

Filters: `type:` (eg. "Accept"), `from:` (actor ap_id), `about:` (an ap_id the activity's object references, at any nesting, or a list of ap_ids, any of which counts, eg. a Follow and its re-sends), `audience:` (an ap_id it is addressed to, in `audience`/`to`/`cc`). Opts: `seconds:` (default 90), `every:` ms between polls.

    Interop.await_incoming(type: "Accept", from: group.ap_id)
    Interop.await_incoming([type: "Announce", from: group.ap_id, about: post_ap_id], seconds: 180)
    Interop.await_incoming([type: "Create", audience: group.ap_id], seconds: 300)

# `await_pointer`

Polls until an ingested object has a LOCAL pointer, or the timeout passes. Returns the pointer id or nil.

Storing the AP object and creating the Bonfire object are not the same step: the inbox stores and queues, and the local object appears when that job runs. So a live test that checks for a pointer the moment the activity lands is asking a question the server has not been given time to answer, and will report a bug that is not there.

# `await_remote`

`await/2` for a `fun` that asks a remote server: it is called every 10 seconds unless `every:` says otherwise. For what only reads our own database, use `await/2`, `await_incoming/2` or `await_pointer/2`.

# `capture`

A `:document_observer` for the activity_pub lib: writes every document a remote sends us to disk EXACTLY as it arrived, one file per document, under `fixtures_path()/captured/<host>/<Type>-<n>.json`. Captures land beside the curated fixtures, so promoting one with `save_fixture/2` is a copy.

Covers BOTH ways a document arrives, activities pushed to our inbox and actors/objects/collections we fetched, since both are wire-format JSON and both get normalised away downstream. The `context` records which, along with the signature and user-agent (inbox) or the URL and status (fetch), since which implementation sent it, and how it signed, is usually the thing being investigated.

Wired up in `Bonfire.Federate.ActivityPub.RuntimeConfig` whenever `AP_CAPTURE_JSON` is set.

This is the only way to obtain honest interop fixtures. `incoming/1`, `ap_object.data` and `actor.data` are all post-transformer, so a test built from them asserts that we produce what we produced, and they hold nothing at all for the documents we rejected, which are exactly the interesting ones. Fixtures have to be the wire bytes, including the fields we don't understand yet.

# `deliveries`

What remotes made of what we SENT: every captured delivery, with the receiver's status and body.

The outgoing counterpart to `incoming/1`, and the only way to answer "does that implementation accept this shape". A delivery leaves NO trace in `ap_object`, so a 202 and a 400 are equally invisible there; only the `:delivery` observer sees the answer. Needs `AP_CAPTURE_JSON` set, like every other capture.

    I.deliveries()
    I.deliveries(to: "lemmy.world")
    I.deliveries(rejected: true)

# `fetch`

Resolves and fetches a remote actor, accepting any of the group-reference syntaxes in the wild: `!group@host` (threadiverse), `@group@host` / `group@host` (microblog), `&group@host` (Bonfire), or a plain URI.

Returns the `ActivityPub.Actor`. Its `.data` is NORMALISED, not what the remote sent, so don't fixture it, run with `AP_CAPTURE_JSON` and `promote/2` the captured document instead.

# `fixtures_path`

Where captures and fixtures are written: `AP_CAPTURE_JSON` if set, else this extension's fixture tree.

# `follow`

Follows a remote actor as a local user: `follow("!technology@lemmy.world", as: me)`.

For group actors this is also the join flow — watch for their `Accept` (and any subsequent fan-out) with `await_incoming/2`.

# `incoming`

Lists recently INGESTED remote activities, newest first — `incoming(from: "lemmy.world", limit: 20)`.

Only shows what we successfully stored; use the `AP_CAPTURE_JSON` hook to also see payloads we rejected.

# `local_user`

Looks up a local user to act as (by username), so probes can be run as a real actor.

# `log_requests`

Prints one line for every HTTP request our instance answers (`<- IN`) and every request it sends (`-> OUT`): method, URL, status, time, and the ActivityPub `type` and `actor` of a POSTed body. A refused inbox delivery shows as its status (eg. 401, 403), since the line is printed when the response is sent.

For live runs: test config switches the logger backends off, and the tunnelled server's request processes are not test processes, so nothing they log is shown. This prints with `IO.puts`, as the live tests do. It listens to the telemetry events Phoenix (`[:phoenix, :endpoint, :stop]`) and the activity_pub HTTP client (`[:tesla, :request, :stop]`) already emit. Attaching again is a no-op.

# `normalise_handle`

Strips any of the `!`/`@`/`&`/`+` group-reference prefixes, leaving a URI or `name@host`.

# `outgoing`

The newest activity WE made since `since` that matches the filters (the same ones as `await_incoming/2`), or nil: what our instance sends, as it was made, eg. to check a `Follow` references its object by id.

    Interop.outgoing([type: "Follow", about: actor.ap_id], since)

# `outgoing_json`

Returns the AP JSON we prepared for a local object or activity (nil until federation has prepared it).

# `post_to`

Publishes a post from a local user addressed to a remote actor (eg. a group), so we can observe what the remote does with it.

Delivers for real — point it at a remote you control (or a second dev instance) unless you mean to post publicly. Prints the prepared outgoing JSON.

# `promote`

Promotes a capture into the curated (committed) fixture tree: `promote("captured/lemmy.world/Announce-3.json", "lemmy/announce_create_page.json")`.

Captures are keyed by host and arrival order, which is right for a research dump and wrong for a fixture a test names. Promoting unwraps the `document` from its capture envelope, so the fixture is exactly the bytes the remote sent.

# `references?`

Whether an activity object references `ap_id` — as a bare id, an embedded object, or a wrapped activity (1b12 `Announce{Create{…}}`).

# `save_fixture`

Writes a map as a pretty-printed fixture under `fixtures_path()`.

Prefer `promote/2`: passing `actor.data` or `object.data` here records the POST-transformer form, which makes any test built on it assert that we produce what we produced.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
