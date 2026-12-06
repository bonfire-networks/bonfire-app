# `ActivityPub.Federator.APPublisher`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/ap_publisher.ex#L3)

# `gather_webfinger_links`

# `get_external_followers_except`

The remote followers of a local `actor` we may federate to, leaving out those whose pointer id is in `addressed_pointer_ids`.

# `is_representable?`

# `maybe_federate_to_search_index`

If you put the URL of the shared inbox of an ActivityPub instance in the following env variable, all public content will be pushed there via AP federation for search indexing purposes: PUSH_ALL_PUBLIC_CONTENT_TO_INSTANCE
#TODO: move to adapter

# `maybe_use_sharedinbox`

An actor's shared inbox when it has one, else its own.

# `prepare_publish_params`

Builds the list of per-inbox params (including the JSON payload) that would be passed to `publish_one/1` or enqueued for async delivery.

An `Announce` of somebody else's activity (a group relaying it) carries that activity as it reached us, when it is stored with its original (`data_received`, kept when its proof or LD signature held), in place of the copy we normalised, so the author's proof or signature still verifies for whoever receives it.

# `publish`

Publish/federate activity (or usually enqueue for publication) to all desired actors/instances.

# `publish_one`

Publish a single message to a peer.  Takes a struct with the following parameters set:

* `inbox`: the inbox to publish to
* `json`: the JSON message body representing the ActivityPub message
* `actor`: the actor which is signing the message
* `id`: the ActivityStreams URI of the message

# `publish_one_unsigned`

# `retryable_status?`

Whether a delivery that got this status is worth attempting again.

A 4xx is the receiver saying THIS PAYLOAD is wrong, and identical bytes get refused identically, so it is discarded rather than retried. The exceptions describe the moment rather than the document: 408, where the server could not take the request in time, and 429, where it is shedding load.

This is not academic since the group relay, which sends both announce shapes so that receivers understanding either can file it: Lemmy answers the shape it cannot parse with a 400 every single time.

# `too_stale?`

Whether a delivery has been waiting long enough that making it would be worse than dropping it.

Riding the backoff curve costs a job nothing, since each snooze raises `max_attempts`, so nothing else ever stops a delivery to a host that stays down. Staleness is what should: by the time an activity is days late the post may have been edited or deleted and the `Follow` revoked, and nothing guarantees the `Delete` queued behind it arrives afterwards.

⚠️ Reaching this must CANCEL rather than error. A delivery that has been snoozing for days has as many attempts banked as it has snoozes, so an error here would retry it that many times against a host we have just decided is not worth delivering to.

`queued_at` comes from the Oban job's `inserted_at`, which `PublisherWorker` passes down: the publisher cannot see the job. A delivery made outside a job carries none, and is never too old.

# `unreachable_status?`

Whether this status counts towards giving up on the host.

`Instances` treats the flag as a clock rather than a block: it changes nothing until the host has failed continuously past `federation_reachability_timeout_days`, and any success in either direction clears it. So the question each status answers is "if this were all we ever got for that long, should we stop trying?"

A host that answers is reachable, whatever it answered, which leaves three cases that count. 408, where the server says it could not take the request in time, is a timeout it happened to report. 502, 503 and 504 come from the gateway in front of an application that is not answering, which is the same condition as no answer at all.

**A plain 500 does NOT count**, and the distinction is worth keeping: that is their application erroring on our document, which says nothing about the host being there, and a genuinely dead instance answers with a refused connection rather than a 500.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
