# `Bonfire.UI.Social.PostContentSEO`
[🔗](https://github.com/bonfire-networks/bonfire_ui_social/blob/main/lib/views/threads/post_content_seo_helper.ex#L1)

Builds meaningful page metadata (title, description, image) for post/discussion
pages, so sharing a post to X, Mastodon, Slack, etc. shows the actual content
rather than the generic instance defaults.

Most Bonfire posts have neither a `title` nor a `summary` (the latter is only
the content-warning field) — only an `html_body` — so without these fallbacks
the OpenGraph/Twitter tags would always degrade to the instance name.

Used by the `SEO.*.Build` protocol implementations in `post_content_seo.ex`.

# `author`

Display name of the post's author.

# `author`

# `creator`

The post's creator (subject) from whichever association is loaded.

# `description`

Post summary, or a plain-text truncated excerpt of the body as fallback.

# `title`

Post title, falling back to the thread name, then to `Post by {author}`.

# `title`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
