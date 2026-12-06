# `Voodoo.RouteHelpers`
[🔗](https://github.com/bonfire-networks/voodoo/blob/main/lib/adapters/route_helpers.ex#L1)

Legacy route generation using deprecated `Phoenix.Router.Helpers`.

This module can provide compatibility for older Phoenix versions by wrapping the existing Phoenix path helpers. Use `Voodoo.PathBuilder` for new code.

To use this legacy mode, configure:

    config :voodoo, route_adapter: Voodoo.RouteHelpers

# `handle_clauses`

Generates reverse router clauses using Phoenix.Router.Helpers (deprecated approach).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
