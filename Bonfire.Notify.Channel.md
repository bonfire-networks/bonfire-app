# `Bonfire.Notify.Channel`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/channel.ex#L1)

What a delivery channel has to be able to do, and which ones this instance has.

A channel knows three things nobody else should: where a person can be reached on it, how to put a notification's content on the wire, and what to make of the answer. Everything upstream of that (who is notified, whether they want it, what it says) is the same for every channel, which is what keeps adding one a config entry rather than a new branch in the fan-out.

The registry is a keyword list in config, in display order, so a channel an instance hasn't configured simply isn't in `configured/0` and the fan-out writes no jobs for it.

# `content`

```elixir
@type content() :: map() | binary()
```

What to say: the fields to deliver, or a payload that was serialised already

# `result`

```elixir
@type result() ::
  :ok | {:error, term()} | {:cancel, term()} | {:snooze, pos_integer()}
```

What one delivery attempt means for the job that made it

# `target`

```elixir
@type target() :: struct()
```

A device or address to deliver to, as the channel's own row

# `configured?`

```elixir
@callback configured?() :: boolean()
```

Whether this instance can send on this channel at all (keys present, adapter loaded).

# `deliver`

```elixir
@callback deliver(target(), content(), keyword()) :: result()
```

Puts one notification's content on the wire and says what the job should do next.

Recording what happened to the target row (success, inactive, last error) belongs here too, since
the shape of that row is the channel's own.

Content is the fields to deliver (title, body, icon, url, tag, verb, activity id), or an already-serialised payload from the older batch path.

# `immediate?`
*optional* 

```elixir
@callback immediate?() :: boolean()
```

Whether to deliver there and then rather than queue a job per target.

For a channel where late is worthless and there is nothing to retry, like showing a notification to whoever is connected (`Bonfire.Notify.Live`). Defaults to false.

# `target`

```elixir
@callback target(binary(), binary()) :: {:ok, target()} | {:error, :inactive}
```

Re-reads one target at delivery time, scoped to the person it was meant for.

Scoped rather than by id alone, because an endpoint can rotate or move to another account on a shared browser between fan-out and delivery, and delivering to whoever holds it now would send someone else's notification. Not found means don't deliver, so this doubles as the inactive check.

# `targets`

```elixir
@callback targets([binary()], atom() | nil) :: [%{user_id: binary(), target_id: binary()}]
```

Where these people can be reached on this channel for this kind of notification, as
`[%{user_id:, target_id:}]`.

Takes the whole batch and answers in one query: the fan-out asks once per channel however many
recipients an activity has.

The verb comes in because a target can carry switches of its own, which only it knows the shape of: a client that asked not to be told about this kind, or a subscription set not to be pushed to at all. Those can only narrow what the person's settings already allow, and a target that says nothing is left alone rather than given a default.

# `adapter`

The adapter for a channel key, or an error for one this instance doesn't declare.

# `configured`

The channels this instance can actually send on, as `[{key, module}]` in declared order.

Used by the fan-out to decide which targets exist, and by the preferences UI to decide which columns to show, so a channel is switched on in exactly one place.

# `immediate?`

Whether this channel's adapter delivers immediately (`c:immediate?/0`), false for one that doesn't say.

# `payload_json`

The bytes to send to one target, as the shape whatever is listening there can read.

Chosen per target rather than per notification, which is why a delivery job carries the assembled content and not finished bytes: one activity can reach a client of ours and a Mastodon client, and those read different shapes. Assembling still happens once (the expensive part is loading and describing the activity); encoding is cheap and happens here, at the wire, where the target is in hand.

A Mastodon subscription's payload is Mastodon's to define, so it is built by `Bonfire.Notify.API.MastoPushAdapter`, which is also the only module that may answer whether a target is one. Anything else gets the shape our own service worker and native app read.

Answers `{:error, reason}` when a target needs a shape we cannot build for it, which a delivery must treat as nothing to send rather than falling back: our shape delivered to a Mastodon client is bytes it cannot read.

# `push_payload`

The payload both push transports take, as a map, built from a notification's content.

One shape rather than one per channel: a web push ends at the service worker and a native push at the OS notification centre, and both read the same keys. It stays a map until an adapter hands bytes to its transport, so serialising happens once, at the wire, rather than in whichever module happened to own the formatter.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
