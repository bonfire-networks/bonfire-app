# `Bonfire.Ghost.TopicRoutingRepair`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/topic_routing_repair.ex#L1)

Previews, applies, and rolls back a routing-only repair for imported Ghost articles.

Preview fetches published Ghost articles and records only existing Bonfire posts that have one unique matching child topic and no current boost into it. Apply revalidates every manifest entry and adds only the missing topic boost with federation, creator notifications, and live pushes disabled. It never edits article content, authors, boundaries, canonical URLs, or comments, and it never creates an article. Rollback removes only boosts recorded as created by that apply run.

# `apply`

Applies a preview manifest after revalidating every selected article and topic.

Pass `:article_url` to perform a one-article pilot. Current published articles are fetched again from Ghost before any database transaction; pass `:articles` only when supplying an explicit current snapshot. The returned applied manifest contains only boosts created by this invocation and is the rollback record. A `:before_commit` function can persist that record inside the transaction; returning `{:error, reason}` rolls back every placement.

# `decode_manifest`

Decodes a repair manifest JSON document.

# `encode_manifest!`

Encodes a manifest as stable, human-readable JSON.

# `preview`

Builds a read-only repair manifest for one exact group and Ghost URL prefix.

Pass `:articles` with a pre-fetched list to preview an explicit snapshot without calling Ghost. When omitted, all currently published articles are fetched from the configured Admin API, falling back to the Content API.

# `rollback`

Removes exactly the topic boosts recorded in an applied manifest.

Every boost, article URL, post ID, topic, and group relationship is revalidated inside one transaction before deletion.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
