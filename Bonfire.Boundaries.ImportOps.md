# `Bonfire.Boundaries.ImportOps`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/import_ops.ex#L1)

The import ops for what `bonfire_boundaries` owns: blocks, silences, ghosts (for a person or instance-wide) and circles, in the op role of `Bonfire.Common.ImportModule`. `Bonfire.Common.Import`'s worker hands each queued job to `perform_import/3`.

# `perform_import`

Imports one item, for the scope: called by `Bonfire.Common.Import`'s worker for each queued job of an op in `import_ops/0`. A circles item is `{circle_name, username}`.

## Examples

    iex> perform_import("blocks_import", "identifier", scope: :instance_wide, skip_boundary_check: true)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
