# `Bonfire.Social.DataMigrations.SeenToAccountBackfill`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/data_migrations/seen_to_account_backfill.ex#L1)

Shared backfill logic that maps user-subject Seen edges to the user's account (deleting on unique conflict). Seen is tracked per-account, so any edge whose `subject_id` is a user is a straggler.

Lives in one place and is called (via `defdelegate`) by the dated migrations that run it, so the original `20260128075255_backfill_seen_to_account` and any re-run needed after new stragglers appear (see issue #2220). Implements the `EctoSparkles.DataMigration` callbacks; `migrate/2` acts on the repo given as `opts[:repo]` (a migration passes its own `repo/0`, so it migrates the database it runs on), else on `Bonfire.Common.Repo`.

# `base_query`

# `config`

# `migrate`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
