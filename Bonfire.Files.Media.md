# `Bonfire.Files.Media`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/media.ex#L2)

# `t`

```elixir
@type t() :: %Bonfire.Files.Media{
  __meta__: Ecto.Schema.Metadata.t(),
  activities: Ecto.Schema.has_many(Bonfire.Data.Social.Activity.t()),
  activity: Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil,
  activity_ids: [String.t()] | nil,
  boost_count: integer() | nil,
  caretaker: Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil,
  controlled: Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t()),
  creator: Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil,
  creator_id: Needle.UID.t() | nil,
  deleted_at: DateTime.t() | nil,
  file: Entrepot.Ecto.Type.t() | nil,
  holds: Ecto.Schema.has_many(Bonfire.Files.Hold.t()),
  id: Needle.UID.t() | nil,
  like_count: integer() | nil,
  media_type: String.t() | nil,
  metadata: map() | nil,
  newest_activity:
    Ecto.Schema.belongs_to(Bonfire.Data.Social.Activity.t()) | nil,
  newest_activity_id: String.t() | nil,
  object_count: integer() | nil,
  path: String.t() | nil,
  peered: Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil,
  popularity_score: float() | nil,
  primary_image: boolean() | nil,
  replied: Ecto.Schema.has_one(Bonfire.Data.Social.Replied.t()) | nil,
  reply_count: integer() | nil,
  size: integer() | nil,
  tagged: Ecto.Schema.has_many(Bonfire.Tag.Tagged.t()),
  tags: Ecto.Schema.many_to_many(Needle.Pointer.t()),
  tree: Ecto.Schema.has_one(Bonfire.Classify.Tree.t()) | nil,
  url: String.t() | nil
}
```

## Fields

- `id` (`Needle.UID.t() | nil`)
- `creator` (`Ecto.Schema.belongs_to(Needle.Pointer.t()) | nil`)
- `creator_id` (`Needle.UID.t() | nil`)
- `path` (`String.t() | nil`)
- `file` (`Entrepot.Ecto.Type.t() | nil`)
- `size` (`integer() | nil`)
- `media_type` (`String.t() | nil`)
- `metadata` (`map() | nil`)
- `deleted_at` (`DateTime.t() | nil`)
- `primary_image` (`boolean() | nil`)
- `holds` (`Ecto.Schema.has_many(Bonfire.Files.Hold.t())`)
- `url` (`String.t() | nil`)
- `object_count` (`integer() | nil`)
- `reply_count` (`integer() | nil`)
- `boost_count` (`integer() | nil`)
- `like_count` (`integer() | nil`)
- `popularity_score` (`float() | nil`)
- `activity_ids` (`list(String.t()) | nil`)
- `activities` (`Ecto.Schema.has_many(Bonfire.Data.Social.Activity.t())`)
- `newest_activity_id` (`String.t() | nil`)
- `newest_activity` (`Ecto.Schema.belongs_to(Bonfire.Data.Social.Activity.t()) | nil`)
- `controlled` (`Ecto.Schema.has_many(Bonfire.Data.AccessControl.Controlled.t())`)
- `activity` (`Ecto.Schema.has_one(Bonfire.Data.Social.Activity.t()) | nil`)
- `caretaker` (`Ecto.Schema.has_one(Bonfire.Data.Identity.Caretaker.t()) | nil`)
- `peered` (`Ecto.Schema.has_one(Bonfire.Data.ActivityPub.Peered.t()) | nil`)
- `replied` (`Ecto.Schema.has_one(Bonfire.Data.Social.Replied.t()) | nil`)
- `tagged` (`Ecto.Schema.has_many(Tagged.t())`)
- `tags` (`Ecto.Schema.many_to_many(Needle.Pointer.t())`)
- `tree` (`Ecto.Schema.has_one(Bonfire.Classify.Tree.t()) | nil`)

# `ap_aware_fetch`

Replaces the standard `Unfurl.Fetcher.fetch/2` so that AP objects are detected (and reused) in the same request that would otherwise just fetch HTML.

Falls back to a plain HTTP fetch when the AP path is unavailable — federation disabled, remote isn't an AP server, or the request errored before any HTTP call — otherwise unfurling regular web pages would be impossible on instances with federation off.

# `ap_publish_activity`

# `ap_receive_activity`

# `append_source_url`

On a dedup hit, adds this (slash-normalized) source url to the existing Media's `metadata["urls"]`, where `get_by_url/2` finds it. The url is recorded only because fetching it resolved to this Media (a lookup index, derived data), so any caller may add it: the write skips the boundary check.

# `article_page?`

Whether a link's page says it's an article: an Open Graph `article` type, or a JSON-LD object of one of the `@article_types`.

# `attached_elsewhere?`

Whether an object other than `except_object` has `media` attached. A Media is shared by everything that links its URL (`maybe_fetch_and_save/3` reuses it), so it is deleted only once no other object holds it.

# `create_and_publish`

# `delete`

# `description`

# `embed_iframe?`

Whether a link's oEmbed gives a player to put in an iframe: its `html` has an https iframe, and no `<blockquote>`. An article embed (WordPress and most news sites) is a quote of the post plus an iframe of it, and a social post (TikTok, X) is a quote plus a script: neither plays anything. Some news sites give a `rich` oEmbed that is only an iframe of a card of the article, with no quote: a `rich` one on a page that says it's an article (`article_page?/1`) doesn't play anything either.

# `embed_type?`

Whether a `media_type` (or a media's) is `video/embed` or `audio/embed`: a link preview with a player, which is never a file to play.

# `extract_ap_icon_url`

Resolve an ActivityStreams image value (an actor's `icon` or `image`, a preview, ...) to one URL string, or `nil`.

AS2 lets the value be a URL string, an Image or Link object, or a list of them, and lets an object's `url` be a string, a Link object (with an `href`) or a list too. A list resolves to its largest entry, for the best quality thumbnail.

# `federation_module`

# `file_content_type`

The content type of a link to a file (not a web page), from the metadata fetched for it, or nil.

# `get`

# `get_by_original_hash`

The live Media with a stored file whose original upload had this hash (see `Bonfire.Files.OriginalHash`) (whatever definition made it), as `{:ok, media}`, else `{:error, :not_found}`. Rows from before hashes were recorded are not found.

# `get_by_path`

# `get_by_url`

Finds a Media by a url, matching either the primary `path` (the canonical) or a source url recorded
in `metadata["urls"]`. Tracking params are stripped first, to match how the url was stored.

Lookup order (exact identity first, so a genuinely-distinct page always wins its own anchor and the
slash fallback only fires when the exact form has no anchor of its own):
  1. `get_by_path(url)` — exact match on the stored canonical `path`
  2. `get_by_path(strip_trailing_slash(url))` — catches a `/post`-canonical from a `/post/` lookup
  3. `get_by_source_url(strip_trailing_slash(url))` — the slash-normalized `metadata["urls"]` index

# `get_or_add_media_by_uri`

# `hard_delete`

```elixir
@spec hard_delete(atom(), t(), keyword()) :: :ok | {:error, Ecto.Changeset.t()}
```

Delete an upload, removing any associated files.

# `insert`

# `json_ld_type?`

Whether a link's JSON-LD (one object, or a list of them) has an object of one of `types`. An object's type is its `@type`, as a page gives it, or its `type`, as an ActivityPub object gives it; either can be one type or a list, and a full IRI (`https://schema.org/NewsArticle`) counts as its last segment.

# `many`

# `many_by_urls`

The Media any of `urls` names, as their `path` or among the URLs recorded in their `metadata["urls"]` (eg. every size of an imported upload), in one query using both indexes. No normalising: give each form to match (eg. both schemes).

# `may_modify?`

Whether `user` may update or delete `media`: its creator, an instance admin, or any caller passing `skip_boundary_check: true`.

# `maybe_add_boundary`

# `maybe_fetch_and_save`

# `maybe_save`

# `media_alt`

The author-provided alt text of a media (what an image shows), which is also what AS2 puts in an attachment's `name`.

Greedy (the default) falls back to the label, since a caption still describes the media better than nothing.

# `media_caption`

A one-line caption for a media: its label and alt text (see `media_label_and_alt/1`), else its description, as plain text. Nil when it has none of these.

# `media_label`

# `media_label_and_alt`

# `metadata`

A media's metadata for API clients: the width, height and blurhash its stored file adds (only those: the file's other keys are not for API clients), the media's own keys first, without the tokens an SSO link keeps

# `metadata_image_url`

The cover image a media's metadata offers, in preference order, before `preview_image_url/1` vets it.

Callers that have their own fallback (a UI that can show the media itself) use this and vet the result themselves.

# `og_video_player?`

Whether a link's page gives a video player in its Open Graph: a `video*` type and an https `og:video` URL to put in an iframe (a film's page on IMDb or archive.org is `video.movie` with nothing to play).

# `og_video_url`

A link's Open Graph `og:video` URL, from its media or metadata. Unfurl gives a plain URL, or a map when the page sets `og:video:secure_url`, `og:video:type`… (the https `secure_url` first), or a list when it sets several.

# `one`

# `player_type`

What kind of player a link's page embeds, from the metadata fetched for it: `"Audio"` for an oEmbed of type `audio`, `"Video"` for any other embeddable player (an oEmbed `video`, a `rich` one with an https iframe, an Open Graph video, a PeerTube video), else nil. What a federated link's FEP-8967 `preview` gives as its `type`, so a receiver knows to fetch the player.

# `preview_image_url`

URL of the cover image for a media, resolved from the metadata we fetched for it.

Returns nil when the only candidate is the site's favicon (see `reject_site_icon/2`).

# `preview_worth_saving?`

Whether a link preview's metadata has something to show: its page was served (2xx, or no status known), and it has a title (other than just a URL), a description, an image or an embed.

Takes fresh unfurl output (atom keys) as well as stored metadata (string keys).

# `publish`

# `put`

# `referenced_elsewhere?`

Whether anything other than `except_object` still references `media`: an object it is attached to, an edge pointing at it (eg. a user's alias), or a column that points straight at a Media row (declared by the owning extension in config `[Bonfire.Files.Media, :referenced_by]` as `{schema, [fields]}`, eg. a profile's icon). A Media is shared by everything that links its URL, so whoever deletes it must first check this. Runs one EXISTS query per reference kind (only on delete paths), stopping at the first hit.

# `reject_site_icon`

Discard a candidate cover image that is really the site's favicon.

Some sites publish their favicon as `og:image`; keeping the distinction lets link cards use the compact favicon layout rather than stretching an icon into a cover.

# `reusable?`

Whether `media` can stand for a file that the definition `module` would store: nothing is stored on it (a link to the origin, whose file a job may still store), what is stored was made by that definition (`metadata["module"]`), the definition's versions were added to it, or it has a `max` file to make them from (`Bonfire.Files.AddedVersions.add/2` adds them when the row is used). With no definition (`nil`: it is chosen after the download, from the bytes) any row can.

# `soft_delete`

```elixir
@spec soft_delete(t()) :: {:ok, t()} | {:error, Ecto.Changeset.t()}
```

Delete an upload, removing it from indexing, but the files remain available.

# `stored_file_shared?`

Whether another live Media (not soft-deleted) holds the same stored file as `media`: the same storage and locator id, which the `bonfire_files_media_file_index` covers. Deleting the file of one of them would break the other.

# `twitter_player_url`

A link's Twitter card `twitter:player` URL, from its media or metadata. Unfurl gives a plain URL, or a map when the page sets `twitter:player:width`, `twitter:player:height`…

# `unfurl`

Fetches a URL's preview metadata (OpenGraph, oEmbed, or the AP object it serves) without saving anything. Unfurl gives up on a slow site after a few seconds.

# `unwrap`

# `update`

Updates a media. Only its creator or an instance admin can, unless `skip_boundary_check: true`.

# `update_by`

# `update_file`

Puts a stored file on a row that has none (a link to a remote file), as `insert/4` does for a new row: `attrs[:file]` is what was stored (or the locator of a file already stored), `file_info` is what is known of it. The row keeps its id and its metadata (the file's is merged over it, so a width the attachment declared does not sit beside the measured one), its `media_type` and `size` become those of what was stored, and its `path` the storage locator.

# `visible?`

Whether `opts[:current_user]` (or a guest, when it's nil) may see `media`: its creator, or whoever may see the `Media` itself (when it was published on its own, see `publish/3`) or one of the objects it's attached to. Two indexed queries (the objects it's attached to, then one boundarised `EXISTS` over them and the `Media`), except for its creator. Pass `skip_boundary_check: true` to skip them.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
