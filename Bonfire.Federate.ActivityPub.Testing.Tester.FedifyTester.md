# `Bonfire.Federate.ActivityPub.Testing.Tester.FedifyTester`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/testing/tester/fedify_tester/fedify_tester.ex#L3)

Fedify's command line tool as a tester: what Fedify makes of what we serve.

`fedify lookup -r <uri>` fetches a document and prints it as raw JSON (after a few status lines). A URL given on its command line may be a private address, so it reaches the dance's instances with no tunnel. Fedify's CLI cannot act (no command posts, replies or likes), so this tester finds and shows, and follows through its ephemeral inbox (`fedify inbox`, in `FedifyCli.Inbox`), which says what it made of what we deliver to it. That inbox refuses private addresses, so following needs both dance instances tunnelled.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
