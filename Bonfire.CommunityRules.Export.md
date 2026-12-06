# `Bonfire.CommunityRules.Export`
[🔗](https://github.com/bonfire-networks/bonfire_community_rules/blob/main/lib/export.ex#L1)

# `export_elixir`

Exports only custom rules as an Elixir config keyword list snippet,
promoting them to first-class template entries. Template rules are omitted.
The output can be `Code.eval_string/1`'d and applied via `Settings.put`.

# `export_json`

Exports the saved rules as self-contained JSON: template rule keys are expanded
with resolved `name` text; custom rules are included as-is.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
