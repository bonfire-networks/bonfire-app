import Config

#### Flavour-specific compile-time configuration goes here, everything else should be in `Ember.RuntimeConfig`

yes? = ~w(true yes 1)
no? = ~w(false no none 0)

# enable marking comment as answer?
config :bonfire_social, Bonfire.Social.Answers, modularity: :disabled

# enable content labelling?
# config :bonfire_label, modularity: :disabled
config :bonfire_label, Bonfire.Label.Web.ContentLabelLive, modularity: :disabled

# enable custom boundaries in composer's boundary selector?
# config :bonfire_ui_boundaries, Bonfire.UI.Boundaries.CustomizeBoundaryLive, modularity: :disabled
# enable preview resulting boundaries in composer's boundary selector?
config :bonfire_ui_boundaries, Bonfire.UI.Boundaries.PreviewBoundariesLive, modularity: :disabled

# config :bonfire_ui_boundaries, Bonfire.Boundaries.Locking.LiveHandler, modularity: :disabled

# config :bonfire_ui_reactions, Bonfire.UI.Reactions.BookmarksLive, modularity: :disabled
# config :bonfire_ui_reactions, Bonfire.UI.Reactions.BookmarkActionLive, modularity: :disabled

# enable pinning?
# config :bonfire_social, Bonfire.Social.Pins, modularity: :enabled
# config :bonfire_ui_reactions, Bonfire.UI.Reactions.PinActionLive, modularity: :enabled

# disable emoji reactions
config :bonfire_ui_reactions, Bonfire.UI.Reactions.EmojiReactionsLive, modularity: :disabled

# the grouping of the FEP-8a8e event categories is in `bonfire_gatherings.exs`

config :bonfire, :ui,
  default_nav_extensions: [
    :bonfire,
    :bonfire_ui_common,
    :bonfire_ui_social,
    # the events page (where the extension is installed)
    :bonfire_gatherings,
    :bonfire_ui_reactions,
    :bonfire_ui_messages,
    :bonfire_open_science,
    :bonfire_files
    # :bonfire_ui_search
  ]

config :bonfire_valueflows_api_schema, modularity: :disabled

# config :bonfire_notify, modularity: :disabled

compile_all_locales? =
  (System.get_env("COMPILE_ALL_LOCALES") not in no? and config_env() == :prod) or
    System.get_env("COMPILE_ALL_LOCALES") in yes?

locales =
  if compile_all_locales?,
    do: [
      # Afrikaans
      "af",
      # Arabic
      "ar",
      # Azerbaijani
      "az",
      # Belarusian
      "be",
      # Bulgarian
      "bg",
      # Bengali
      "bn",
      # Tibetan
      "bo",
      # Bosnian
      "bs",
      # Breton
      "br",
      # Catalan
      "ca",
      # Chechen
      "ce",
      # Cherokee
      "chr",
      # Corsican
      "co",
      # Czech
      "cs",
      # Central Kurdish
      "ckb",
      # Kurdish / Kurmanji
      "ku",
      # Southern Kurdish
      "sdh",
      # Danish
      "da",
      # German
      "de",
      # German (Switzerland)
      "de-CH",
      # Dzongkha
      "dz",
      # Greek
      "el",
      # English
      "en",
      # English (United States)
      "en-US",
      # English (United Kingdom)
      "en-GB",
      # English (Canada)
      "en-CA",
      # English (Sweden)
      "en-SE",
      # Esperanto
      "eo",
      # Spanish
      "es",
      # Spanish (Argentina)
      "es-AR",
      # Spanish (Mexico)
      "es-MX",
      # Spanish (Spain)
      "es-ES",
      # Estonian
      "et",
      # Basque
      "eu",
      # Persian
      "fa",
      # Finnish
      "fi",
      # Filipino
      "fil",
      # French
      "fr",
      # French (France)
      "fr-FR",
      # French (Canada)
      "fr-CA",
      # French (Switzerland)
      "fr-CH",
      # Irish
      "ga",
      # Scottish Gaelic
      "gd",
      # Galician
      "gl",
      # Swiss German
      "gsw",
      # Hausa
      "ha",
      # Hebrew
      "he",
      # Hindi
      "hi",
      # Croatian
      "hr",
      # Hungarian
      "hu",
      # Haitian Creole
      "ht",
      # Armenian
      "hy",
      # Indonesian
      "id",
      # Icelandic
      "is",
      # Italian
      "it",
      # Italian (Italy)
      "it-IT",
      # Italian (Switzerland)
      "it-CH",
      # Inuktitut
      "iu",
      # Japanese
      "ja",
      # Javanese
      "jv",
      # Georgian
      "ka",
      # Kazakh
      "kk",
      # Greenlandic
      "kl",
      # Khmer
      "km",
      # Kannada
      "kn",
      # Korean
      "ko",
      # Luxembourgish
      "lb",
      # Lao
      "lo",
      # Lithuanian
      "lt",
      # Latvian
      "lv",
      # Malagasy
      "mg",
      # Maori
      "mi",
      # Macedonian
      "mk",
      # Malayalam
      "ml",
      # Mongolian
      "mn",
      # Malay
      "ms",
      # Maltese
      "mt",
      # Burmese
      "my",
      # Norwegian (Bokmål)
      "nb",
      # Nepali
      "ne",
      # Dutch
      "nl",
      # Norwegian (Nynorsk)
      "nn",
      # Norwegian
      "no",
      # Occitan
      "oc",
      # Panjabi (Punjabi)
      "pa",
      # Polish
      "pl",
      # Pashto
      "ps",
      # Portuguese
      "pt",
      # "pt-BR", # Portuguese (Brazil)
      # Portuguese (Portugal)
      "pt-PT",
      # Quechua
      "qu",
      # Romansh
      "rm",
      # Romanian
      "ro",
      # Russian
      "ru",
      # Sardinian
      "sc",
      # Sicilian
      "scn",
      # Slovak
      "sk",
      # Slovenian
      "sl",
      # "sm", # Samoan
      # Somali
      "so",
      # Albanian
      "sq",
      # Serbian
      "sr",
      # Sotho
      "st",
      # Sundanese
      "su",
      # Swedish
      "sv",
      # Swahili
      "sw",
      # Tamil
      "ta",
      # Telugu
      "te",
      # Tigrinya
      "ti",
      # Tajik
      "tg",
      # Thai
      "th",
      # Turkmen
      "tk",
      # "tl", # Tagalog (see also Filipino)
      # Tongan
      "to",
      # Turkish
      "tr",
      # Tsonga
      "ts",
      # Ukrainian
      "uk",
      # Uyghur
      "ug",
      # Urdu
      "ur",
      # Uzbek
      "uz",
      # Vietnamese
      "vi",
      # Wolof
      "wo",
      # Xhosa
      "xh",
      # Yiddish
      "yi",
      # Yoruba
      "yo",
      # Cantonese
      "yue",
      # Chinese
      "zh",
      # Traditional Chinese
      "zh-Hant",
      # Chinese (Hong Kong)
      "zh-Hant-HK",
      # Chinese (Taiwan)
      "zh-Hant-TW",
      # Simplified Chinese
      "zh-Hans",
      # Chinese (Singapore)
      "zh-Hans-SG",
      # Zulu
      "zu"
    ],
    else: ["en", "fr", "fr_FR", "es", "it", "af"]

config :bonfire_common, Bonfire.Common.Localise.Cldr, locales: locales

# The dashboard's main-area and sidebar widgets, in default order: ids of widgets in `Bonfire.UI.Common.Widgets.registry/0`. Instances set their own defaults and people their own choice in dashboard settings. Each flavour sets its own lists, as this one is every flavour's base.
# Widgets disabled for now: they repeat what others show. Remove a line to turn one back on.
config :bonfire_ui_common, Bonfire.UI.Common.WidgetInstanceInfoLive, modularity: :disabled
config :bonfire_ui_me, Bonfire.UI.Me.WidgetUserStatusLive, modularity: :disabled
# Top discussions (`trending_discussions`) is kept instead
config :bonfire_ui_social, Bonfire.UI.Social.WidgetDiscussionsLive, modularity: :disabled

# The Porch ("Around <instance> today") is parked until its design is picked up again. To turn it on, delete this line and add `:porch` to a dashboard widget list.
config :bonfire_ui_social, Bonfire.UI.Social.WidgetPorchLive, modularity: :disabled

config :bonfire, Bonfire.Web.Views.DashboardLive,
  widgets: [
    main: [:welcome, :trending_discussions],
    sidebar: [
      :community_links,
      :popular_topics,
      :trending_links,
      :community_rules,
      :mods,
      :recent_users
    ]
  ]

# The homepage's widgets for visitors, in default order, which admins change in instance settings (Widgets › Homepage).
config :bonfire, Bonfire.Web.Views.HomeLive,
  widgets: [
    main: [
      :intro,
      # the community links are in the footer on every guest page, and on About
      :instance_pinned,
      :groups,
      :feed
    ]
  ]

# The About page's widgets, in default order, which admins change in instance settings (Widgets › About). Only members get the sidebar.
config :bonfire, Bonfire.Web.Views.AboutLive,
  widgets: [
    main: [:mods, :community_rules, :community_links],
    sidebar: [:popular_topics]
  ]
