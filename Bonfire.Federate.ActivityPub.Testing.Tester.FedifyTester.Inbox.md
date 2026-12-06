# `Bonfire.Federate.ActivityPub.Testing.Tester.FedifyTester.Inbox`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/testing/tester/fedify_tester/inbox.ex#L3)

Fedify's ephemeral inbox (`fedify inbox`), following an actor of ours: owns the program's port, keeps all it prints, and answers whether it has said something yet. Start it with `start_supervised`, so it stops (and the program with it) when the test ends.

It is tunnelled (no `-T`), as Fedify refuses private addresses and `fedify inbox` has no option to allow them; and with `-d`, its debug log (lookups, what it sends, how it checks what it receives), for a failure message.

It counts as started once its server is up, before it has followed: a caller waits for its `Follow` to reach us, counting what arrives from before it starts this.

# `actor`

Its actor's URI.

# `await`

Whether it says `text` within `seconds` (or has already).

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `output`

All it has printed so far.

# `start_link`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
