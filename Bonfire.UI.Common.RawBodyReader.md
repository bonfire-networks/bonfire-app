# `Bonfire.UI.Common.RawBodyReader`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/raw_body_reader.ex#L1)

Default `Plug.Parsers` body reader for every flavour. 

Stashes the raw JSON payload in `conn.private[:bonfire_raw_body]` for signed-webhook verification (e.g. Ghost's `Bonfire.Ghost.Web.Plugs.VerifyGhostSignature`).

Also delegates to `ActivityPub.Web.Plugs.DigestPlug.read_body/2` so ActivityPub HTTP-signature digests keep working.

The stash is scoped to JSON requests only, so multipart uploads and urlencoded form bodies aren't held in memory unnecessarily.

# `read_body`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
