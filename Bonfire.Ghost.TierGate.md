# `Bonfire.Ghost.TierGate`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/tier_gate.ex#L1)

The single decision point for "may this Ghost member get a login-capable Bonfire account?"

The instance admin picks the required tiers on `/ghost/settings` ("Membership
tiers" → one toggle per tier), which writes `[:bonfire_ghost, :required_tier,
<slug>]` at instance scope. **No tier toggled on means the gate is off** and any
Ghost member is allowed — that is the documented default, not a bug.

This module exists because the gate used to live only in
`Bonfire.Ghost.LoginEmailProvider`, which is consulted *only for emails with no
local account* (`ForgotPasswordController.maybe_run_login_email_providers/1`).
Every other provisioning path — the `member.added`/`member.edited` webhooks and
the "Sync members" backfill — created accounts without asking, so a free member
who signed up on Ghost got an account, and their next login found that account
and never reached the gate. The gate is therefore enforced in
`Bonfire.Ghost.Sync.Members.provision_from_ghost_member/2` itself, so a new call
site cannot forget it.

Ghost *staff* are exempt: they are a separate Ghost entity with no tiers at all
(see `Bonfire.Ghost.Sync.Members.provision_from_ghost_staff/2`, which owns that
exemption).

# `allowed?`

```elixir
@spec allowed?(map(), keyword()) :: boolean()
```

Does this Ghost member payload satisfy the required tiers?

Pass `client:` to reuse an already-built Admin API client (the backfill does).

Fails **closed**: a payload we cannot resolve tiers for is refused rather than
waved through, since being wrong in the other direction hands out accounts.

# `enabled?`

```elixir
@spec enabled?() :: boolean()
```

Is the gate switched on at all (i.e. is at least one tier required)?

# `required_slugs`

```elixir
@spec required_slugs() :: [String.t()]
```

The tier slugs an admin has marked as required. `[]` means the gate is off.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
