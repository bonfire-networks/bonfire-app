# `Bonfire.UI.Groups.GroupUpdates`
[🔗](https://github.com/bonfire-networks/bonfire_ui_groups/blob/main/lib/group_updates.ex#L1)

The group tiles and feed filters shared by the /groups page and its dashboard widget, so both show the same groups and posts.

# `all_filters`

The `{feed_filters, runtime_filters}` of every group.

    iex> Bonfire.UI.Groups.GroupUpdates.all_filters(nil)
    {%{}, nil}

    iex> Bonfire.UI.Groups.GroupUpdates.all_filters(:remote)
    {%{in_groups: [:all, :remote]}, nil}

# `feed_name`

The preset of an updates view: `:feed` (the reader's groups) or `:feed_all` (every group).

# `group_filters`

The `{feed_filters, runtime_filters}` of one group and its topics. `group` must be one of the reader's (see `list_groups/2`).

# `joined_filters`

The `{feed_filters, runtime_filters}` of the reader's groups, from `joined_outbox_ids/2`. `origin` (`:local`, `:remote` or nil) is where the groups are hosted.

The outboxes are runtime filters, worked out for this reader, so saving the feed can't keep them. With none, `:joined` shows nothing, as empty `feed_ids` would be dropped and leave the feed unscoped.

    iex> Bonfire.UI.Groups.GroupUpdates.joined_filters(["01OUTBOX"], :local)
    {%{in_groups: [:joined, :local]}, %{in_groups: [:feed_ids], feed_ids: ["01OUTBOX"]}}

    iex> Bonfire.UI.Groups.GroupUpdates.joined_filters([], nil)
    {%{in_groups: [:joined]}, nil}

# `joined_outbox_ids`

The outboxes of the reader's groups and their topics, for `joined_filters/2`.

# `list_groups`

The reader's groups, from the ids they joined: in the sidebar's order, then the unpinned ones.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
