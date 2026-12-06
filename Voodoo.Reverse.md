# `Voodoo.Reverse`
[🔗](https://github.com/bonfire-networks/voodoo/blob/main/lib/reverse.ex#L1)

Generates reverse router functions.

By default uses pattern-based path building (`Voodoo.PathBuilder`).

To use legacy `Phoenix.Router.Helpers` mode:

    config :voodoo, route_adapter: Voodoo.RouteHelpers

# `def_reverse_router`
*macro* 

# `reverse_router_clauses`

Generates reverse router clauses using the configured adapter.

Uses `Voodoo.PathBuilder` by default.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
