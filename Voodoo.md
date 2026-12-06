# `Voodoo`
[🔗](https://github.com/bonfire-networks/voodoo/blob/main/lib/voodoo.ex#L1)

`Voodoo` is a drop-in replacement for the old-style Phoenix path helpers (before `Phoenix.VerifiedRoutes` was introduced) which is more convenient to use.

# `def_reverse_router`
*macro* 

Generates a reverse router function with the given name based upon a
compiled(!) phoenix router module.

Must be used outside of the router module, or else the router won't
be compiled yet and we won't be able to look up the routes.

Generated function wraps the existing phoenix helpers.

```
defmodule MyAppWeb.Router do
  use MyAppWeb, :router
  # ...
end
defmodule MyAppWeb.Router.Reverse do
  import Voodoo, only: [def_reverse_router: 2]
  def_reverse_router :path, for: MyAppWeb.Router
end
```

# `router`

```elixir
@spec router(Conn.t() | Socket.t()) :: module()
```

Turns a Conn or Socket into the name of the router that routed it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
