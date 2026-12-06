# `ActivityPub.Federator.Worker.ReceiverHelpers`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/federator/workers/helpers/receiver_helpers.ex#L1)

Shared helpers for all incoming federation receiver workers.

Provides shared `perform/1` and `maybe_process_unsigned/2` logic for
handling incoming AP docs, including unsigned and unverified cases.

## Verification cascade

When an activity arrives without a valid HTTP signature, verification
is attempted in this order:

1. Check for an object integrity proof (FEP-8b32) in the body. It goes first because
   the FEP gives it precedence over an HTTP signature, and because it needs nothing
   fetched but a key we usually hold
2. Re-fetch the actor's public key and re-validate the HTTP signature
3. Check for a Linked Data Signature (RsaSignature2017) embedded in the body
4. Re-fetch the activity from its source URI
5. Accept anyway, as `config :activity_pub, :incoming_signatures` says: `unsigned:`
   when nothing signed it (`ActivityPub.Safety.accept_unsigned?/0`), `invalid:` when
   a signature did not hold (`ActivityPub.Safety.accept_invalid?/0`). Both refuse by
   default

A proof or LD signature that does not verify goes on to the rest. One we cannot
check counts as none.

## Over an HTTP signature

A proof or LD signature in the body is checked too (FEP-8b32: "Recipients of an
object SHOULD perform proof verification if it contains integrity proofs"), so what
is stored says it vouched for the document (`authenticated:`), and whoever passes it
on need not check it again. One that does not hold makes the delivery partly
invalid, handled as `ActivityPub.Safety.partly_invalid/0` says: accepted on the
HTTP signature by default, refetched from its origin, or refused.

## What is kept for an admin

Federation Status shows a job's cancel message and its notes (`ActivityPub.Federator.Worker.note/3`). A refusal names the signature reasons in its cancel message. An activity accepted with something worth a look (a proof or signature that does not hold or cannot be checked, one over part of it only, accepted anyway by config) gets a `signature:` note for each. Plainly unsigned or fully signed, nothing is noted, so most jobs write nothing more.

## Usage

    defmodule ActivityPub.Federator.Workers.ReceiverMentionsWorker do
      use ActivityPub.Federator.Worker, queue: "federator_incoming_mentions"
      @impl Oban.Worker
      def perform(job), do: ActivityPub.Federator.Worker.ReceiverHelpers.perform(job, :mentions)
    end

# `maybe_process_unsigned`

Handles unsigned or unverified incoming AP docs.

Attempts an integrity proof first, then HTTP signature re-validation, then
Linked Data Signature verification, then falls back to refetching the
activity from source.

`job`, the Oban job handling it, is where what is worth a look about its signatures is noted (see the moduledoc).

# `perform`

Handles incoming AP doc jobs for all receiver queues.

The `type` argument is an atom indicating the queue type:
`:mentions`, `:follows`, `:verified`, `:unverified`, etc.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
