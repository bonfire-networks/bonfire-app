# `Bonfire.Tag.Queries`
[🔗](https://github.com/bonfire-networks/bonfire_tag/blob/main/lib/queries.ex#L2)

Queries for `Bonfire.Tag`

# `filter`

Filter the query according to arbitrary criteria

# `join_to`

# `list_trending`

# `queries`

# `query`

# `query`

# `tagged_with`

A subquery for `exists/1` that matches what the outer query's row `field` is tagged with: any of the tag `ids`, or any of the `hashtags` (names). `parent` is the named binding of the outer query that holds the tagged thing, and `field` its field that equals the thing's id.

One EXISTS per call, so something with several matching tags is listed once. For "tagged with all of these", use one call, and so one `where(exists(...))`, per tag.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
