# `Bonfire.Ghost.API`
[🔗](https://github.com/bonfire-networks/bonfire_ghost/blob/main/lib/ghost/api.ex#L1)

Ghost Content API client.

The Ghost Content API is a read-only API that provides access to published
content on a Ghost site. Authentication is done via a Content API key passed
as a query parameter.

See: https://docs.ghost.org/content-api/

# `client`

Creates a new Req client configured for the Ghost Content API.

## Examples

    iex> client = Bonfire.Ghost.API.client("https://myblog.ghost.io", "abc123")
    %Req.Request{...}

# `get_post_by_id`

Gets a single post by its ID.

## Examples

    iex> Bonfire.Ghost.API.get_post_by_id(client, "abc123")
    {:ok, %{posts: [%{...}]}}

# `get_post_by_slug`

Gets a single post by its slug.

## Examples

    iex> Bonfire.Ghost.API.get_post_by_slug(client, "welcome-to-ghost")
    {:ok, %{posts: [%{...}]}}

# `get_settings`

Gets the Ghost site settings.

## Examples

    iex> Bonfire.Ghost.API.get_settings(client)
    {:ok, %{settings: %{...}}}

# `list_posts`

Lists posts from the Ghost blog.

## Options

  * `:limit` - Number of posts to return (default: 10)
  * `:page` - Page number for pagination
  * `:filter` - Ghost filter string (e.g., "tag:news")
  * `:include` - Related data to include (default: "tags,authors")

## Examples

    iex> Bonfire.Ghost.API.list_posts(client)
    {:ok, %{posts: [...], meta: %{...}}}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
