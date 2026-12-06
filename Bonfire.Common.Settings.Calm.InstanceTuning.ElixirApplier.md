# `Bonfire.Common.Settings.Calm.InstanceTuning.ElixirApplier`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/instance_tuning.ex#L292)

The Elixir/app side of `Bonfire.Common.Settings.Calm.InstanceTuning`: applies runtime-mutable app knobs (log levels via `Logger.configure/1`, EctoSparkles query-logging settings via app env — both read at call time, so changes are live).

Each knob has an explicit clause (whitelist by construction); anything else is ignored with a warning.

# `apply_changes`

# `pending_restart`

# `read_baseline`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
