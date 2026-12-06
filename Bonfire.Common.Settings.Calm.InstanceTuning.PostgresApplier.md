# `Bonfire.Common.Settings.Calm.InstanceTuning.PostgresApplier`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/instance_tuning.ex#L408)

The Postgres side of `Bonfire.Common.Settings.Calm.InstanceTuning`: applies knob changes via `ALTER SYSTEM SET` + `pg_reload_conf()` (reload-safe for `user`/`sighup`-context params; `postmaster` ones persist and show up in `pending_restart/0`).

Statements are built ONLY from registry-whitelisted knob names and typed, validated values. Raw input never reaches SQL. Feature-detected: requires the DB user to be able to `ALTER SYSTEM` (true on the recipe's bundled Postgres; managed DBs get a read-only UI).

# `apply_changes`

Apply the changed knobs: one whitelisted ALTER SYSTEM per knob, then a single reload.

# `available?`

Whether this DB connection can ALTER SYSTEM (superuser).

# `build_statement`

Build the ALTER SYSTEM statement for one knob — pure and safe by construction: the knob must
be in the registry (whitelist) and the value must round-trip the knob's type (typed literal,
no string interpolation of raw input). Registry units become pg unit-suffixed literals
(`work_mem = '64MB'`); sentinel values (<= 0) are emitted bare (`'-1MB'` would be invalid).

# `pending_restart`

Params persisted via ALTER SYSTEM that need a DB restart to take effect.

# `read_baseline`

Read the current pg_settings values for the registry's postgres-layer knobs (the boot baseline),
converted from each GUC's native unit (pg_settings.unit — kB, 8kB, ms, s, min, B...) into the
registry's HUMAN unit (e.g. work_mem in MB), so every number the admin sees is sensible.

# `reset_managed`

Clear this layer's own previous writes, so the baseline read that follows reports what the  DEPLOY configured (command line, then postgresql.conf, then the compiled default) rather than
the last run's output.

`ALTER SYSTEM` persists in postgresql.auto.conf and Postgres loads that at startup, so without this a `{:scale, 2.0}` preset scales a number that already includes the previous boot's scaling, and every restart ratchets the knob up until it hits its bound.

Note this claims ownership of the registry's knobs: a value set on one of them directly (a `psql` session, say) is cleared on the next boot too. Anything outside the registry is untouched.

Only registry-whitelisted names reach the statement, as in `build_statement/3`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
