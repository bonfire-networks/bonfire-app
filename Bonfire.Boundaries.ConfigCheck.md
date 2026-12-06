# `Bonfire.Boundaries.ConfigCheck`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/config_check.ex#L1)

Boot-time / CI invariants on the boundary preset configuration.

Boundary presets are spread across several config keys in the `runtime_config.ex` files of `:bonfire_boundaries` and `:bonfire_classify`. The relationships between them are implicit, with no schema enforcing them: a preset's dim slugs must map to a real dim, dim slugs must have ACL signatures, and an ACL shared across dims must be declared. Drift between the maps has caused several silent bugs, such as `open` membership and `anyone` participation sharing an ACL signature and so mis-detecting the membership dim.

Currently run from `config_check_test.exs` only, which is what makes CI the enforcement point. `validate!/0` is safe to call from a startup hook too, but note that it raises, so wiring it into boot means an instance with drifted config refuses to start.

Run `Bonfire.Boundaries.ConfigCheck.report/0` in IEx for a non-raising summary of the current state.

# `report`

Returns a map of `:ok` / `{:error, reasons}` per check, without raising.
Useful for an iex probe or a status dashboard.

# `validate!`

Runs all invariant checks, raising on the first violation.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
