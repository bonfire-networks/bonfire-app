# `Bonfire.Ghost.Sync.Members`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/sync/members.ex#L1)

Syncs Ghost members into Bonfire accounts + users + circle memberships.

Called from `Bonfire.Ghost.Workers.MemberWebhookWorker` with a verified Ghost member payload. The Ghost ID is the primary join key (persisted per person via `Bonfire.Ghost.Identities` — staff and member IDs on one row), with email as the fallback for identities provisioned before the link existed. An email change in Ghost therefore updates the existing account instead of forking a duplicate — and an email changed on the  Bonfire side is respected (the link is ID-based, and sync only follows Ghost's email while the local one still tracks it).

- `provision_from_ghost_member/1` — idempotent upsert. Creates the Account (credential-less: the member signs in by magic link) and the User (handle derived from the email local part, `_2`..`_9` suffix on collision) if missing, then reconciles their `ghost_tier:*` circle memberships.
- `reconcile_circles/2` — diffs the user's current `ghost_tier:*` circles against the tiers in the Ghost payload. Tiers that haven't been synced yet (no local `ghost_tier:<slug>` circle) are silently skipped — the next `Bonfire.Ghost.Sync.Tiers.sync_all/1` run picks them up.
- `remove_member/1` — called on `member.deleted`; removes the user from all `ghost_tier:*` circles. The Bonfire account/user is NOT deleted.

# `diff`

```elixir
@type diff() :: %{added: non_neg_integer(), removed: non_neg_integer()}
```

# `sync_summary`

```elixir
@type sync_summary() :: %{
  provisioned: non_neg_integer(),
  skipped: non_neg_integer(),
  errors: [{String.t() | nil, term()}]
}
```

# `claim_split_author`

Best-effort reconnection for identities that split BEFORE the identity link existed: called at sign-in when an active Ghost staff record has no identity link and no local account matches the email — reconnects the stranded Ghost-provisioned account instead of forking a fresh one.

Deliberately conservative, because a wrong match hands one person's account to another: it rewrites the account's login email and signs the claimant in. ALL of these must hold: the staff slug resolves to a local username, that user's account carries the Ghost-provisioned stash marker, it is the account's only profile, and the account is not a *member's* (a subscriber who picked a colliding handle must never be claimed — checked against the stashed provisioning kind, and for accounts stashed before that kind was recorded, by confirming their address is not a Ghost member's).

Anything else returns nil and normal provisioning applies. Legacy article-author accounts without a stash marker are only eligible when the staff slug matches the local username and that sole profile authored an object imported from the configured Ghost site. Pass `client:` to enable the ambiguous legacy-stash member check.

# `clear_status`

Forgets the stored backfill status (mainly for tests).

# `provision_from_ghost_member`

```elixir
@spec provision_from_ghost_member(map(), keyword()) ::
  {:ok, Bonfire.Data.Identity.User.t() | Bonfire.Data.Identity.Account.t()}
  | {:skip, :tier_not_allowed}
  | {:error, term()}
```

Provisions a local identity from a Ghost member payload.

By default (regular members) this creates the **Account only** (email +
passwordless credential) and does NOT derive a `@username` from the member's Stripe/Ghost real name, the member picks their own handle via Bonfire's own `/create-user` step (with the usual consent acknowledgements), and their `ghost_tier:*` circles are attached at that point (see the after-signup hook).
Returns `{:ok, account}`.

Pass `create_user: true` (used only by the article-AUTHOR path, `Bonfire.Ghost.EmbedHelper`) to eagerly create the Account **and** User (with a derived username + profile) and reconcile circles immediately, returning `{:ok, user}` — an author needs a full identity to be attributed as a poster.

If the account already has user(s) (e.g. a member re-logging in after creating their profile, or a webhook for an existing member), their tier circles are reconciled even on the account-only path.

Members who do not hold one of the tiers required by
`Bonfire.Ghost.TierGate` are refused with `{:skip, :tier_not_allowed}`: no account is created, and an existing one loses its `ghost_tier:*` circles but is kept. Staff bypass the gate (see `provision_from_ghost_staff/2`); pass `skip_tier_gate: true` to bypass it deliberately.

# `provision_from_ghost_staff`

```elixir
@spec provision_from_ghost_staff(map(), keyword()) ::
  {:ok, Bonfire.Data.Identity.User.t() | Bonfire.Data.Identity.Account.t()}
  | {:error, term()}
```

Provisions a local identity from a Ghost *staff* payload (owner/admin/editor/author/contributor) — same contract and options as `provision_from_ghost_member/2`.

This wrapper owns the staff invariant so call sites can't forget it: a staff payload has no `"tiers"` key, so circle reconciliation is skipped (`reconcile_tiers: false`) instead of coercing to "no tiers" (which would strip paid circles) or costing a futile Members-API lookup per staffer.

# `put_status`

Overwrites the backfill status, stamping the `:updated_at` heartbeat.

# `reconcile_circles`

```elixir
@spec reconcile_circles(Bonfire.Data.Identity.User.t(), map(), keyword()) ::
  {:ok, diff()}
```

Diffs the user's current `ghost_tier:*` circles against the tiers listed in the Ghost payload, leaving non-Ghost circles untouched.

Tier slugs without a local `ghost_tier:<slug>` circle are skipped and picked up after the next tier sync.

# `reconcile_on_signup`

`after_signup_hooks` callback — runs when ANY user finishes creating their profile.

For a Ghost-provisioned account (one that went through the account-only login flow, marked by the stashed `[:bonfire_ghost, :member]` setting), fetches the member's current tiers live from Ghost and attaches the matching `ghost_tier:*` circles to the freshly-created user. No-op (and no Ghost API call) for non-Ghost accounts.

# `remove_member`

```elixir
@spec remove_member(map()) :: {:ok, %{removed: non_neg_integer()}} | {:error, term()}
```

Handles `member.deleted` — removes the user from all `ghost_tier:*` circles.
The Bonfire Account and User(s) are preserved. Resolves the account by the
linked Ghost member ID first (so it still works after an email change on
either side), email as fallback.

# `stage_counts`

The displayable counters for one stage's summary (`:tiers`, `:members` or `:staff`).

Pure — the caller accumulates these into the status map and persists once, rather than each stage re-reading the shared cache to append itself (which, across the minutes-long staff pass, could lose the earlier stages and report them as "did not run").

    iex> Bonfire.Ghost.Sync.Members.stage_counts(%{created: 2, errors: nil})
    %{archived: 0, created: 2, errors: [], errors_count: 0, provisioned: 0, skipped: 0, unchanged: 0, updated: 0}

# `status`

Status of the last member/staff backfill, for the settings UI, or nil if none ran recently.

A map with `:state` (`:queued` | `:running` | `:done` | `:failed`), the `:stage` currently running (`:tiers` | `:staff` | `:members`), per-stage counters, a capped `:errors` list, and timestamps — including `:updated_at`, which is refreshed after every API page so a job that died mid-run can be told apart from one still working.

Without this, the backfill was entirely unobservable: the settings page said "started" and nothing else, so a stage that had not started looked identical to one that was still processing.

# `sync_all`

```elixir
@spec sync_all(keyword()) :: {:ok, sync_summary()} | {:error, term()}
```

Backfills all Ghost members into local Bonfire accounts/users and synced `ghost_tier:*` circles.

Upstream Ghost API failures return `{:error, reason}` so callers such as Oban can retry the whole backfill. Per-member provisioning failures are collected in the returned summary and do not stop later members from being processed.

Pass the Ghost tier payloads as `tiers:` (e.g. from `Tiers.sync_all/1`) so the
`ghost_tier:*` circles are resolved in one batch query for the whole run
instead of per member.

# `sync_all_staff`

```elixir
@spec sync_all_staff(keyword()) :: {:ok, sync_summary()} | {:error, term()}
```

Backfills Ghost *staff* users (owner/admin/editor/author/contributor) into local Bonfire accounts.

Staff are not members: they never arrive via `member.*` webhooks (Ghost has no staff webhook events at all) and are invisible to `sync_all/1`'s member pages, so without this pass existing staff could only get an account by attempting the gated login. Account-only, like the member backfill — staff pick their own handle via `/create-user` — and via `provision_from_ghost_staff/2`, so tier reconciliation is skipped. Staff suspended in Ghost (status `inactive`) are excluded; `locked` staff are NOT — that status only means they were imported and never set a Ghost password, which describes almost every bulk-imported contributor.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
