# `ActivityPub.Web.Collections`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/web/views/collections.ex#L1)

Shared AS2 `Collection`/`CollectionPage` envelope builders.

Used by the outbox/inbox, followers/following, and lib-owned (e.g. keyPackages) renderers so the
paging envelope isn't reimplemented per source. Callers fetch and shape their own `items` (URIs
or embedded objects); this module only assembles the surrounding envelope.

# `collection`

The one envelope builder: tell it how to fetch a page and how to count the whole, and it returns either the top-level collection or a single page.

This exists because every renderer used to do its own arithmetic, and they disagreed. `totalItems` was `length(page)` in five of them, reporting 10 however much was there, and `next` was emitted whenever a page came back full, which links to an empty page whenever the total is an exact multiple of the page size. Both are computed here once, from a real count.

Options:

- `:fetch` — `fn page, page_size -> items`, already rendered by the caller
- `:count` — `fn -> integer`, the whole collection, not this page
- `:page` — a page number, or nil for the top level
- `:page_size` — defaults to `page_size/0`
- `:ordered?` — picks `OrderedCollection` and `orderedItems`, defaults to true
- `:items_key` — override just the items key. The followers collection is a plain `Collection` that has always carried `orderedItems`, and changing that would be a wire change unrelated to this refactor
- `:extra` — merged into the top-level document
- `:inline` — serve the items IN the top-level document, with no `first` and a `last` for whatever does not fit. This is the shape a Group's outbox needs
- `:listed?` — defaults to true. When false the items are not served: only `id`, `type`, `totalItems` and `:extra`, for the top level and for any page asked for, and `:fetch` is never called. This is the "hidden collection" shape Mastodon uses. An empty page would not do, since `next` is `offset + items < total`, so a count with no items would link on to empty pages for ever

# `collection_type`

# `items_key`

# `last_page_link`

A `last` link for a collection served with its items inline rather than behind a `first`.

Walking back from `last` through `prev` is ordinary AS2, and it is how history stays reachable for a consumer that wants more than the inline page — without a root `first`, which some implementations prefer over the inline items and then fetch a smaller page.

Empty when there is nothing beyond what is already inline, since a `last` pointing at the page you are holding says nothing.

# `page`

A single page envelope. `items` is already built. Options: `page_type` (default
`"CollectionPage"`), `items_key` (default `"orderedItems"`), `next?` (include a `next` link).

# `page_size`

# `page_type`

# `top_level`

Top-level (unpaged) collection envelope: id, type, totalItems and a `first` page link/object.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
