# `Bonfire.Poll.Acts.PresetAttrs`
[🔗](https://github.com/bonfire-networks/bonfire_poll/blob/main/lib/acts/preset_attrs.ex#L1)

Epic act: resolve `:preset_params` (composer L1/L2 choices) into Question
attrs and merge them into `:question_attrs`. Form attrs win over presets,
so L3 (Advanced) overrides take precedence. No-op when `:preset_params`
is absent or empty.

# `run`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
