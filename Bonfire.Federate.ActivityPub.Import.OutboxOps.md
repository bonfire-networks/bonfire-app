# `Bonfire.Federate.ActivityPub.Import.OutboxOps`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/import/outbox_ops.ex#L1)

The import ops for an ActivityPub outbox (posts, and boosts when asked for) and profile, from an account archive or an outbox JSON file, in the op role of `Bonfire.Common.ImportModule`: `Bonfire.Common.Import`'s worker hands each job to `perform_import/3`. The likes and boosts themselves are done by `Bonfire.Social.ImportOps`.

# `count_addressed_to_nobody`

How many of an outbox's posts are addressed to nobody, so they'd come in visible only to the importer: for saying so before importing. Has no side effects.

# `import_from_json`

Import user's outbox from parsed JSON data: queues one job per activity (see `outbox_job/2`), and returns how many were queued, plus the report's notes and what was left out.

# `import_from_json_file`

Import user's outbox (posts and activities) from a JSON file.

## Examples

    iex> import_from_json_file(:outbox, user, "path/to/outbox.json")
    %{ok: 5, error: 1, notes: [], skipped: []}

# `import_profile`

Imports the old account's profile, from its actor document: only what this profile doesn't have yet, never the name, and the avatar and banner from the archive's own copies.

# `outbox_job`

The import job for an outbox's activities (an `ImportModule` job, see `Bonfire.Common.ImportModule.materialize/3`), with the report's notes (posts that come in visible only to the importer) and what's left out (the boosts, unless `include_boosts: true`).

Before that, the old account's actor (`actor:`, from an archive) is created when its server no longer answers, so each post finds its author already known rather than each falling back to the service actor.

# `perform_import`

Imports one outbox activity, for the scope: called by `Bonfire.Common.Import`'s worker for each queued job of an op in `import_ops/0`.

## Examples

    iex> perform_import("outbox_creations_import", activity, current_user: user)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
