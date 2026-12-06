# `Bonfire.Poll.Presets`
[🔗](https://github.com/bonfire-networks/bonfire_poll/blob/main/lib/contexts/presets.ex#L1)

Named poll-style presets for the composer's Layer 1. Each preset is a
complete configuration: picking one and posting produces a valid poll
without touching Layer 2 or Layer 3. See `.claude/DESIGN.md` for the
three-layer progressive-disclosure rules this module encodes.

# `key`

```elixir
@type key() :: :quick | :group_decision | :consensus | :custom
```

# `t`

```elixir
@type t() :: %{
  key: key(),
  name: String.t(),
  description: String.t(),
  icon: String.t(),
  voting_format: String.t(),
  weighting: integer(),
  duration_hours: integer(),
  tuning_defaults: %{
    proposal_phase: boolean(),
    hide_results: boolean(),
    allow_vetoes: boolean()
  }
}
```

# `all`

```elixir
@spec all() :: [t()]
```

All presets in display order; the first is the composer's default.

# `default`

```elixir
@spec default() :: t()
```

The preset selected by default when the composer first opens.

# `default_proposal_hours`

```elixir
@spec default_proposal_hours() :: integer()
```

Default proposal-phase length when not specified (24h).

# `get`

```elixir
@spec get(key() | String.t() | atom() | nil) :: t()
```

Lookup a preset by key. Returns the `:quick` preset as a safe fallback.

# `safe_key`

```elixir
@spec safe_key(key() | String.t() | atom() | nil) :: key()
```

Resolve a preset key from arbitrary input. Unknowns fall back to `:quick`.
Includes `:custom` even though `get/1` has no row for it.

# `shows_multiple_choice?`

```elixir
@spec shows_multiple_choice?(key()) :: boolean()
```

Whether the inline Single/Multiple-choice control applies to this style.

# `to_question_attrs`

```elixir
@spec to_question_attrs(key(), map(), keyword() | map()) :: map()
```

Translate preset + tuning state into backend `Question` attrs.

`tuning` keys: `:proposal_phase`, `:hide_results`, `:allow_vetoes`.
`opts` keys: `:duration_hours`, `:proposal_duration_hours`,
`:multiple_choice` (Quick-only).

# `tuning_defaults`

```elixir
@spec tuning_defaults(key()) :: map()
```

The default tuning toggle map for a given preset key.

# `tuning_keys`

```elixir
@spec tuning_keys() :: [atom()]
```

Canonical L2 tuning keys in display order.

# `visible_toggles`

```elixir
@spec visible_toggles(key()) :: [atom()]
```

L2 toggles surfaced inline per style; anything else lives in Advanced.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
