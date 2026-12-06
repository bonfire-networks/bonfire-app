# `Bonfire.Federate.ActivityPub.SignatureAlgs`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/signature_algs.ex#L1)

Reads and saves the HTTP signature algorithms an admin orders in the instance settings, as two lists: those used, most preferred first, and those not used. They are saved as changes to ActivityPub's built-in order (`http_signature_algs: [prefer: …, disabled: …]`, see `ActivityPub.Safety.HTTP.Signatures.signature_algs/1`), so what a later release adds to that order still takes its place.

# `labels`

What to call each algorithm, by algorithm, translated: from `http_signature_algs: [labels: …]` in the ActivityPub config.

# `load`

The algorithms this node can sign with, as `[used, not_used]`: used in the order they're preferred in.

# `save`

Saves `[used, not_used]` as the shortest `prefer` that gives the used order back, and the unused ones as `disabled`, in one write. It also clears a `pq_signature_level` set before (from the select this replaces), as a set level is preferred right after `prefer` and would undo moving that level down.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
