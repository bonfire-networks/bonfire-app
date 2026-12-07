# `Bonfire.Files.RemoteChecks`
[🔗](https://github.com/bonfire-networks/bonfire_files/blob/main/lib/remote_checks.ex#L1)

Checks on a file fetched from a URL that run before the whole file is downloaded, so a refused file costs a few headers or one chunk of bandwidth instead of the whole body.

The checks cannot be trusted alone, as a server can say anything in its headers, so the same checks run again on the whole file once it is downloaded. These ones save bandwidth and time.

A definition is a `Bonfire.Files.Definition` module (its `allowed_media_types/0` and `max_file_size/0` apply). With `nil`, no definition was given and the one that applies is chosen after the download from the type found in the bytes (see `Bonfire.Files.definition_module/2`), so the types and the largest size of all of them apply until then.

# `accept_header`

The `Accept` header of a fetch for this definition: the types it allows, or `*/*` for a definition that allows every type. With `nil`, the types of all the definitions.

# `allowed_media_types`

The media types a fetch for this definition accepts: its own, or those of all the definitions when it is `nil`.

# `check_declared_size`

Refuses a size declared over `max` bytes (a number, or `:all` for no limit): a number, as an attachment declares its size, or the response headers' `content-length`. A length that is missing or is not a number passes: the size counted as the body arrives is the real limit.

# `check_headers`

Checks the status and headers of a response against a definition. Returns:

- `:ok`: the Content-Type is one the definition allows
- `:sniff`: the Content-Type is a fallback one (one that a misconfigured server sends for any file, see the `:remote_fallback_content_types` config) and the first bytes of the body must tell
- `{:error, reason}`: `{:unexpected_status, status}` for a status other than 200, or the refusals of `Bonfire.Files.file_type_not_allowed/1` and `Bonfire.Files.file_too_large/1`

The type is compared after its parameters are removed and its case lowered, and after the aliases that servers send (`image/jpg`, `audio/wave`…) are mapped to the type they are an alias of.

# `max_file_size`

The size over which a fetch for this definition is refused: its own, or the largest of all the definitions when it is `nil`.

# `sniff`

Checks the first bytes of a file being downloaded, written to `path`, the way the whole file is checked once it is downloaded: its type against the definition's (or, with `nil`, the definition is chosen from the type, see `Bonfire.Files.definition_module/2`), and for an image the pixels it declares and, for an image definition, the size of an animated PNG against the box.

Returns `{:ok, definition}` (the one given, or the one chosen, `nil` when none was given and the bytes cannot say) or `{:error, reason}`. A head that cannot be read (too short, or the detector failed) is no verdict and not a refusal: the checks on the whole file decide.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
