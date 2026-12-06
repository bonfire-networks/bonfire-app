# `Bonfire.Federate.ActivityPub.RepairCorruptedActorPointers`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/repair_corrupted_actor_pointers.ex#L1)

Repairs ap_objects rows where the pointer_id was corrupted by the incoming.ex
`Enums.id(activity) || Enums.id(object)` fallback bug.

Two corruption shapes are repaired:

- Shape A: a non-actor AP object (Add, Video, etc.) was given pointer_id pointing to a
  local character (user, category, group, etc.). Fixed by nulling the pointer_id.

- Shape B: a local actor AP object (Person, Group, etc.) had its pointer_id overwritten.
  Fixed by restoring pointer_id by matching preferredUsername to a known local character.
  Only local rows are candidates, since a username is unique per instance and a remote actor may
  carry the same one. At most one row is repaired per character, since `ap_object.pointer_id` is
  unique and a character with several actor rows would otherwise have them all claim its id.

# `run`

Repairs both shapes in `repo`: a migration passes its own repo, so it repairs the database being migrated (e.g. a second instance's).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
