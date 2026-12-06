# `mix bonfire.ghost.repair_topic_boost_dates`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/mix/tasks/bonfire.ghost.repair_topic_boost_dates.ex#L1)

Previews, applies, or rolls back a filtered Ghost topic-boost date repair.

    just mix bonfire.ghost.repair_topic_boost_dates \
      --topic TOPIC_ID \
      --ghost-url https://blog.example/ \
      --author IMPORT_AUTHOR_ID \
      --manifest /tmp/ghost-topic-boost-repair.json \
      --dry-run

    just mix bonfire.ghost.repair_topic_boost_dates \
      --manifest /tmp/ghost-topic-boost-repair.json \
      --apply

    just mix bonfire.ghost.repair_topic_boost_dates \
      --manifest /tmp/ghost-topic-boost-repair.json \
      --rollback

Preview is the default and is always read-only. Applying and rolling back require an existing manifest. Preview refuses to overwrite a manifest unless `--force` is passed.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
