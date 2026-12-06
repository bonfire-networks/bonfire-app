# `Bonfire.API.MastoCompat.Test.MastoSchema`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/testing/masto_schema.ex#L3)

Checks a Mastodon API response entity the way clients read it, for use in tests.

`assert_masto_entity/2` checks two things and flunks with every problem it finds:

- the entity matches its schema (eg. `"Status"`, `"Account"`) in the vendored Mastodon OpenAPI spec (`priv/specs/mastodon-openapi-abraham.json`, see the README there): required fields present, JSON types right, formats (`date-time`, `uri`) valid;
- the fields that clients decode without a default are not null, even where the spec allows null (see `Bonfire.API.MastoCompat.Test.MastoClients`). This also checks the entities nested in it (a Status's account and reblog).

# `assert_masto_entity`

Flunks unless `json` (a decoded response entity) matches the `entity` schema of the Mastodon spec and has no null client-required fields. Returns `json`, so it can sit in a pipeline.

# `assert_masto_response`

Flunks unless `json` (a decoded response body) matches the 200 response schema the Mastodon spec gives for `method` and `route` (a Phoenix route template, eg. `"/api/v1/statuses/:id"`, matched against the spec's paths whatever its parameters are named). A list response has each item checked. Returns `json`, or `:no_schema` when the spec has no such route, or no 200 JSON schema for it, or one that isn't an entity or a list of entities.

# `validate_masto_schema`

Validates `json` against the `entity` schema of the Mastodon spec only (no client checks). Returns `{:ok, casted}` or `{:error, %JSV.ValidationError{}}`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
