# `Bonfire.Common.Crypto`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/crypto.ex#L1)

# `decrypt_with_auth_key`

# `encrypt_with_auth_key`

# `encrypt_with_auth_key`

# `sign`

Signs a value with the instance's secret, for an address on a public route that should only answer for what the app itself linked to. Deterministic, so the same address stays cacheable across page renders.

`purpose` names what the signature is for, so that one made for one route is refused by another. `bytes` shortens it (32 when not set).

# `valid_signature?`

Whether `sig` is what `sign/3` gives for the same purpose, value and options.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
