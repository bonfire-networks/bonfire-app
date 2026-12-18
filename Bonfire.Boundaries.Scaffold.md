# `Bonfire.Boundaries.Scaffold`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/scaffold/scaffold.ex#L1)

Provides functions to create default boundary fixtures for the instance, for users, and for other actors.

⚠️ The row-building itself lives in `Scaffold.Users`, which is a misnomer: nothing in it is specific to users, it turns a config map of circles/ACLs/grants/controlleds into rows for whatever caretaker it is handed. `create_missing_boundaries_by_stereotype/3` below feeds it a Category or a remote author. Extracting that into its own module is worth doing the next time something else needs it, rather than now.

# `create_default_boundaries`

# `create_missing_boundaries`

# `create_missing_boundaries_by_stereotype`

Creates the boundaries an actor needs for one use, if it does not have them yet, and returns the ACLs it created (`[]` when it had them all). On demand rather than up front, because most actors never need most of them, and scaffolding them all for every actor is rows nobody uses.

`stereotypes` are keys of a config map (`opts[:config_key]`) of circles, ACLs, grants and controlleds, one complete set per stereotype, so they compose without overlapping and each can be created alone:

- `:block_boundaries_by_stereotype` (the default): ONE kind of block. Users are scaffolded with all of these at signup. A Category (group or topic) is an actor with a character of its own and can be blocked like anyone else, but gets them the first time somebody blocks it. `stereotypes` is what the act in hand actually uses, so a silence creates nothing a ban would need and the other way round: `silence_me` is the reverse index kept on whatever is being silenced, while `ghost_them` and `silence_them` are the blocker's OWN lists, which a category needs once it blocks somebody itself, a member ban being exactly that.
- `:actor_shared_boundaries_by_stereotype`: an ACL shared by the objects of one author that arrive from another instance with the same grants (eg. their followers-only posts), created with the first such object (`Bonfire.Boundaries.Acls.prepare_cast/3`).

A circle in an entry that the actor already has (eg. their followers) is used as it is, not duplicated. Doesn't return the ACLs that existed already: use `Bonfire.Boundaries.find_caretaker_stereotypes/3` for those.

# `insert`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
