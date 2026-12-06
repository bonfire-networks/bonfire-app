# `Bonfire.Me.Profiles`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/profiles.ex#L1)

Shared helpers for profiles (such as the profile of a User or Category)

Context for `Bonfire.Data.Social.Profile` mixin, which has these fields:
- name
- summary
- website
- location (plaintext, see also Geolocation integration for storing GPS coordinates)
- icon: eg. avatar (references a `Bonfire.Files.Media`)
- image: eg. banner

# `changeset`

Casts and validates a profile. With `local: true`, for a profile of ours, a new bio gets its bare URLs, mentions and hashtags linked as a post's body does, in the format the editor of `current_user` writes (as for a post).

# `changeset_simple`

# `fix_profile_name`

Temporary function:
Fixes HTML entities in a profile name by username.

Re-processes the profile through the changeset to decode any HTML entities.

## Examples

    > Bonfire.Me.Profiles.fix_profile_name("username")
    {:ok, %User{}}

# `indexing_object_format`

# `schema_module`

# `set_profile_image`

# `spam?`

# `spam_check!`

# `unset_profile_image`

Unlinks the user's avatar (`:icon`) or banner (`:banner`) by setting the
corresponding `*_id` to `nil`. Does not delete the underlying `Bonfire.Files.Media` row.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
