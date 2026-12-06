# `Bonfire.WordPress.Posts`
[🔗](https://github.com/bonfire-networks/bonfire_wordpress/blob/main/lib/posts.ex#L1)

Importing WordPress posts, wherever they come from: an export file (`Bonfire.WordPress.Import.WXR`), and later the site's REST API or a ping from it. Each source turns what it has into a normalised post and calls `import_post/2`, as Ghost's sync, webhooks and embed all go through `Bonfire.Ghost.EmbedHelper.import_article/2`.

# `post`

```elixir
@type post() :: %{
  :title =&gt; String.t() | nil,
  :link =&gt; String.t(),
  :published_at =&gt; DateTime.t() | nil,
  :html =&gt; String.t() | nil,
  :author =&gt;
    %{
      optional(:id) =&gt; String.t() | integer() | nil,
      optional(:login) =&gt; String.t() | nil,
      optional(:email) =&gt; String.t() | nil,
      optional(:display_name) =&gt; String.t() | nil
    }
    | nil,
  optional(:password_protected?) =&gt; boolean(),
  optional(:categories) =&gt; [%{name: String.t(), slug: String.t() | nil}],
  optional(:media) =&gt; [
    %{
      url: String.t(),
      media_type: String.t() | nil,
      alt: String.t() | nil,
      primary?: boolean()
    }
  ]
}
```

A WordPress post, whatever it came from:
- `title`: the post's title
- `link`: where it is on the site, kept as the imported post's canonical URL
- `published_at`: when it was published there (a `DateTime`), or nil
- `html`: its body as the site renders it, not yet sanitised
- `author`: `%{id:, login:, email:, display_name:}` from the site, or nil when it has none (eg. a deleted account). An export gives all four; the site's REST API only `id`, its author id there
- `password_protected?`: true when the site only shows it behind a password (its REST API says so in `content.protected`), so it's refused
- `media`: its media files on the site, each `%{url:, media_type:, alt:, primary?:}` (`primary?` for its featured image), attached as links to where they are, never downloaded. One that is an upload on the site (with a `wp_id:`, see `images`) comes in as that upload's `Media`
- `images`: the uploads its body shows (from an export, which lists them), each `%{wp_id:, url:, width:, urls:, srcs:, media_type:, alt:, caption:, description:}`: shown at `url` (the largest size it shows), `urls` being every size the upload has and `srcs` each `src` that shows it in the body. Each upload is one `Media` whatever posts show it, at the largest size any of them shows, and each `src` is replaced by its `Media`'s URL, so the post shows it once, where it is (see `Bonfire.Files.inline_url/1`)
- `categories`: its categories on the site, each `%{name:, slug:}`, in the site's order, which place it in topics when it's imported into a group (see `import_post/2`)

# `author`

The user to import a post as: the user here for its author, else the person importing (a post with no author, or one whose author is neither known nor has an email).

An author with an email (as an export gives them) is found or made by it (see `Bonfire.Me.Users.get_or_create_for_external_author/3`), and recorded as the author with their id on `site` (see `Bonfire.WordPress.Identities`). An author with only an id (as the site's REST API gives them) is the user recorded for that id on `site`, if any.

# `author_counts`

How many of `authors` (`%{login:, email:, display_name:}`, each with an email) would get a `new:` user here, and how many already have an `existing:` account with their email, without making any: for saying so before importing. One lookup per author.

# `can_post_in?`

Whether `user` can post in `group_or_id` (a group or topic, or its id), as when they post there themselves: `Bonfire.Boundaries.can?(user, :tag, group)`, the check `Bonfire.Social.Tags` makes before putting a post in a group.

# `ensure_authors`

Makes sure each of `authors` (`%{id:, login:, email:, display_name:}`) has a user here, as `author/3` would when importing their posts, so an import can say up front who it created, and records each as the author with their id on `site`. Returns the users `created:` and the ones whose email `matched:` an existing account. Authors without an email are left out: their posts are the importer's.

# `ensure_topics`

Makes sure the group `group_id` has a topic for each of `categories` (`%{name:, slug:}`, as `import_post/2` takes them), made by `creator` when it hasn't, so each post's job only has to find them. Topics are made only if `creator` may make topics in the group (`Bonfire.Classify.can_create_topic?/2`, as when making one by hand); the ones that would have been made are counted as `not_created:`. Returns the topics `created:` and `found:`, and that count. A topic id as `group_id` gets nothing made: posts go into that topic.

# `hide_gone`

Hides the posts imported from `site` whose link isn't among `published` (the links of every post the site publishes, see `Bonfire.WordPress.API.published_links/1`), as Ghost does with an article unpublished or deleted: out of the feeds, with its replies and likes kept, by its creator here (see `Bonfire.Posts.retract_imported/2`). A sync shows it again when the site publishes it again. Returns how many were hidden.

An empty `published` hides nothing, since a site that answers with no posts at all is more likely broken than emptied.

# `import_post`

```elixir
@spec import_post(post(), Keyword.t()) :: {:ok, any()} | {:error, any()}
```

Imports one WordPress post: as the user here for its author (made by email, or found by their author id on `site:`, see `author/3`), else as `current_user:` (the person importing), with its embedded players kept as links, its body sanitised, backdated to `published_at`, and recorded as coming from `link` (see `Bonfire.Posts.publish_imported/3`). Other `opts` (eg. `boundary:`) go to the publish; posts are public unless they say otherwise.

A post already imported from `link` is left as it is, unless `update: true` (as a sync passes): then its title and body become the site's, overwriting an edit made here, and it's placed where its categories now say.

With `post_into_group:` (a group's or topic's id), the post goes into that group: into the topic its first category has there, boosted into the topics of its others, else into the group itself, shared as the group shares its posts. Topics are found, never made here (see `ensure_topics/3`). The author is made a member, and allowed to post in each topic (see `Bonfire.Classify.Routing.ensure_author_can_post/3`).

# `imported_links`

The links among `links` that a post here was already imported from, as a `MapSet`, in one query (see `Bonfire.Posts.publish_imported/3`, which records each post's link).

# `redir_storage`

The name `/files/redir/<name>/…` uses for `site`'s files (see `Bonfire.Files.redir_url/2`), eg. `blog-example-com`, or nil.

# `register_redir_storage`

Makes `site`'s files reachable through `/files/redir/<redir_storage(site)>/…`, as a lookup of each `Media` (instance config, see `Bonfire.Files.redir_url/2`). Left as it is when the name is already configured, eg. once the files are stored here and it stands for this instance's storage.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
