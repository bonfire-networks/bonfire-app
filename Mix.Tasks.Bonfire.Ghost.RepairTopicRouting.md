# `mix bonfire.ghost.repair_topic_routing`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/mix/tasks/bonfire.ghost.repair_topic_routing.ex#L1)

Previews, applies, or rolls back a routing-only repair for imported Ghost articles.

    just mix bonfire.ghost.repair_topic_routing       --group GROUP_ID       --ghost-url https://blog.example/       --manifest /tmp/ghost-topic-routing.json       --dry-run

    just mix bonfire.ghost.repair_topic_routing       --manifest /tmp/ghost-topic-routing.json       --applied-manifest /tmp/ghost-topic-routing-applied.json       --article https://blog.example/one-article/       --apply

    just mix bonfire.ghost.repair_topic_routing       --manifest /tmp/ghost-topic-routing-applied.json       --rollback

Preview is the default and is always read-only. Apply requires a preview manifest and writes a separate rollback manifest. Pass `--article` for a one-article pilot. Rollback removes only boosts recorded as created in the applied manifest.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
