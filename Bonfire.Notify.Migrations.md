# `Bonfire.Notify.Migrations`
[🔗](https://github.com/bonfire-networks/bonfire_notify/blob/main/lib/data/migrations.ex#L1)

What a fresh install needs: one device table, and the per-user links to it.

An install that predates the merge got there the long way, through the dated migrations that created a table per transport and then folded them together. This creates the result directly, so a new database never builds the old shape only to have it renamed.

# `down`

# `up`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
