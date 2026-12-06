# `PaperTrail.ConfiguredType`
[🔗](https://github.com/bonfire-networks/paper_trail/blob/main/lib/paper_trail/configured_type.ex#L1)

An `Ecto.ParameterizedType` that delegates to the type configured against the `:paper_trail` app, resolved at runtime. For example, with:

    config :paper_trail, item_type: Needle.ULID

the `versions` table's `item_id` field (declared as `field(:item_id, PaperTrail.ConfiguredType, configured_as: :item_type)`) will cast/dump/load through the configured type.

Because the configured module is only looked up when the type is used, and not while `PaperTrail.Version` is being compiled, custom Ecto types provided by other libraries can be configured without PaperTrail needing a compile-time dependency on them (which used to make compilation fail with `unknown type ... for field :item_id` depending on dependency compilation order). See https://github.com/izelnakri/paper_trail/issues/235

The configured type may be a base Ecto type (e.g. the default `:integer`), an `Ecto.Type` module, or an `Ecto.ParameterizedType` module.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
