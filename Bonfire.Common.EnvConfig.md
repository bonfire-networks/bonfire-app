# `Bonfire.Common.EnvConfig`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/config_settings/env_config.ex#L1)

A Want type that reads environment variables and returns them as keyword lists or map(s).

## Features

  - Collects environment variables with a specified prefix.
  - Allows key transformation via `:transform_keys`.
  - Supports type casting via `:want_values` using the `Want` library.
  - Supports both single (e.g. `MYAPP_DB_HOST`) and a list of configuration groups (e.g. `MYAPP_DB_1_HOST`, `MYAPP_DB_2_HOST`, etc).
  - Returns keyword lists if all keys are atoms, otherwise returns maps.

# `blank?`

Whether an env value means "explicitly empty/disabled".

Env vars can't hold `nil`, so operators need a way to say "off" that is distinct from "unset", the difference between overriding a default to nothing and not overriding it at all.

    iex> EnvConfig.blank?("none")
    true

    iex> EnvConfig.blank?(" ")
    true

    iex> EnvConfig.blank?("example.com")
    false

# `list`

Splits a separated env value into a trimmed list, dropping blank-ish entries.

`Want.List` handles the splitting itself; what this adds is `blank?/1` semantics, so a whole value of `none` yields `[]` rather than `["none"]`.

## Options

  * `:separator` - defaults to the comma character.

    iex> EnvConfig.list("a.com, b.com")
    ["a.com", "b.com"]

    iex> EnvConfig.list("none")
    []

    iex> EnvConfig.list("a:b", separator: ":")
    ["a", "b"]

# `maybe_want`

# `pairs`

Merges env vars over a default keyed by an `{outer, inner}` PAIR, per pair.

Env vars are `<prefix>_<OUTER>_<INNER>=<value>`, against a default shaped `[{{outer, inner}, value}]` (or the equivalent map). Merging per pair, rather than replacing the whole structure as soon as one var is set, avoids the usual env-config surprise where configuring one thing silently discards unrelated defaults.

Keys are returned as strings, since env input must never mint atoms.

## Options

  * `:prefix` (required)
  * `:transform_keys` - applied to both halves of the key (env keys arrive downcased), defaults to identity
  * `:value` - casts each env value, defaults to `list/1`. A value casting to empty DROPS that pair, which is how an operator opts out of a shipped default.

## Examples

    iex> System.put_env("TESTN_X_SERVICE_GROUP", "a.com")
    iex> EnvConfig.pairs([{{"Service", "Group"}, ["default.com"]}], prefix: "TESTN_X", transform_keys: &String.capitalize/1)
    [{{"Service", "Group"}, ["a.com"]}]

    iex> System.put_env("TESTN_Y_APPLICATION_GROUP", "b.com")
    iex> EnvConfig.pairs([{{"Service", "Group"}, ["kept.com"]}], prefix: "TESTN_Y", transform_keys: &String.capitalize/1) |> Enum.sort()
    [{{"Application", "Group"}, ["b.com"]}, {{"Service", "Group"}, ["kept.com"]}]

    iex> System.put_env("TESTN_Z_SERVICE_GROUP", "none")
    iex> EnvConfig.pairs([{{"Service", "Group"}, ["dropped.com"]}], prefix: "TESTN_Z", transform_keys: &String.capitalize/1)
    []

# `parse`

Casts environment variables into keyword list(s) or map(s).

## Options

  - `prefix` (required): Prefix for environment variable matching.
  - `transform_keys` (optional): Function to transform keys (e.g., `&String.to_existing_atom/1`).
  - `want_values` (optional): Map of key type casts with optional defaults.
  - `want_unknown_keys` (optional): Whether to also include unknown keys when using `want_values`.
  - `indexed_list` (optional): Looks for an indexed list of env vars. Default: `false`.
  - `max_index` (optional): Maximum index for indexed configs. Default: `1000`.
  - `max_empty_streak` (optional): Stops after this many consecutive missing indices. Default: `10`.

## Examples

### Basic usage (usage as a `Want` custom type)

    iex> System.put_env("TESTA_DB_HOST", "localhost")
    iex> EnvConfig.cast(System.get_env(), prefix: "TESTA_DB")
    {:ok, %{"host"=> "localhost"}}
    # iex> Want.cast(System.get_env(), EnvConfig, prefix: "TESTA_DB") # FIXME: Want doesn't currently have a way to cast with a custom type at the top-level, only for data within a map or keyword list
    # {:ok, %{"host"=> "localhost"}}

### Basic usage with prefix only (direct usage)

    iex> System.put_env("TESTA_DB_HOST", "localhost")
    iex> EnvConfig.parse(System.get_env(), prefix: "TESTA_DB")
    %{"host"=> "localhost"}

### Basic usage with prefix only (direct usage, uses env from `System.get_env()` by default)

    iex> System.put_env("TESTA_DB_HOST", "localhost")
    iex> EnvConfig.parse(prefix: "TESTA_DB")
    %{"host"=> "localhost"}

### With key transformation

    iex> System.put_env("TESTB_DB_HOST", "localhost")
    iex> System.put_env("TESTB_DB_PORT", "5432")
    iex> EnvConfig.parse(
    ...>   prefix: "TESTB_DB",
    ...>   transform_keys: &String.to_existing_atom/1,
    ...> )
    ...> |> Enum.sort() # just to make the test assertion easier
    [host: "localhost", port: "5432"]

### With type casting for specific keys

    iex> System.put_env("TESTC_DB_PORT", "5432")
    iex> System.put_env("TESTC_DB_MAX_CONNECTIONS", "100")
    iex> System.put_env("TESTC_DB_SSL", "true")
    iex> EnvConfig.parse(
    ...>   prefix: "TESTC_DB",
    ...>   want_values: %{
    ...>     port: :integer,
    ...>     max_connections: {:integer, default: 3},
    ...>     ssl: :boolean
    ...>   }
    ...> )
    ...> |> Enum.sort() # just to make the test assertion easier
    [max_connections: 100, port: 5432, ssl: true]

### With type casting for only some keys, including unknown keys as well (returns a map with mixed keys)

    iex> System.put_env("TESTU_DB_PORT", "5432")
    iex> System.put_env("TESTU_DB_MAX_CONNECTIONS", "100")
    iex> %{"max_connections"=> "100", port: 5432} = EnvConfig.parse(
    ...>   prefix: "TESTU_DB",
    ...>   want_unknown_keys: true,
    ...>   want_values: %{
    ...>     port: :integer
    ...>   }
    ...> )

### With both transformation and type casting

    iex> System.put_env("TESTD_DB_HOST_", "localhost")
    iex> EnvConfig.parse(
    ...>   prefix: "TESTD_DB",
    ...>   transform_keys: &String.trim(&1, "_"),
    ...>   want_values: %{
    ...>     host: :string
    ...>   }
    ...> )
    [host: "localhost"]

### Indexed list of configs

    iex> System.put_env("TESTE_DB_0_HOST", "localhost")
    iex> System.put_env("TESTE_DB_1_HOST", "remote")
    iex> EnvConfig.parse(
    ...>   prefix: "TESTE_DB",
    ...>   want_values: %{
    ...>     host: :string
    ...>   },
    ...>   indexed_list: true
    ...> )
    [[host: "localhost"], [host: "remote"]]

---

*Consult [api-reference.md](api-reference.md) for complete listing*
