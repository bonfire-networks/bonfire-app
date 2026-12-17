# `Bonfire.Boundaries.Scaffold.Instance`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/scaffold/instance.ex#L1)

Provides functions to create default boundary fixtures for the instance.

# `activity_pub_circle`

# `admin_circle`

# `allow_federation_circle`

# `custom_acl`

# `fixtures`

Prepares and returns the fixtures for ACLs, circles, verbs, named entities, and grants.

# `global_circles`

# `insert`

Prepares fixtures and inserts them into the database.

# `instance_acl`

# `list_verbs`

The verbs a config grant entry (`Bonfire.Boundaries.Grants.grants/0`) gives: a list or map of verbs, or a role's, each as a verb or `{verb, true | false}`.

# `mod_circle`

# `public_global_circles`

# `suggested_profiles_circle`

# `upsert_acls`

Inserts the built-in ACLs and their names, leaving any that already exist as they are.

# `upsert_circles`

Inserts or updates circles in the database.

Useful for migrations when adding new built-in circles. This will:
- Insert the circle records (ignoring if they already exist)
- Add names for the circles
- Set up caretakers (admin circle as caretaker)

# `upsert_verbs`

Inserts or updates the verbs in the database.

# `upsert_verbs_acls_and_grants`

Inserts or updates the verbs, ACLs and grants in the database, from the current config.

Useful for migrations when adding new built-in ACLs or grants. The verbs go first because each grant references one: the grants come from the current config, which can name a verb that a later migration adds, and the grant insert fails without its row.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
