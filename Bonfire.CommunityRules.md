# `Bonfire.CommunityRules`
[🔗](https://github.com/bonfire-networks/bonfire_community_rules/blob/main/lib/community_rules.ex#L1)

A new bonfire extension created using [the generator](https://docs.bonfirenetworks.org/create-a-new-extension.html) 

NOTE: update this readme when you create a new extension.

## Copyright and License

Copyright (c) 2025 Bonfire Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program.  If not, see <https://www.gnu.org/licenses/>.

# `add_custom_rule`

Appends a custom rule to a section. Does not persist.

# `any_rules?`

Whether there are any rules to show.

A rules map can exist and say nothing, since the template carries its custom sections whether or not anybody filled them in, so this asks for at least one selected rule rather than for the map. What decides whether a widget or a prompt about the rules is worth putting in front of anybody. Takes already-loaded sections where the caller has them.

# `declared_extension`

# `get_entity_rules_sections`

Returns the display-ready rules sections for the given entity or extra_info (see `selected_rules/4` for the shape), in the entity's order (see `rules_order/1`).

With `except: other_extra_info`, leaves out the template rules `other_extra_info` also has, so a group can show its own rules apart from the instance's. Custom rules are never left out: their ids only mean something inside one entity.

# `get_extra_info_by_id`

Returns the ExtraInfo struct for any entity by ID (returns an empty struct if not yet saved).

# `get_extra_info_for_instance`

Returns the ExtraInfo struct for the local instance (creates an empty one if not yet saved).

# `get_instance_rules_sections`

Returns the display-ready rules sections for the local instance (loading and hydrating the entity once). Returns `[]` when none are set.

Cached, because in one render more than one thing asks for the same rules: whether there are any worth showing somebody (`any_rules?/1`) and then the rules themselves. `save_rules/2` forgets it, so an admin sees their own edit rather than waiting for an expiry.

# `get_lang`

Returns the lang stored alongside the rules, or nil.

# `get_rules`

Returns the active rules map for the local instance, or nil.

Given an entity, returns the rules map from its extra_info, or nil.

# `hydrate_entity`

Returns `{checked, qualifiers, custom_rules}` hydrated from an entity or extra_info struct.

# `inherit_rules_order`

Fills in the lists missing from `own` with the instance's, unless `entity` is the instance.

# `instance?`

Whether the entity (or extra_info) is the local instance.

# `instance_extra_info`

`get_extra_info_for_instance/0`, cached, for what every group page and group rules editor reads about the instance. `save_rules/3` forgets it.

# `merge_rules`

Merges a rules map into the entity struct. Does not persist.

# `order_template`

Reorders a template (categories, the sections in each category, and the rules in each section) by an order map (see `rules_order/1`). Ids the order doesn't know are skipped, and template entries the order doesn't list come after the listed ones, in template order.

    iex> Bonfire.CommunityRules.order_template([a: [sections: []], b: [sections: []]], %{"categories" => ["b"]})
    [b: [sections: []], a: [sections: []]]

# `own_rules_order`

The order an entity saved for itself, without what it inherits (see `rules_order/1`).

# `repo`

# `rules_order`

Returns the order an entity's rules show in: `%{"categories" => [id], "sections" => %{category_id => [id]}, "rules" => %{section_id => [id]}}`, any key optional.

Each list is the entity's own when it saved one, else the instance's (for anything other than the instance). A list in neither keeps the template order.

# `rules_sections_for`

An entity's rules, for showing next to the instance's: `{own_sections, instance_sections}`. The rules live in the entity's `ExtraInfo`, which the entity isn't loaded with. The entity's own leave out the instance rules it shares, which show in their own list.

# `save_rules`

Persists a rules map for the given entity ID. Returns `{:ok, extra_info}` or `{:error, reason}`.

`order` (see `order_template/2` for its shape) replaces the stored order when given. Without it the stored order stays.

# `selected_rules`

Returns selected rules grouped by top-level category then section: `[%{name: cat_name, sections: [%{name: section_name, rules: [%{name, qualifier}]}]}]`

# `template`

Returns the template from settings or config, with what admins changed in it (see `Bonfire.CommunityRules.TemplateChanges`). The rules they added have string ids, the others atoms.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
