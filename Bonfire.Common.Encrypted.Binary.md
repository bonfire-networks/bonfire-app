# `Bonfire.Common.Encrypted.Binary`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/encrypted_binary.ex#L1)

An Ecto field type for a secret: it is encrypted with `Bonfire.Common.Vault` when it is written, and decrypted when it is read, so the column holds only the encrypted bytes. Use it as `field :secret_key, Bonfire.Common.Encrypted.Binary`, on a `:binary` (`bytea`) column.

What the field holds is a `Bonfire.Common.Secret`, which hides itself from `inspect` and from JSON: open it with `Bonfire.Common.Secret.reveal/1` where the secret is used. Writing takes a `Secret` or a binary (which is wrapped when it is cast, so a struct that was just made holds a `Secret` too).

Writing fails while the vault has no key.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
