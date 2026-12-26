# `Bonfire.Classify.FeedFilters`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/feed_filters.ex#L1)

Narrows a feed to the activities in the outboxes of groups and their topics, which is what the group pages show, so the "My groups" and "All known groups" presets are one filter each.

`in_groups: :all` keeps every group and topic this instance knows, local or mirrored, and `in_groups: :joined` the groups the viewer is a member of and their topics. An origin beside the scope, eg. `[:all, :remote]`, keeps the groups and topics hosted here (`:local`) or mirrored from elsewhere (`:remote`), each by its own `peered`. `in_groups: :feed_ids` says the groups' outboxes are already given in `feed_ids`, and adds nothing, so a caller holding them can replace a preset's `:joined`. The others are each one `feed_id = ANY(ARRAY(subquery))` built by `Bonfire.Classify.Categories.group_outbox_ids_query/2`, so nothing is listed in Elixir and nothing needs refreshing when someone joins or leaves. Who may see each activity is still decided by the feed's usual per-activity checks.

Lives here rather than in the feed loader because groups, topics and their membership are this extension's. The key is declared as a field on `Bonfire.Social.FeedFilters` from this extension's config, and this module applies it; `Bonfire.Common.FeedFilterModule` explains why the two halves are declared in different places.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
