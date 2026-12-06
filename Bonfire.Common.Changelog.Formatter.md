# `Bonfire.Common.Changelog.Formatter`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/changelog_formatter.ex#L1)

Keepachangelog formatter, `Versioce.Config.Changelog.formatter/0`, with extra sections for lines that no anchor matches.

Versioce puts every unanchored line in one section. This splits them by their leading icon into the sections set in `config :versioce, :changelog, extra_sections: ["work in progress": ["🚧"], ...]`, listed first and in config order. Everything else, including lines that match no extra section, is left to `Versioce.Changelog.Formatter.Keepachangelog`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
