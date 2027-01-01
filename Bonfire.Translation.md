# `Bonfire.Translation`
[🔗](https://github.com/bonfire-networks/bonfire_translation/blob/main/lib/translation.ex#L1)

An extension for [Bonfire](https://bonfire.cafe/) that translates posts into the reader's language.

It works with two translation services:

- [LibreTranslate](https://libretranslate.com/), which is open source and which you can host yourself
- [DeepL](https://www.deepl.com/), which needs an API key

## Setting it up

Admins can set up a service for the whole instance, and members can use their own server or key instead. Both are in the settings, under translation. For LibreTranslate, enter the server's address, and an API key if it needs one. For DeepL, enter your API key.

The text of a post is sent to the service you choose, so pick one you trust. If the first service fails, the other one is tried. Translations are cached, so the same text isn't sent again each time someone reads it.

## Adding another service

Write a module that implements `Bonfire.Translation.Behaviour`. The LibreTranslate and DeepL adapters in `lib/adapters` are good examples.

## Copyright and License

Copyright (c) 2025 Bonfire Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program.  If not, see <https://www.gnu.org/licenses/>.

Translation context module that routes to appropriate adapters with caching.

This module:
- Routes translation requests to the appropriate adapter based on language pair support
- Caches language detection and translation results
- Falls back to next adapter on failure (max 2 attempts)
- Normalizes language codes to lowercase ISO 639-1

## Configuration

    config :bonfire_translation, Bonfire.Translation,
      default_target_language: "en",
      cache_ttl_days: 7

    # Per-adapter priority (lower = higher priority, default 0)
    config :bonfire_translation, Bonfire.Translation.LibreTranslate,
      base_url: "https://libretranslate.example.com",
      priority: 1

    config :bonfire_translation, Bonfire.Translation.DeepL,
      api_key: "...",
      priority: 2

# `adapters`

Returns list of configured and available adapters, ordered by priority.

Adapters are sorted by their `:priority` config value (lower = higher priority).
Default priority is 0.

# `adapters_configured`

# `any_adapter_configured?`

Checks if any translation adapter has settings (API key or base URL) set at instance level. Lightweight, no HTTP calls.

# `declared_extension`

# `detect_language`

Detects the language of the given text with caching.

# `supported_languages`

Returns supported languages from all available adapters, merged and cached.

# `supports_pair?`

Checks if any adapter supports the given language pair.

# `translate`

Translates text to the target language, auto-detecting the source language.

## Options
  * `:format` - `:text` or `:html` (default: `:text`)
  * `:adapter` - Force a specific adapter module
  * Other options are passed through to the adapter

## Examples

    iex> Bonfire.Translation.translate("Bonjour!", "en")
    {:ok, "Hello!"}

# `translate`

Translates text from source language to target language.

Pass `nil` as source_lang to auto-detect.

# `translate_batch`

Translates multiple texts at once.

Checks cache for each text, only sends uncached texts to the API,
then returns all results in order.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
