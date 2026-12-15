# `Bonfire.Social.PostContents`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/post_contents.ex#L1)

Query, manipulate, and federate post contents. See also `Bonfire.Social.Posts` for directly handling posts.

Context for `Bonfire.Data.Social.PostContent` which has the following fields:
- name (eg. title)
- summary (eg. description)
- html_body (NOTE: can also contain markdown or plaintext)

# `all_text_content`

# `ap_prepare_object_note`

Prepare an outgoing ActivityPub Note object for publishing.

Carries the post's own content only; callers add the object's media with `Bonfire.Files.ap_merge_media/2`.

# `ap_receive_activity`

# `ap_receive_attrs_prepare`

# `ap_receive_update`

# `base_query`

Returns the base query for post contents.

## Examples

    iex> Bonfire.Social.PostContents.base_query()
    #Ecto.Query<from p0 in Bonfire.Data.Social.PostContent>

# `cast`

Given a changeset, post content attributes, creator, boundary and options, returns a changeset prepared with relevant attributes and associations.

## Examples

    iex> attrs = %{name: "Test Post", html_body: "Content"}
    iex> creator = %Bonfire.Data.Identity.User{id: "01FXYZ123ABC"}
    iex> boundary = "public"
    iex> opts = []
    iex> changeset = %Ecto.Changeset{}
    iex> Bonfire.Social.PostContents.cast(changeset, attrs, creator, boundary, opts)
    #Ecto.Changeset<...>

# `changeset`

Creates a changeset for a PostContent struct.

## Examples

    iex> attrs = %{name: "Test Post", html_body: "Content"}
    iex> Bonfire.Social.PostContents.changeset(%Bonfire.Data.Social.PostContent{}, attrs)
    #Ecto.Changeset<...>

# `diff`

# `edit`

# `editor_output_content_type`

# `get`

Given a post content ID, returns the corresponding post content.

## Examples

    iex> Bonfire.Social.PostContents.get("01FXYZ123ABC")
    %Bonfire.Data.Social.PostContent{id: "01FXYZ123ABC", ...}

# `get_versions`

# `get_versions_diffed`

# `indexing_object_format`

# `maybe_detect_languages`

# `maybe_prepare_contents`

Given post content attributes, creator, boundary, and options, prepares the post contents for processing by detecting languages, mentions, hashtags, and urls.

# `merge_with_body_or_nil`

# `no_known_output`

# `one`

Given a set of filters, returns a single post content matching those filters.

## Examples

    iex> Bonfire.Social.PostContents.one(%{name: "Test Post"})
    %Bonfire.Data.Social.PostContent{name: "Test Post", ...}

# `parse_and_prepare_contents`

# `prepare_remote_content`

Given attributes of a remote post (with resolved `:mentions`/`:hashtags` maps), prepares it for processing by detecting languages, and rewriting mentions, hashtags, and urls

# `prepare_text`

# `query`

Given a set of filters, returns an Ecto.Query for matching post contents.

## Examples

    iex> Bonfire.Social.PostContents.query(%{name: "Test Post"})
    #Ecto.Query<from p0 in Bonfire.Data.Social.PostContent, where: p0.name == ^"Test Post">

# `query_base`

# `sanitise_edit`

The `name`, `summary` and `html_body` of post content `attrs` with markup that would run removed, as an edit stores them; other keys are left as they are. `sanitise` is an import source's choice for the body (see `Text.maybe_sane_html/2`), nil for the usual one. Limitation: it sanitises what it is given, so it is for content that has not been through publishing's preparation.

# `search_query`

Performs a search query on post contents based on the given text.

## Examples

    iex> Bonfire.Social.PostContents.search_query("test", %{})
    #Ecto.Query<from p0 in Bonfire.Data.Social.PostContent, ...>

# `translate`

Translates the translatable fields of a post content to the target language.

Extracts non-empty `:name`, `:summary`, and `:html_body` fields and translates them
using batch translation for efficiency. Uses `format: :html` for `html_body`.

## Options
  * `:source_lang` - Optional source language code (auto-detected if not provided)
  * Other options are passed through to the translation adapter

## Examples

    iex> translate(%{post_content: %{name: "Hello", html_body: "<p>World</p>"}}, "es")
    {:ok, %{name: "Hola", html_body: "<p>Mundo</p>"}}

# `unless_repeating`

An incoming `summary`, unless it only repeats the start of the post's title or body. Mbin gives each thread a `summary` of its title cut short and its #tags, for software that shows `summary` but not `name`; shown here under the title, it says the title twice.

Compared as plain text: the summary, without its trailing hashtags and its last few characters (where it was cut, and whatever marks the cut, eg. `...`), is the start of the title or of the body.

    iex> Bonfire.Social.PostContents.unless_repeating("A long title for... #tag", "A long title for a thread", nil)
    nil
    iex> Bonfire.Social.PostContents.unless_repeating("<p>Its body starts like this… #a #b</p>", nil, "<p>Its body starts like this, then goes on</p>")
    nil
    iex> Bonfire.Social.PostContents.unless_repeating("Content warning: spoilers", "A long title for a thread", "<p>Its body</p>")
    "Content warning: spoilers"

# `unless_repeating_title`

An incoming reply's `name`, unless it only repeats the title of what it replies to. NodeBB puts the topic's title as `name` on every reply, so shown under the reply it says the thread's title again. A leading "Re: " and surrounding whitespace are ignored when comparing.

    iex> Bonfire.Social.PostContents.unless_repeating_title("Cant edit posts", "Cant edit posts")
    nil
    iex> Bonfire.Social.PostContents.unless_repeating_title("Re: Cant edit posts ", "Cant edit posts")
    nil
    iex> Bonfire.Social.PostContents.unless_repeating_title("Another title", "Cant edit posts")
    "Another title"
    iex> Bonfire.Social.PostContents.unless_repeating_title("Cant edit posts", nil)
    "Cant edit posts"

# `versioning_enabled?`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
