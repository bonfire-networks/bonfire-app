# `Bonfire.Boundaries.Scaffold`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/scaffold/scaffold.ex#L1)

Provides functions to create default boundary fixtures for the instance, for users, and for other actors.

⚠️ The row-building itself lives in `Scaffold.Users`, which is a misnomer: nothing in it is specific to users, it turns a config map of circles/ACLs/grants/controlleds into rows for whatever caretaker it is handed. `create_missing_block_boundaries/1` below feeds it a Category. Extracting that into its own module is worth doing the next time something else needs it, rather than now.

# `create_default_boundaries`

# `create_missing_block_boundaries`

Creates the boundaries an actor needs for ONE kind of block, if it does not have them yet.

Users are scaffolded with all of these at signup. A Category (group or topic) is an actor with a character of its own and can be blocked like anyone else, but has never had them, so it gets them the first time somebody blocks it. On demand rather than up front, because most categories are never blocked by anyone and scaffolding all of it for all of them is rows on every group and topic ever created.

`stereotypes` is what the act in hand actually uses, so a silence creates nothing a ban would need and the other way round. Each entry in `:block_boundaries_by_stereotype` carries its own complete wiring, so they compose without overlapping: `silence_me` is the reverse index kept on whatever is being silenced, while `ghost_them` and `silence_them` are the blocker's OWN lists, which a category needs once it blocks somebody itself, a member ban being exactly that.

# `create_missing_boundaries`

# `insert`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
