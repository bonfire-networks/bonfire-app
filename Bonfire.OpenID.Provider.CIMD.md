# `Bonfire.OpenID.Provider.CIMD`
[🔗](https://github.com/bonfire-networks/bonfire_open_id/blob/main/lib/provider/cimd.ex#L1)

Client ID Metadata Documents (CIMD) support.

When a client_id is an HTTPS URL, fetches client metadata from that URL
rather than requiring pre-registration, per the IETF Internet-Draft for
OAuth Client ID Metadata Documents.

# `cimd_client_id?`

Returns true if the client_id looks like a CIMD URL (HTTPS).

# `fetch`

Fetch and validate a Client ID Metadata Document.
Returns `{:ok, map}` or `{:error, reason}`.
The client record is persisted by the caller via `ClientApps.get_or_new/3`.

# `validate_doc`

Validate a parsed CIMD document against the URL it was fetched from.
Exposed publicly so it can be unit-tested and called from integration points.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
