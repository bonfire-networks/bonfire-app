# `Bonfire.Classify.Routing`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/routing.ex#L1)

Places a post published by a program (an import, a sync) into a group, or into a topic inside it.

The caller names the target (a group or a topic, by id) and, for a group, which of its topics the post belongs in, by slug or name. The author is made a member of the group, and allowed to post in the topic, so the post reaches its feed.

# `boost_into_context`

Boosts an already-published `post` into the feed of `context` (a group or topic), after `ensure_author_can_post/3` unless `join: false` (for an author who may only post where they already can). Idempotent and best-effort: always `:ok`. `opts[:auto_boost_at]` dates the boost (eg. when the post was first published).

# `check_topic_requirement`

`:ok`, or `{:error, :topic_required}` when a topic is required and the post resolved to something else.

# `default_boundary`

The boundary for a post placed in `context` (a group or topic) when the source doesn't set one: as the group shares its posts, else public.

# `ensure_author_can_post`

Makes `author` a member of the group (`group_id`, else `context`) and allows it to post in `context`, so a post it publishes there reaches the feed. Idempotent. Always `:ok`: a failure is warned, and the post is still published.

# `find_topic_for`

The topic of a loaded `group` for a category from elsewhere (eg. a WordPress category), `%{name:, slug:}`: found by its slug, else by its name (see `find_topic_in_group/2`). Returns `{:topic, topic}`, or `nil`.

Both are tried since a topic made here from a category is named after it, while its username may differ from the category's slug (eg. it was taken).

# `find_topic_in_group`

The topic of a loaded `group` matching `slug`: `{:topic, topic}`, or `nil`.

It matches the topic's username first, then a name that slugifies to the same `slug`, only when exactly one does (a username can carry a suffix, and two names can slugify alike, so it doesn't guess).

# `get_or_create_topic_for`

The topic of a loaded `group` for a category from elsewhere (`%{name:, slug:}`, see `find_topic_for/2`), made in the group by `creator` when there is none. Returns `{:ok, topic, :found | :created}`, or an error.

# `may_join_to_post?`

Whether `user` may have a program place their own posts anywhere in `group` (making them a member and allowing them to post in its topics, see `ensure_author_can_post/3`): someone who manages the group (`Bonfire.Classify.group_manager?/3`: its creator or moderators), or who moderates the instance (`:mediate` on `:instance`, as moderation checks elsewhere ask).

# `publish_opts`

The publish opts that place a post in `context` (a group or topic): its `context_id:`, and a mention of it so the post reaches its feed. None without a context.

# `resolve_context`

Where a post goes: `{:topic, topic}`, `{:group, group}` or `{:no_context, nil}`.

- `target_id` is a topic: that topic.
- `target_id` is a group: its topic matching `topic_slug` (see `find_topic_in_group/2`), else the group.
- no `target_id`: the topic whose username is `topic_slug`, in any group, else nowhere.

# `topic?`

Whether a category is a topic.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
