# `Bonfire.WordPress.Import.WXR`
[🔗](https://github.com/bonfire-networks/bonfire_wordpress/blob/main/lib/import/wxr.ex#L1)

A WordPress export file (WXR, from Tools → Export) as an import source, and the op that imports one of its posts.

The file can be large (a site's whole history in one XML document), so it is read as a stream with `Saxy`, one item at a time. Staging writes each post the import will use to its own file in the staged dir (`posts/<id>.json`) with a light index (`posts_index.jsonl`), each attachment to its own file (`attachments/<id>.json`, so a post's featured image is found by id), and the export's authors to `authors.json`, so materializing and each job read only what they need. Media stays on the site: a post's featured image and a podcast episode's audio are attached as links to where they are, never downloaded.

Saxy skips any DTD and leaves unknown entity references as text, so a crafted file can't expand entities or pull in local files. It also doesn't check namespaces, which matters since real exports use prefixes they never declare (eg. a podcast plugin's `itunes:`).

A post's body comes from the site's REST API (`content.rendered`, after WordPress has run its shortcodes, blocks and paragraphs), fetched for up to 100 posts at a time: the first job of a chunk fetches it and caches every body in the staged dir, and the rest of the chunk reads the cache. When the API can't give a body (the site is down or its API blocked), the post comes in with the export's own body instead, without the block editor's comments, and a failed chunk isn't requested again by its other posts.

# `perform_import`

Imports one staged post, `link` being where it is on the site: reads it and its author from the staged dir, and its body from the site's REST API (cached per chunk), then hands it to `Bonfire.WordPress.Posts.import_post/2` as a normalised post.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
