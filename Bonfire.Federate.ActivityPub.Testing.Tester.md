# `Bonfire.Federate.ActivityPub.Testing.Tester`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/testing/tester/tester.ex#L3)

One side of a test's scenario: our own instance, the dance's other instance, an account on a real server, or an app such as Fedify's CLI. A test is written once against these functions, and runs for each tester that can do what it needs.

This module is both the behaviour each kind of tester implements and the functions tests call, which dispatch to the tester's module.

What every tester can do, so every scenario can use:

  * `resolve/2`: something by its URI, as that server knows it: what it holds already, else fetched from us
  * `find_post/2`: what that server makes of a post: its `content` (whatever the server returns, HTML or otherwise), its `tags` (the names as the server gives them), its `media` (each with its `alt` text and `url`), and whether it is `sensitive`. Each server's own forms are kept, so a test comparing across servers normalises for itself

# `found_post`

```elixir
@type found_post() :: %{
  content: String.t() | nil,
  tags: [String.t()],
  media: [%{alt: String.t() | nil, url: String.t() | nil}],
  sensitive: boolean()
}
```

What a server makes of a post, the same map whichever server it is, so one scenario checks them all; each tester builds it from its server's own form (`Tester.NomadTester.found_post/1` for a Bonfire post or a Mastodon API status).

# `t`

```elixir
@type t() :: %Bonfire.Federate.ActivityPub.Testing.Tester{
  module: module(),
  state: term()
}
```

# `delivery_outcome`
*optional* 

```elixir
@callback delivery_outcome(state :: term(), uri :: String.t()) ::
  {:accepted, term()} | {:refused, term()}
```

What it made of the post at `uri` we delivered to it: `{:accepted, how}` or `{:refused, why}`, saying how it knows, for a failure message. Waits for the delivery to arrive.

# `find_post`

```elixir
@callback find_post(state :: term(), uri :: String.t()) ::
  {:ok, found_post()} | {:error, term()}
```

# `follow`
*optional* 

```elixir
@callback follow(state :: term(), uri :: String.t()) :: {:ok, term()} | {:error, term()}
```

Its user follows the actor at `uri`, so what that actor posts is delivered to it; gives back the tester, as following can start something it keeps (Fedify's inbox).

# `new`

```elixir
@callback new(context :: map()) :: term()
```

Sets the tester up for a test, from the test's context (eg. the dance's `context[:remote]`).

# `post`
*optional* 

```elixir
@callback post(state :: term(), post_attrs :: map()) :: {:ok, term()} | {:error, term()}
```

Posts as the tester's user, from Bonfire's `post_attrs` (each tester translates them to its own form), giving back its own object for the post.

# `reply`
*optional* 

```elixir
@callback reply(state :: term(), uri :: String.t(), post_attrs :: map()) ::
  {:ok, term()} | {:error, term()}
```

A user there replies to the post at `uri`, from Bonfire's `post_attrs`, giving back its own object for the reply (which `uri_of/2` takes).

# `requires`
*optional* 

```elixir
@callback requires(callback :: atom()) :: [{:executable, String.t()} | :tunnel]
```

What it needs to do `callback` (one of the callbacks above), which `skip_reason/2` turns into a reason to skip: `{:executable, name}` (a program on the `PATH`), `:tunnel` (both instances reachable from the internet, `TUNNELED=yes`).

# `resolve`

```elixir
@callback resolve(state :: term(), uri :: String.t()) :: {:ok, term()} | {:error, term()}
```

# `unfollow`
*optional* 

```elixir
@callback unfollow(state :: term(), uri :: String.t()) :: {:ok, term()} | {:error, term()}
```

Its user stops following the actor at `uri`, for a tester that acts as a real person and so cleans up after a test.

# `uri_of`
*optional* 

```elixir
@callback uri_of(state :: term(), post :: term()) :: String.t()
```

The URI of a post this tester made (what `post/2` gave back), for a receiver to look up.

# `delivery_outcome`

# `find_post`

# `follow`

Follows, giving back the tester, as following can start something it keeps (Fedify's inbox).

# `new`

A tester of this `module`, set up for a test; `{module, account}` for one whose account is given (`context[:account]`, as `Tester.NomadTester` takes).

# `post`

# `reply`

# `requires`

What a tester of this `module` needs to do `callback` (nothing, unless it says).

# `resolve`

# `skip_reason`

Why a tester of this `module` cannot do what a test uses (`callbacks`) here, for the test's `@tag skip:`, or `false` when it can: a callback it does not have, or something one needs that is missing.

# `unfollow`

Unfollows where the tester has to clean up (a real person's account), and does nothing for the others.

# `uri_of`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
