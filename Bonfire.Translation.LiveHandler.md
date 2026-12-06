# `Bonfire.Translation.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_translation/blob/main/lib/web/live_handler.ex#L1)

# `handle_event`

Handles server-side translation of a post's content fields.

Expects params:
  - "id" - the object/post ID to translate
  - "target_lang" - target language code (e.g., "en")
  - "source_lang" - optional source language code

Pushes a "translation_result" event back to the JS hook with translated fields.

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
