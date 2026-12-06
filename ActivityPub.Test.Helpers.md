# `ActivityPub.Test.Helpers`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/testing/helpers.ex#L1)

# `ap_object_from_outgoing`

# `block`

# `clear_config`
*macro* 

# `clear_config`
*macro* 

# `endpoint`

# `file`

# `follow`

# `following?`

# `get_following_redirect`

GETs `path`, following one 301/302 redirect first if needed (e.g. new-scheme local actors 301 from their legacy username URL to `/pub/<type>/<ULID>`), and returns the conn. Re-dispatches on the ORIGINAL conn so request headers (accept etc) are preserved.

# `get_json_following_redirect`

Like `get_following_redirect/2` but decodes the JSON response.

# `is_blocked?`

# `list_accepts`

# `refresh_record`

# `refresh_record`

# `reject_or_no_recipients?`

# `stripped_object`

# `test_path`

# `user_by_ap_id`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
