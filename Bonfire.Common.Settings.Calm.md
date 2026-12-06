# `Bonfire.Common.Settings.Calm`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/calm.ex#L1)

The engine behind Bonfire's *calm empowerment* settings pattern: admin-facing tuning surfaces built as three layers of progressive disclosure, all reducing onto the same set of knobs —

1. **Preset cards** (Level 1): one choice among a few outcome-named presets. `:default` is always the boot/env-configured baseline and `:custom` means "overrides only"; every other preset is a *transform over the baseline*, never a frozen value set — so correctly-sized boot config stays the single source of truth and presets only express intent on top.
2. **Curated override toggles** (Level 2): outcome-named toggles that each bump a small bundle of knobs, composing ON TOP of the preset without changing it.
3. **Advanced knob values** (Level 3): a sparse `%{knob => value}` map, most specific wins. Editing any knob flips the preset to `:custom` (declaratively, via the UI's hidden inputs — see `Bonfire.UI.Common` settings components).

Effective values = preset base → toggled bundles → sparse knob values.

Consumers (e.g. `Bonfire.Common.ObanPresets`) implement the small behaviour below and keep their own config namespace (`config :bonfire_common, MyConsumer, preset_names: ..., multipliers: ..., cards: ..., groups: ...`) and Settings keys, so existing stored settings keep working. All state is read through `Bonfire.Common.Config` (i.e. instance Settings once loaded), and every read normalizes: unknown presets fall back to `:default`, unknown knobs/toggles are dropped, values go through the consumer's `normalize_value/2`.

## Transforms

Preset and toggle values are expressed as transforms over the baseline value of each knob:

- `:baseline` — the boot/env value, unchanged
- `{:scale, factor}` — numeric scaling (default impl clamps to min 1 via `max(1, trunc(value * factor))`; override `transform/3` for knobs with other units/bounds)
- `{:set, value}` — a literal value
- `{:preset_level, preset}` — this knob at another preset's level (how "prioritise this group = run it at turbo" works)

# `knob`

```elixir
@type knob() :: atom()
```

A tunable's name (for Oban: a queue name)

# `transform`

```elixir
@type transform() ::
  :baseline | {:scale, number()} | {:set, term()} | {:preset_level, atom()}
```

# `baseline`

```elixir
@callback baseline() :: %{required(knob()) =&gt; term()}
```

The boot/env-configured value per knob — the `:default` preset IS this.

# `knobs`

```elixir
@callback knobs() :: [knob()]
```

The Level-3 knob names this consumer manages.

# `normalize_value`

```elixir
@callback normalize_value(knob(), term()) :: term() | nil
```

Validate/coerce a stored or form-submitted value for a knob; nil drops it.

# `preset_transforms`
*optional* 

```elixir
@callback preset_transforms(preset :: atom()) :: [{knob(), transform()}] | nil
```

Per-knob transforms for a preset (optional — for consumers whose presets aren't uniform multipliers); nil = baseline.

# `resolve_value`
*optional* 

```elixir
@callback resolve_value(knob(), stored :: term()) :: term()
```

Resolve a STORED Level-3 value into the applied value (optional), for consumers that store
relative intent (e.g. a percent-of-baseline) instead of absolute numbers, so stored settings
stay meaningful when the underlying resources/baseline change (e.g. after a VPS resize).

# `toggle_transforms`
*optional* 

```elixir
@callback toggle_transforms(group_opts :: Keyword.t()) :: %{
  required(knob()) =&gt; transform()
}
```

The knob transforms a Level-2 toggle applies, from its config entry (optional).

# `transform`
*optional* 

```elixir
@callback transform(knob(), base :: term(), transform()) :: term()
```

Apply a transform to a knob's baseline value (optional — see default impl in `transform/4`).

# `cards`

Per-preset UI metadata (`name`, `icon`, `description`) (consumer config `:cards`).

# `current_preset`

The currently-configured preset under the given settings key, normalized (unknown → `:default`).

# `current_toggles`

Which Level-2 toggles are on, as `group => boolean`, normalized (unknown groups dropped).

# `current_values`

The sparse Level-3 values under the given settings key, normalized (unknown knobs/invalid values dropped).

# `effective`

Effective per-knob values: the preset base, then any toggled Level-2 bundles, then the sparse
Level-3 values (most specific wins). `keys` names the consumer's settings keys, e.g.
`[preset: :preset, values: :queues, toggles: :prioritised_groups]`.

# `multipliers`

Preset name => baseline multiplier, as a keyword list (consumer config `:multipliers`).

# `normalize_preset`

Normalize a preset name: whitelisted atom, or string→known atom; anything else → `:default`.

# `normalize_toggles`

Normalize the toggles map: unknown groups dropped, values coerced to booleans.

# `normalize_values`

Normalize sparse knob values: unknown knobs and values rejected by `normalize_value/2` are dropped.

# `preset_names`

The available preset names, in UI order (consumer config `:preset_names`).

# `to_known`

Resolve an atom-or-string name against a whitelist (nil when unknown).

# `toggle_groups`

Level-2 toggle definitions, as `group => [name:, description:, ...]` (consumer config `:groups`).

# `toggled_values`

The knob values contributed by the currently-ON Level-2 toggles.

# `transform`

Apply a transform to a knob's baseline value, using the consumer's `transform/3` when defined.

# `truthy?`

Form-input-tolerant boolean check.

# `values_for_preset`

Base per-knob values for a named preset, before toggles/overrides. `:default` = the consumer's
`baseline/0`, `:custom` = nil (overrides-only); other presets scale the baseline by their
`multipliers/1` factor (via `transform/4`), unknown presets fall back to the baseline.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
