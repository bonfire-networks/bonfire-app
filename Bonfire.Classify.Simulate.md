# `Bonfire.Classify.Simulate`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/testing/simulate.ex#L2)

# `category`

# `fake_category!`

# `fake_group!`

# `fake_post_in_group!`

Publishes a post in a group, with `opts[:boundary]` as the post boundary, else the group's stored `default_content_visibility`.

The boundary goes in `boundary` with the group in `publish_in`, as `GroupPostTest` publishes: with only `to_boundaries` the post's AP object isn't addressed to Public, so the group never announces it.

# `fake_post_in_topic!`

Publishes a post tagged to a topic/category, mirroring what the composer UI does when posting in a topic context.

# `fancy_fake_category!`

A category plus the identifiers a federation test needs to address or fetch it: its display username, its canonical (AP) URL, and its friendly URL.

Lives here rather than in a dance case so any extension's tests can build one, since the tests that federate a group are not the ones that own Categories.

# `fancy_fake_category_on_test_instance`

Same, but created on the OTHER instance of a dance pair.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
