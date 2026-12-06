# `ActivityPub.Safety`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/safety.ex#L2)

How far a document is to be trusted, as the `authenticated` field of `ActivityPub.Object` says it: whether somebody vouched for it, and by what.

The values (in the order of their rank, which is the order of the Postgres enum behind the field):

  * `nil`: nothing recorded
  * `:unverified`: checked, no usable proof, nothing fetched
  * `:unfetchable`: we asked the origin and could not reach it
  * `:embedded`: it sits in a document its actor vouched for, but names no owner itself, so the signature is not taken as the owner's
  * `:http_signature`, `:ld_signature`, `:integrity_proof`: signed by its actor
  * `:fetched`: we fetched it from its origin

# `accept_invalid?`

Whether a delivery with a signature that does not hold, and nothing else that vouches for it (an HTTP signature still invalid once the key is fetched again, or a broken proof or LD signature with no valid HTTP signature), which its origin does not serve either, is accepted anyway: `incoming_signatures: [invalid: :accept]`. `:reject` (the default) refuses it.

# `accept_unsigned?`

Whether a delivery with no signature of any kind (no HTTP signature, no proof, no LD signature), which its origin does not serve either, is accepted anyway: `incoming_signatures: [unsigned: :accept]`. `:reject` (the default) refuses it.

# `authentication`

How a document came to be vouched for, as `{authenticated, signed_by}`, from the options its handling carries:

  * `authenticated:` and `signed_by:`, when the receiving path says how and by whom
  * otherwise by how it arrived, see `by_arrival/1`

# `author_signature`

Whether a document as it reached us carries its author's own signature, one that holds wherever it is passed on to (unlike the HTTP signature of its delivery): `{:ok, :integrity_proof}` or `{:ok, :ld_signature}` once checked, `{:none, :no_signature}` with neither, or why it does not hold.

With the `authenticated` value its delivery was accepted by, nothing is checked again when that was this signature.

# `broken_signature?`

Whether a result of `author_signature/2` is evidence against the document: a proof (FEP-8b32) or LD signature that does not hold, as opposed to none, or one we cannot check (a key we cannot find, a cryptosuite we do not support), which counts as none.

# `by_arrival`

What how a document arrived says on its own: `:fetched` when we fetched it from its origin (`already_fetched:`), `:unverified` when it was delivered (`from_inbox:`) and nobody vouched for it, otherwise `nil`: ours, or by no delivery.

# `by_signature?`

Whether a value of `authenticated` names a signature of the actor's: a proof, an LD signature, or the HTTP signature of the delivery.

# `newer?`

Whether a copy of a document is provably newer than the one we hold, by `updated`, else `published`. `false` when either has no date.

# `object_authentication`

The same for the object a `Create` carries, which has its own, from `object_authenticated:` and `object_signed_by:`.

# `older?`

Whether a copy of a document is provably older than the one we hold, by `updated`, else `published`. `false` when either has no date.

# `partly_invalid`

What is done with a delivery that is partly invalid: one signature holds and another does not. Its HTTP signature holds, which is always its author's own server's (one by anybody else is not counted as valid, see `ActivityPub.Web.Plugs.MappedSignatureToIdentityPlug`), but its proof or LD signature does not (`broken_signature?/1`): `incoming_signatures: [partly_invalid: ...]`.

  * `:accept` (the default): accepted on the HTTP signature, as Mastodon does with a broken LD signature, so a server whose proofs are broken but whose HTTP signatures work keeps federating. FEP-8b32 says a proof "MUST be given precedence over HTTP signature", which this does not do
  * `:refetch`: the copy its origin serves instead, refused when it serves none
  * `:reject`: refused

# `replaces?`

Whether a copy of a document should replace the one we hold, as `incoming_data` with the `incoming_authenticated` value it arrived with, against the stored `%ActivityPub.Object{}`.

  * a copy held signed by its author (its proof or LD signature kept, `data_received`) is replaced only by a copy signed by its owner too, with the same type and owner (`attributedTo`, or `actor` for an activity), and provably newer: so a server that changes hands, or goes on serving something else, can't rewrite it with an unsigned copy. Deleting it is not this rule's
  * a copy somebody vouched for replaces one nobody did unless it is provably older: its date (`updated`, else `published`) before the stored copy's
  * over one somebody vouched for, only a provably newer one replaces: an equal date, or no date on either, keeps the one we hold, so an older copy replayed in a fresh envelope can't put back what an edit replaced
  * a copy nobody vouched for never replaces one somebody did, and replaces another such copy only when it is provably newer
  * an identical copy, with the same value, has nothing to replace

# `vouched?`

Whether a value of `authenticated` says somebody vouched for the document (anything but `nil`, `:unverified` and `:unfetchable`).

# `vouched_by_signature`

Whether `received`, somebody else's activity as it reached us, is vouched for by its author's own proof or LD signature (`author_signature/2`), for whoever passes it on unchanged (a group relaying it, inbox forwarding): `{:ok, :integrity_proof | :ld_signature}`, `{:none, :no_signature}`, or why it does not hold.

`stored` is that activity as we hold it (an `ActivityPub.Object`). Accepted by its proof or signature, nothing is checked again. Accepted another way (its HTTP signature, which does not cover what is passed on), it is checked now, and when it holds, `stored`, and its object when that is the same author's, are marked as vouched for by it, so it is checked once whoever asks. Either way, `received` is then stored with `stored` as its original (`data_received`) when it has none, so whatever passes it on later (a retried publish, a relay after review) reads it from the row.

# `with_author_signature`

The options for handling `document`, as it reached us (delivered or fetched), once its own proof or LD signature is checked (`author_signature/2`): `{:ok, opts}` with `authenticated:` that signature and `data_received:` the document when it holds, so the row says so and keeps the document as it arrived; `{:ok, opts}` unchanged when it has neither; otherwise why it does not hold, for the caller's own policy (`broken_signature?/1`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
