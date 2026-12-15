# `Bonfire.Translation.DeepL`
[🔗](https://github.com/bonfire-networks/bonfire_translation/blob/main/lib/adapters/deepl.ex#L1)

Translation adapter for DeepL.

## Configuration

    config :bonfire_translation, Bonfire.Translation.DeepL,
      api_key: "your-api-key"

The key (the user's, else the instance's) goes with each request rather than through the `deepl` library, which only reads one global key (`Application.get_env(:deepl, :api_key)`), so setting a user's key there let others' translations use it.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
