# `ActivityPub.Safety.Encryption`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/encryption.ex#L1)

Provides encryption and decryption functionality using RSA keys managed by ActivityPub.Safety.Keys.

NOTE: not used at the moment, simply intended as a proof-of-concept

# `decrypt`

Decrypts data for a given actor using their private key.

## Parameters
  - encrypted_data: The data to decrypt (binary)
  - actor: The Actor struct with private keys

## Returns
  - {:ok, decrypted_data} on success
  - {:error, reason} on failure

# `encrypt`

Encrypts data for a given actor using their public key.

## Parameters
  - data: The data to encrypt (binary or string)
  - actor: The Actor struct or AP ID of the recipient

## Returns
  - {:ok, encrypted_data} on success
  - {:error, reason} on failure

---

*Consult [api-reference.md](api-reference.md) for complete listing*
