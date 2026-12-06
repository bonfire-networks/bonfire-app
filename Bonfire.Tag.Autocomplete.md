# `Bonfire.Tag.Autocomplete`
[🔗](https://github.com/bonfire-networks/bonfire_tag/blob/main/lib/autocomplete.ex#L1)

Functions to lookup and autocomplete tag names

# `api_tag_lookup`

# `api_tag_lookup_public`

# `api_tag_search`

# `filter_results`

# `find_all_tags`

# `max_length`

# `maybe_find_tags`

# `maybe_search`

# `prefix_index`

# `prefixes`

# `reject_unfederatable_mentions`

For `@` mentions (the only prefix that resolves to users), drop suggested users this instance
can't federate an interaction with — mentioning a remote actor is useless when federation isn't
open. No-op for non-`@` prefixes, for open federation, or when the federate extension is off.
Hits must have `character.peered` preloaded for the check to be accurate. See bonfire-app#647.

# `search_index`

# `search_or_lookup`

# `search_prefix`

# `search_type`

# `tag_add_field`

# `tag_hit_prepare`

# `tag_lookup_public`

# `tag_search`

# `tag_search_from_tags`

# `tag_search_from_text`

# `tags_split`

# `taxonomy_prefix`

# `try_all_prefixes`

# `try_prefixes`

# `try_tag_search`

# `try_tag_search`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
