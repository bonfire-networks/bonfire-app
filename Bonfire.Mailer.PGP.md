# `Bonfire.Mailer.PGP`
[🔗](https://github.com/bonfire-networks/bonfire_mailer/blob/main/lib/pgp/pgp.ex#L1)

Opportunistic PGP/MIME encryption for outgoing emails.

When enabled, looks up PGP public keys for each recipient via WKD and
keyservers. Recipients with keys get individually-encrypted emails.
Recipients without keys are grouped into one plain email preserving
their To/CC/BCC roles.

# `prepare_deliveries`

Partitions and prepares email deliveries, encrypting where possible.

Returns a list of `%Swoosh.Email{}` structs ready to deliver:
- One per recipient who has a PGP key (individually encrypted)
- One for all recipients without keys (plain, preserving To/CC/BCC roles)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
