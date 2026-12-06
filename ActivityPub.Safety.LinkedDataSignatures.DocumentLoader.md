# `ActivityPub.Safety.LinkedDataSignatures.DocumentLoader`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/linked_data_signatures/document_loader.ex#L1)

Custom JSON-LD document loader that serves bundled context files for common fediverse contexts, avoiding network requests during signature verification.

Falls back to HTTP fetching for unknown contexts.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
