# `Bonfire.Common.Secret`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/secret.ex#L1)

A secret (an API key, a signing secret) that hides itself: `inspect/1` shows `**redacted**` wherever the secret is, alone, inside a struct, or in the arguments of a crash report or a stacktrace, and it has no JSON encoding (`Jason.encode/1` raises `Protocol.UndefinedError`), nor a string form, so it cannot go into a log line or a response by accident.

The value is kept in a closure, so that not even `inspect(secret, structs: false)` shows it. Only `reveal/1` gives it: call it where the secret is used (the call to the service it is the key for), and pass the wrapper everywhere else.

`Bonfire.Common.Encrypted.Binary` loads the secrets it stores as this.

# `source`

```elixir
@type source() :: :user | :instance | :config | {:default_from_env, String.t()} | nil
```

Where a secret read from Settings came from: `:user` (the user's own setting), `:instance` (stored for the instance), `:config` (a config file, or the runtime config, with no variable named), `{:default_from_env, "VAR"}` (the server's environment), or `nil` when it is not known. These are the layers of `Bonfire.Common.Settings`, from the most specific.

# `t`

```elixir
@opaque t()
```

# `decrypt`

```elixir
@spec decrypt(term(), source()) :: {:ok, t()} | {:error, :could_not_decrypt}
```

A secret from what `encrypt/1` made, with the `source` it was read from. `{:error, :could_not_decrypt}` for anything that is not the encrypted text of one of the vault's keys.

# `encrypt`

```elixir
@spec encrypt(String.t() | t()) :: {:ok, String.t()} | {:error, :could_not_encrypt}
```

Encrypts a text (or a secret) with `Bonfire.Common.Vault` for a setting stored in JSON: the encrypted bytes as base64. `{:error, :could_not_encrypt}` when the vault has no key.

# `encrypted?`

Whether a stored text is in the vault's format (base64 of a ciphertext tagged by one of `Bonfire.Common.Vault`'s keys, `BF1:…`), whichever key wrote it. Tells a secret saved in plain text before its key was read as a secret (used until saved again) from one the vault can no longer decrypt (skipped).

    iex> encrypted?(Base.encode64(<<1, 12, "BF1:0123abcd", "ciphertext">>))
    true

    iex> encrypted?("my-api-key:fx")
    false

    iex> encrypted?(Base.encode64("some other bytes"))
    false

# `get_instance`

A secret setting's value at the instance's layers, for `Bonfire.Common.Settings.get/3` (after the user's own layer) and `Bonfire.Common.Config.get/3`, which read it with `type: :secret`: the most specific value set, as a `Secret` that says where it came from, or the `default` when none is. The layers, most specific first: the instance's stored value (`:instance`), then the layers the app config holds below it, which are read from the config key itself (the config files, then the environment as `config/runtime.exs` fills it: `{:default_from_env, var}` when the read names the variable, else `:config`), then `default_from_env:` itself (the variable, whose `_FILE` variant is read too), as secrets are not put in the app config from the environment at boot. A stored value is the vault's ciphertext (see `Bonfire.Common.Settings.encrypt_secrets/1`); one that cannot be decrypted (the vault's key changed) is logged and skipped, so the layer below applies, while one stored in plain text (`encrypted?/1`) is used until saved again.

# `new`

```elixir
@spec new(String.t(), source()) :: t()
```

Wraps a value. The `source` says where it came from, when it is read from Settings (see `source/1`).

# `reveal`

```elixir
@spec reveal(t() | nil) :: String.t() | nil
```

The value of a secret, or `nil` for no secret (an empty column).

# `source`

```elixir
@spec source(t() | nil) :: source()
```

Where the secret came from. It says nothing of the value.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
