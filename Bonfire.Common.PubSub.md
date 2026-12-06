# `Bonfire.Common.PubSub`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/pubsub/pubsub.ex#L1)

Pub/sub helpers for subscribing and broadcasting to topics

# `broadcast`

Broadcast some data for realtime updates, for example to a feed or thread

# `broadcast_with_telemetry`
*macro* 

Broadcast while attaching telemetry info. The receiving module must `use Bonfire.Common.PubSub` to correctly unwrap the Event

# `broadcast_with_telemetry`

# `current_function`

# `subscribe`

Subscribe to something for realtime updates, like a feed or thread.

It is recommended to use `subscribe_once/2` instead, so that a view does not subscribe again and receive the same broadcast twice.

# `subscribe_once`

Like `subscribe/2`, but once per process: a repeat call for the same topic (eg. from a component's next update) does nothing, so the process never gets the same broadcast twice.

# `unsubscribe`

Stop receiving what is broadcast to a topic, for a subscription this process no longer needs.

Takes no socket, unlike `subscribe/2`: a subscription belongs to the process, so there is nothing to check before dropping it, and dropping one that was never taken is not an error.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
