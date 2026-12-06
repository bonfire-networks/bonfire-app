# `mix bonfire.user.new`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/mix_tasks/user/user.new.ex#L3)

Creates an user in the database (and an account, automatically activated)

## Usage

```
just mix bonfire.user.new [username] [email@address]
```

You will be prompted for a password, and username/email if not provided.

# `run`

```elixir
@spec run(OptionParser.argv()) :: :ok
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
