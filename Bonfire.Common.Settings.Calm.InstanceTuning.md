# `Bonfire.Common.Settings.Calm.InstanceTuning`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/instance_tuning.ex#L1)

Admin-tunable instance performance settings, as a `Bonfire.Common.Settings.Calm` consumer (plan: postgres-ops-tuning.md › C2) — currently the **Postgres layer**: reload-safe server settings applied live via a whitelisted `ALTER SYSTEM SET` + `pg_reload_conf()` applier.

The tunables live in a config **knob registry** (`:knob_registry`) with per-knob metadata: `layer:`, `context:` (`:user`/`:sighup` apply on reload; `:postmaster` persists but needs a DB restart — surfaced, never auto-restarted), `type:` (`:int` | `:bool` | `:real`), `bounds:` (ints clamp into them), `tiers:` (an ordered ladder powering the `{:step, n}` transform — how "work_mem one tier up" works). Presets and Level-2 override toggles are transforms over the BOOT BASELINE (a `pg_settings` snapshot taken on first use, after each applier has cleared its own previous writes via `reset_managed/1` so what's read is the deploy's config and not the last run's output, so boot config stays the single source of truth; presets only express intent on top, and re-applying the same preset on every boot lands on the same value).

`apply_current/0` computes the effective values and hands the applier only the DIFF vs what was last applied (initially the baseline), so unchanged knobs are never re-set. The applier is swappable via config `:applier` (tests use a mock; the default is `Bonfire.Common.Settings.Calm.InstanceTuning.PostgresApplier`).

Values are typed, clamped and whitelisted — raw admin input is NEVER interpolated into SQL.

# `appliers`

The live applier module per layer (config `:appliers`; swappable for tests/managed DBs).

# `apply_current`

Apply the current effective values: compute the diff vs what was last applied (initially the
baseline) and hand ONLY the changed knobs to each LAYER's applier. Returns `{:ok, changes}`.
Called from the `Bonfire.Common.Settings` save hook after any preset/override/knob change.

# `cards`

Per-preset UI metadata.

# `current_knobs`

Sparse Level-3 knob values.

# `current_overrides`

Which Level-2 toggles are on.

# `current_preset`

The currently-selected preset.

# `effective`

Effective knob values: preset transforms over the baseline → toggled override bundles → sparse
knob values (most specific wins).

# `effective_for_preset`

A preset's values over the current baseline (preview / delta display).

# `knob_spec`

A single knob's registry entry.

# `pending_restart`

Knobs persisted but awaiting a DB restart (surfaced as a badge in the UI, never auto-restarted).

# `postgres_layer_supported?`

Whether the Postgres layer can be tuned: YugabyteDB doesn't support the `ALTER SYSTEM` it relies on.

# `preset_names`

The available preset names, in UI order.

# `put_baseline`

Set the boot baseline (called at boot with the pg_settings snapshot; also the test seam).

# `registry`

The knob registry: `knob => [layer:, context:, type:, bounds:, tiers:, ...]` (config `:knob_registry`).

# `reset_baseline`

Forget the baseline and last-applied snapshots (tests).

# `reset_to_defaults`

Drop the admin's saved intent and put every managed knob back to what the deploy configures.

Deleting the settings is not enough on its own: `ALTER SYSTEM` writes outlive the app, so the knobs would keep their last applied values. Re-deriving the baseline is what clears them, since `PostgresApplier.reset_managed/1` runs on the way (see `baseline/0`).

# `resolve_value`

Resolve a stored Level-3 value into the applied value: relative knobs store a percent of the
CURRENT baseline (recomputable after resizes); everything else is stored absolute.

# `toggle_groups`

Level-2 override toggle definitions.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
