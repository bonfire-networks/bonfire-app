# `Bonfire.UI.Console.Gate`
[🔗](https://github.com/bonfire-networks/bonfire_ui_console/blob/main/lib/gate.ex#L1)

Decides whether this instance is armed for console access, and until when.

The whole configuration is a single env var, `BONFIRE_CONSOLE_TOKEN`, holding a **time-ordered UID whose embedded 48-bit millisecond timestamp is the expiry**. It is simultaneously the expiry declaration and the bearer secret the grantee presents. Either UID encoding works, since both carry that field and ample randomness: a UUIDv7 (mint one at <https://uuidv7.org/> for the date access should end) or a ULID. UUID versions with no timestamp, such as v4, are refused.

Enabling a token requires editing the environment and restarting, which needs deploy access.

This module is itself purged when the grant lapses (see `Bonfire.UI.Console.PurgeWorker`), so a disarmed instance has no code left that knows what the token is for, let alone how to match one.

Every refusal logs its specific reason here, which is what callers rely on: they deliberately expose a single indistinguishable response to the client (see `Bonfire.UI.Console.ConsoleLive`), so the server log is the only place the reason exists.

# `armed?`

Whether a valid, unexpired token is configured.

# `authorised?`

Whether `presented` is the configured token and the window is still open.

Compared in constant time, so a wrong token leaks nothing through timing.

# `expires_at`

When the configured grant expires, or `nil` if not armed.

# `purge_targets`

The modules deleted and purged when the grant lapses, or was never valid.

Includes this module: once the grant lapses nothing should be left that can read the token or
match one against it, and the environment — not this module — is where the secret actually lives,
so nothing is lost by removing the only code that knows to look there.

Deliberately excludes `Bonfire.UI.Console.ConsoleLive`, since routes are compiled into the
router, so purging never removes one: a purged routed module would still be matched, then called,
raising `undef` → a 500. That breaks the identical-response property *and* announces that a
console exists here. It survives so it can return the same refusal itself.

Also excludes `Bonfire.UI.Console.PurgeWorker`, which carries out the purge and so cannot be one
of its victims.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
