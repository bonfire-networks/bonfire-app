# `Bonfire.Tag`
[🔗](https://github.com/bonfire-networks/bonfire_tag/blob/main/lib/tag.ex#L2)

An extension for [Bonfire](https://bonfire.cafe/) that handles tagging posts or other things:
- @ mentions 
- #hashtags
- others (e.g. with a Category from Bonfire.Classify or a location from Bonfire.Geolocate)

## Handy commands

## Copyright and License

Copyright (c) 2020 Bonfire, Haha Academy, and CommonsPub Contributors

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

# `ap_receive_hashtags`

The `Hashtag`s for an incoming AS2 `tag` list, keyed by the href (or the name, where the sender gave no href) that they appear as in the content.

Keyed rather than a plain list because a body's anchors are rewritten to point at the local hashtag, which needs matching back by the URL the sender used. Callers that only want to attach the tags can take `Map.values/1`.

# `cast`

For using on changesets (eg in epics)

# `context_module`

# `do_tag_something`

# `find`

# `format_tag`

# `format_tags`

# `get`

# `get_hashtag`

# `get_hashtags_from_changeset`

# `get_mentions_from_changeset`

# `get_or_create_hashtag`

# `hashtag_indexing_object_format`

The document a hashtag is indexed as: its name, under its own index type.

# `indexing_object_format`

# `indexing_object_format_name`

# `list_trending`

Lists trending tags (cached). Pass the standard `:cache` opt to control caching —
`cache: :refresh` busts + recomputes (what the widget's refresh button calls),
`cache: :reset` clears, `cache: false` bypasses.

# `list_trending_without_cache`

# `many`

Retrieves a list of tags by arbitrary filters.
Used by:
* Various parts of the codebase that need to query for tags (inc. tests)

# `maybe_boost_tagged`

Boosts a thing into the feed of each category it is already tagged with, as far as the user may `:tag` those categories.

It is the boost half of `tag_something/4`, for a thing that was tagged as it was made, so the tag rows are not written again.

Pass the incoming AP object it was made from as `ap_object:`, and that is linked to the thing first. The boost federates an `Announce` that is resolved through the AP object, and boosting before the link relays nothing (see `Bonfire.Federate.ActivityPub.Incoming.link_and_tag/5`).

# `maybe_find_tag`

Try to find one (best-match) tag

# `maybe_find_tags`

Search / autocomplete for tags by name

# `maybe_index_hashtag`

Puts a hashtag in the public search index, as anyone may see a hashtag's name.

# `maybe_lookup_tag`

Lookup a single for a tag by its name/username

# `maybe_put_tree_parent`

# `maybe_tag`

Maybe tag something

# `maybe_taxonomy_tag`

# `maybe_update_tags`

# `one`

Retrieves a single tag by arbitrary filters.
Used by:
* GraphQL Item queries
* ActivityPub integration
* Various parts of the codebase that need to query for tags (inc. tests)

# `query_module`

# `resolve_tag`

Turns a tag (a struct, ULID, username, or URL) into a pointer to use as a tag, loading, fetching or making what it names if needed, or nil.

# `search_hashtag`

# `search_hashtag_query`

# `tag_ids`

# `tag_something`

tag existing thing with one or multiple Tags, Needle, or anything that can be made into a tag, if the user may `:tag` the thing (or made it).

Pass `skip_boundary_check: true` in `opts` for callers that have checked already (federation, imports, labelling). A fourth argument of `:skip_boundary_check` does so too.

# `tag_things_changeset`

Add things (Pointer objects) to a tag. You usually want to add tags to a thing instead, see `thing_tags_changeset`

# `thing_tags_changeset`

Add tags to a thing (any Pointer object which defines a many_to_many relation to tag). This function applies to your object schema but is here for convenience.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
