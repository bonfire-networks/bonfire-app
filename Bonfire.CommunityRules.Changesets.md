# `Bonfire.CommunityRules.Changesets`
[🔗](https://github.com/bonfire-networks/bonfire_community_rules/blob/main/lib/changesets.ex#L1)

# `add_custom_rule`

Appends a custom rule to a section's `custom` list in `extra_info.info["rules"]`.
Auto-assigns the next integer id.

# `cast_rules_changeset`

Builds an ExtraInfo changeset that merges rules into `info`, preserving existing keys.
Also sets `info["lang"]` to the current locale, and `info["rules_order"]` when an order is given (otherwise the stored order stays).

# `merge_rules`

Merges a rules map into an entity struct's `extra_info.info["rules"]`,
preserving all other `info` keys (e.g. `"icon"`).
Returns the updated struct.

# `validate_rules`

Validates the rules map — checks all qualifier values are known.
Returns `:ok` or `{:error, :invalid_qualifier}`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
