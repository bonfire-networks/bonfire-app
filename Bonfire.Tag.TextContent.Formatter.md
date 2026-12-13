# `Bonfire.Tag.TextContent.Formatter`
[🔗](https://github.com/bonfire-networks/bonfire_tag/blob/main/lib/text_content/formatter.ex#L5)

# `collect_mentions`

Collects all mention nicks from text using Linkify's parser — no DB or HTTP lookups.

# `extract_trailing_hashtags`

Extracts a trailing line of hashtags, returning `{cleaned_text, hashtag_line}`.

# `linkify`

```elixir
@spec linkify(String.t(), keyword()) ::
  {String.t(), [{String.t(), User.t()}], [{String.t(), String.t()}]}
```

Parses a text and replace plain text links with HTML. Returns a tuple with a result text, mentions, and hashtags.

If the 'safe_mention' option is given, only consecutive mentions at the start the post are actually mentioned.

# `nothing_handler`

# `prefetch_mentions`

Warms the actor cache for remote mentions in parallel. Skips locals and already in-flight fetches.

# `tag_handler`

# `url_handler`

# `url_link_parts`

Gives `{display_text, attrs}` for a bare URL, the same way links in posts are printed. A map of already merged Linkify options is used as is, a keyword list overrides the defaults.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
