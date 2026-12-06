# `mix iconify.weight_variants`
[🔗](https://github.com/bonfire-networks/iconify_ex/blob/main/lib/mix/tasks/iconify.weight_variants.ex#L1)

Generates the scoped weight-variant stylesheets for every icon already present in
`icons.css`, according to the `config :iconify_ex, :weight_variants` map
(e.g. `%{"ph" => ["thin", "duotone"]}` produces `icons-thin.css` and `icons-duotone.css`).

Idempotent: only missing rules are appended, so it's safe to re-run. Newly used icons
are kept in sync automatically when their module compiles; this task only backfills
icons that were already prepared before the variant config existed. Delete the
`icons-<weight>.css` files first to rebuild them from scratch.

    mix iconify.weight_variants

---

*Consult [api-reference.md](api-reference.md) for complete listing*
