# `Bonfire.Mailer.PGP.KeyLookup`
[🔗](https://github.com/bonfire-networks/bonfire_mailer/blob/main/lib/pgp/key_lookup.ex#L1)

Looks up PGP public keys for email addresses via WKD and keys.openpgp.org.

Runs WKD advanced, WKD direct, and keys.openpgp.org all in parallel,
returning the first success and cancelling the rest.

# `keyserver_lookup`

# `lookup`

Looks up a PGP public key for the given email address.

Returns `{:ok, key_binary}` if found, `{:error, :not_found}` otherwise.

# `wkd_advanced`

# `wkd_direct`

# `wkd_hash`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
