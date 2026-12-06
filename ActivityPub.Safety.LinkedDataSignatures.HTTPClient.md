# `ActivityPub.Safety.LinkedDataSignatures.HTTPClient`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/linked_data_signatures/http_client.ex#L1)

HTTP client for `JSON.LD.DocumentLoader.RemoteDocument`, used to load `@context` URLs that aren't bundled. Those URLs are chosen by whoever sent the document being verified, so it applies the same checks as the federation HTTP client (`ActivityPub.Safety.ORF`) on every redirect hop, instead of json_ld's default client which has none.

# `client`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
