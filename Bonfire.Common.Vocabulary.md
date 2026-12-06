# `Bonfire.Common.Vocabulary`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/vocabulary.ex#L1)

The words the UI uses for a kind of thing, as presets an instance picks from, a user overrides, and an instance extends with its own.

A *kind* is a block or concept that can be worded differently ("Top discussions", "Trending"). A *preset* is one wording of it: a map of phrases (`%{title: ..., empty: ...}`). Every kind has a default preset named like itself, which reproduces the strings the UI had before the kind became configurable.

The extension that owns a kind declares it from its `Bonfire.Common.ConfigModule`, with the msgids written as `l/1` so extraction finds them. Declaring `module: __MODULE__` makes that extension's gettext domain the one the phrases are looked up in, which is the domain `l/1` extracted them to (and where any existing translation of the same string already is):

    config :bonfire_common, Bonfire.Common.Vocabulary,
      kinds: [
        top_discussions: [
          module: __MODULE__,
          presets: %{
            top_discussions: %{title: l("Top discussions"), empty: l("No popular discussions yet.")},
            buzzing: %{title: l("What is buzzing"), empty: l("Nothing is buzzing yet.")}
          }
        ]
      ]

`kinds` is a keyword list so that several extensions can each declare their own without replacing the others (config deep-merges keyword lists, not maps).

An instance adds wordings of its own in its config. Their text is free text, so it is never translated. A key a custom preset leaves out comes from its `base`, a built-in preset of the same kind:

    config :bonfire_common, Bonfire.Common.Vocabulary,
      custom_presets: [
        top_discussions: %{
          school_yard: %{base: :top_discussions, title: "What do you hear in the school yard?"}
        }
      ]

Which preset is in use is a setting, `[Bonfire.Common.Vocabulary, kind]`, so the usual cascade applies: the user, then their account, then the instance, then the default.

The choice `"custom"` is words typed in on the settings page, stored at `[Bonfire.Common.Vocabulary, :custom, kind]` as a map of phrase to text. A phrase left blank is the default's. Like a custom preset, the text is never translated. (`kinds`, `custom_presets` and `custom` are keys of this config, so they can't be the id of a kind.)

## Translation

A phrase falls back one phrase at a time. The chosen preset's text is used if it has a translation in the current locale. If not, the next built-in preset in the chain is tried: the base of a custom preset, then the kind's default preset. If nothing in the chain has a translation (which is always so in the source language), the chosen preset's text is used as written. So a preset that is only partly translated shows the default's translation for the phrases it lacks, instead of English, and terms can mix until the preset is fully translated.

# `built_in`

The presets the extension that owns a kind declared for it, as a map of id to phrases. Custom presets are not in it.

# `default_preset`

The preset used until a choice is made: the one named like the kind, else the first.

# `kind_name`

The name of a kind for the settings page: the title of its default preset, which is what the block is usually called. For a kind with no default preset (one that only has custom presets), its id made readable.

# `kinds`

Every kind that has presets, built in or custom.

# `options`

The presets of a kind as `{id, title}` pairs, in the order of `preset_ids/1`, then "Custom…" for words of one's own, for a select. The id is a string, as a form sends it back.

A title with no translation in the current locale reads in English here rather than as the default's translation (see "Translation" above), or two options would read the same.

# `phrase`

The text of one phrase of a preset, translated into the current locale where there is a translation, or `nil` if no preset has the phrase.

# `phrase_keys`

The phrases a kind has, which are those of its default preset, the title first. A kind with no default preset (one that only has custom presets) has the title.

# `preset`

The preset in use for a kind, ready for `phrase/2`. See `preset_id/2` for `context`.

When the choice is `:custom` (the user's or the instance's own words), the phrases typed in are the preset and the rest are the kind's default. With none typed in, it is the default.

# `preset_for`

The preset of a kind with that id, ready for `phrase/2`, whether or not it is the one in use.

# `preset_id`

The id of the preset in use for a kind.

`context` is whatever carries the viewer (a `@__context__`, or options like `[current_user: user]`), or `nil` for the instance's choice. A stored id that matches no preset (it was removed from config, say) gives the default. The match is on the string, so an id that arrives from a form never makes an atom.

# `preset_ids`

The ids of the presets of a kind that can be chosen: the kind's default first, then the other built-in ones, then the custom ones.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
