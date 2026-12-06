# `Bonfire.UI.Posts.Benchmark`
[🔗](https://github.com/bonfire-networks/bonfire_ui_posts/blob/main/lib/benchmark.ex#L1)

Benchmarks for the different ways a post page and its comments can be served.

Run from iex (make sure you have seed data or call `setup_posts/0` first):

    Bonfire.UI.Posts.Benchmark.post_page()

The scenarios compared:

- `:browser` pipeline — full render for an authenticated user (no cache)
- `:browser_or_cacheable`, dead render uncached — unauthenticated with ?cache=skip
- `:browser_or_cacheable`, cache miss — first unauthenticated request,
  LiveView dead render, writes to the StaticGenerator disk cache
- `:browser_or_cacheable`, disk cache hit — subsequent unauthenticated
  request served by Plug.Static from `priv/static/public`
- `:browser_or_cacheable`, memory cache hit — same URL after being promoted
  to Cachex by MaybeStaticGeneratorPlug (threshold must be set)

Each scenario is run for every input (post with N comments).

# TODO with CDN:
- `/post_comments/:id` (CDN-cacheable), cache miss — first unauthenticated
  request through `:cacheable` + `CacheControlPlug`
- `/post_comments/:id`, disk cache hit — served from static disk cache

# `post_page`

# `setup_posts`

Creates one post per comment count and returns `{user, account, inputs_map}` where
`inputs_map` is `%{"N comments" => post_id}` suitable for passing to Benchee as `inputs:`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
