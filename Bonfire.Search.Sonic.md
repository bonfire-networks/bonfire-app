# `Bonfire.Search.Sonic`
[🔗](https://github.com/bonfire-networks/bonfire_search/blob/main/lib/adapters/sonic_adapter.ex#L2)

Search adapter backed by Sonic (https://github.com/valeriansaliou/sonic).

## Sonic data model

Sonic has three levels:

    collection / bucket / object_id → searchable text

- **collection** — top-level namespace. Maps to Bonfire's `index_name`
  (e.g. `"test_public"`, `"prod_closed"`). Separates public from private search.
- **bucket** — sub-namespace within a collection. Used for type-based filtering.
  An object is always pushed to `"all"` (for unfiltered search) AND to one bucket per `index_type` value (for tab-filtered search like "Posts" or "Users").
- **object** — a single entry: an ID string + a text blob. No structured fields.

## Bucket strategy

Because Sonic has no facet system, type filtering is implemented via buckets:

    PUSH collection "all"                     object_id  text   ← always
    PUSH collection "Bonfire.Data.Social.Post" object_id text   ← per index_type

On search:
- No `index_type` filter → QUERY the `"all"` bucket
- With `index_type` filter → QUERY the specific bucket

On delete, FLUSHO must mirror all buckets used during PUSH:
    FLUSHO collection "all"                      object_id
    FLUSHO collection "Bonfire.Data.Social.Post"  object_id

## Connections

Each Sonic TCP connection is locked to one mode after `START`. The adapter maintains two supervised connections, one for INGEST and one for SEARCH, each owned by a `Sonix.Connection` that runs commands on it one at a time. Reach them via `with_ingest/1` and `with_search/1`.

## PUSH semantics

PUSH **appends** text — pushing the same object_id twice accumulates words.
`put_documents/2` always does FLUSHO → PUSH per bucket to avoid stale text.

## Writes are immediately queryable

Sonic's in-memory index is updated synchronously on PUSH; TRIGGER consolidate only flushes to disk. No `wait_for_task` or `wait_for_indexing` flag needed.

# `batch_indexing?`

# `connection_opts`

Options for a `Sonix.Connection` in the given mode, read from app config.

# `create_index`

# `index_exists`

# `ingest_commands`

Maps prepared indexable docs into the flat list of Sonic ingest commands
(`FLUSHO`+`PUSH` per doc × bucket). Pure — sends nothing. Public for testing.

# `list_facets`

# `list_searchable_fields`

# `prepare_for_tests`

# `reset_after_tests`

# `set_facets`

# `set_searchable_fields`

# `wait_for_task`

# `with_ingest`

Runs `fun` with the INGEST (or SEARCH) connection, exclusively.

Commands go through `Sonix.Connection` one at a time, because a Sonic command spans a write and a separate read, so concurrent callers sharing a socket would otherwise read each other's responses.

# `with_search`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
