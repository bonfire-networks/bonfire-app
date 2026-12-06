# `Bonfire.Federate.ActivityPub.Nomad`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/nomad/nomad.ex#L1)

Acting as one account, on whichever server it is on.

A context runs an action through `run/3`, giving what the action is for each transport: `Nomad.run(:publish, [opts], local: &publish/1)`. The account is the `current_user` in the args' opts. Nomad picks the transport for that account and runs what the context gave for it. Where the context gave nothing for that transport, it refuses with `{:error, {:not_supported, action, transport}}`, and never runs the local function instead: an action is never done here in the name of someone from elsewhere.

Reads (`resolve/2`, `find_post/2`) are Nomad's own, as they are about the account's server, not about one context's action.

This module is both the behaviour each transport implements and the functions callers use. Callers never call a transport module directly.

Transports, by the key a context gives them under:

  * `:local`: our own instance, for a local user (`Nomad.Local`)
  * `:graphql`: the same document (`graphql: {document, variables}`, `variables` a function of the args), run two ways: `{:graphql, :local}`, our own instance through its GraphQL API in process, for a local user when the opts ask for it (`nomad_transport: :graphql`, so the same action can be run each way and come out the same) (`Nomad.GraphQL.Local`); and `{:graphql, :remote}`, a user from elsewhere through their Bonfire's GraphQL API over HTTP, with a token for it in the same opts (`bonfire_graphql_token`) (`Nomad.GraphQL.Remote`)
  * `:mastodon_api`: a user from elsewhere, through their own server's Mastodon API, with a token for it in the same opts (`mastodon_api_token`) (`Nomad.MastoAPI`)
  * `:remote`: a user from elsewhere with no token, so no way to act through their own server, and nothing runs for them

# `find_post`
*optional* 

```elixir
@callback find_post(uri :: String.t(), opts :: keyword()) ::
  {:ok, term()} | {:error, term()}
```

The post at `uri`, as the server has it, in the transport's own form (a Bonfire post for our own instance, a status for the Mastodon API).

# `resolve`
*optional* 

```elixir
@callback resolve(uri :: String.t(), opts :: keyword()) ::
  {:ok, term()} | {:error, term()}
```

Something by its URI, as the server knows it: what it holds already, else fetched.

# `run`
*optional* 

```elixir
@callback run(given :: term(), args :: list()) :: term()
```

Runs the function or call the context gave for this transport, with the args.

# `find_post`

The post at `uri`, as the server of the `current_user` in `opts` has it, in its transport's own form.

# `opts_in`

The opts with the account, among a context's args: the last of them with a `current_user` (a context's opts, usually its last arg), as the token for its transport sits beside it.

# `resolve`

What the server of the `current_user` in `opts` knows `uri` as.

# `run`

Runs `action` as the `current_user` in `args`, with what `given` has for that user's transport, or refuses.

# `server`

The base URL of the server of the `current_user` in `opts` (the scheme, host and port of their actor), for a transport reaching it over HTTP; `nil` when it has none.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
