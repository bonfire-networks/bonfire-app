# `Bonfire.WordPress.Import.WXR.Handler`
[🔗](https://github.com/bonfire-networks/bonfire_wordpress/blob/main/lib/import/wxr_handler.ex#L1)

The `Saxy` event handler for `Bonfire.WordPress.Import.WXR`: collects one `<item>` at a time (its fields and `wp:postmeta`), and passes it to `WXR.handle_item/2` when the item ends. Comments inside an item are skipped for now.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
