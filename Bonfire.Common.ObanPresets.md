# `Bonfire.Common.ObanPresets`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/oban_presets.ex#L1)

Runtime, admin-switchable throughput presets for the Oban background queues (#1638).

Federation/import/etc. run as Oban background jobs; on small/shared servers a burst can saturate the Ecto pool. An instance admin picks a preset and the effective limits are applied **live** via `Oban.scale_queue/2` (no restart) and are how Oban **boots** (see `start_oban/1`, wired from `Bonfire.Application.maybe_oban/1`).

Built on `Bonfire.Common.Settings.Calm` (the shared calm-empowerment engine, this module was its first consumer and keeps its original config namespace + settings keys). Effective limits = preset base → prioritised groups → per-queue overrides:
- **Preset** (`[ObanPresets, :preset]`): `:default` = the env-configured baseline; `:custom` = overrides-only; every other preset (e.g. `:eco`, `:turbo`) scales the baseline by its config `:multipliers` factor, applied to **all** managed queues.
- **Prioritised groups** (`:prioritised_groups`): toggling a config-defined `:groups` group runs its queues at the `:turbo` (2×) level on top of the preset.
- **Per-queue overrides** (`:queues`): a sparse `%{queue => limit}` map (the "Custom" / advanced layer).

# `apply_current`

Apply the current effective limits (preset + overrides) live to all running Oban instances.
Called from the `Bonfire.Common.Settings` save hook after the preset/overrides change.

# `apply_limits`

# `apply_preset`

Apply the given preset (live) to all running Oban instances.

# `cards`

Per-preset UI metadata (`name`, `icon`, `description`) as a keyword list (config `:cards`).

# `current_overrides`

Sparse per-queue overrides currently configured (from the instance setting / Config).

# `current_preset`

The currently-configured preset (from the instance setting / Config), default `:default`.

# `current_priorities`

Which groups are currently prioritised, as `group => boolean` (from the instance setting).

# `effective_limits`

Effective per-queue limits: the preset base, then any **prioritised groups** bumped to the `turbo`
(2×) level, then the sparse per-queue overrides (most specific wins).

# `federation_queues`

The federation subset of the managed queues — used only to group the quick overrides in the UI.
Read from the `:federation` group of config `:queue_type_groups` (see `queue_group/1`), else derived from queue names (`federator_*`, `remote_fetcher`, `remote_media`).

# `group_queues`

The queues belonging to a group.

# `limits_for`

Base per-queue limits for a named preset, before per-queue overrides. `:default` = the env-configured
baseline (`baseline/0`), `:custom` = nil (overrides-only); every other preset scales the baseline by
its `multipliers/0` factor (min 1), e.g. `:eco` = half, `:turbo` = double.

# `managed_queues`

All Oban queues the presets manage. Defaults to **every** queue in the Oban config (so it stays
in sync), overridable via config `:managed_queues`.

# `max_queue_limit`

Ceiling for any single queue's concurrency, defaulting to the Ecto pool size (config
`:max_queue_limit`).

A running job holds a DB connection for its whole duration, so concurrency above the pool buys no  throughput: the extra workers just queue for a checkout and time out. 

Oban has no aggregate cap of its own, limits are per queue and the total is simply their sum, so the bound has to live here.

# `merge_into_config`

Merge the effective federation limits into an Oban config's `:queues` (pure; used by `start_oban/1`).

# `multipliers`

Preset name => env multiplier, as a keyword list (config `:multipliers`).

# `oversubscribed`

`{total, pool_size}` when the effective limits add up to more concurrency than the DB pool can serve, otherwise `nil`. Clamping each queue individually still lets N queues oversubscribe together, so this is the check that catches it. For the admin UI to warn on.

# `preset_names`

The available preset names, in UI order (config `:preset_names`).

# `prioritised_queues`

All queues in the currently-prioritised groups.

# `queue_group`

The queues of a named group (`:federation`, `:import`, as a name or a string) from config `:queue_type_groups`, set next to the Oban `queues:` list, or nil for a group that is not configured. The throughput UI and the Federation Status tabs both group queues by it.

# `queue_groups`

Named federation queue groups for the Layer-2 "prioritise" toggles (config `:groups`),
as `group => [name:, description:, queues:]`.

# `reset_to_defaults`

Drop the admin's saved throughput intent and put every managed queue back to its env-configured
limit, live.

# `start_oban`

Lazy boot entrypoint for the Oban child (called by the supervisor when starting Oban, *after*
instance settings are loaded into Config) — merges the effective preset limits into the queue
config and starts Oban.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
