# `Bonfire.OpenID.Provider.ClientApps`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/provider/client_apps.ex#L1)

# `default_scopes`

# `delete_client`

# `get`

# `get`

# `get_by_id`

# `get_client_by_registration_token`

# `get_client_configuration`

# `get_or_new`

# `get_or_new`

# `hash_to_uuid`

Hashes a string and encodes it as a UUID.

    iex> uuid = Bonfire.OpenID.Provider.ClientApps.hash_to_uuid("https://foo.bar")
    iex> Bonfire.OpenID.Provider.ClientApps.uuid?(uuid)
    true

# `id_or_name_to_id`

# `init_test_client_app`

# `list_active_tokens`

# `list_clients`

# `list_scopes`

# `maybe_transform_client_id`

# `new`

# `new`

Define an OAuth client app, providing a name and redirect URI(s)

# `non_admin_scopes`

Every known scope an ordinary client may hold: all of `default_scopes/0` except the `admin:*` ones.

# `prepare_redirect_uri`

# `prepare_redirect_uris`

# `register_dynamic_client`

# `registrable_scopes`

Turns the scopes a client asks for at registration (a list or a space-separated string) into the scopes it gets.

Only known scopes are kept. When none are asked for (or none is known), `fallback` applies. `admin:*` scopes are kept only with `allow_admin: true`; even then a user can only authorize them when an instance admin (see `Bonfire.OpenID.authorized_scopes/1`).

# `scopes_maps`

# `scopes_structs`

# `update_client`

# `update_client_configuration`

# `update_redirect_uris`

# `update_scopes`

# `uuid?`

Returns true if the given string is a UUID.

    iex> Bonfire.OpenID.Provider.ClientApps.uuid?("b0f15e02-b0f1-b0f1-b0f1-b0f15eb0f15e")
    true
    iex> Bonfire.OpenID.Provider.ClientApps.uuid?("https://foo.bar")
    false

---

*Consult [api-reference.md](api-reference.md) for complete listing*
