# `mix bonfire.localise.untranslated`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix_tasks/localise/untranslated.ex#L1)

Scans the per-locale gettext catalogs and reports every message that is
*correctly wrapped* for localisation (so it exists in a `.po` catalog) but
has an empty translation for a given locale.

This covers gap #1 ("wrapped but untranslated"): it does NOT find hardcoded
strings that were never wrapped in `l(...)` (those never reach a catalog).
Run `just localise-extract` (and `just mix gettext.merge priv/localisation`)
first so catalogs are in sync with the source before trusting the numbers.

The matrix is `locale × source-domain`: domains are taken from the root
source templates (`<root>/<domain>.po`), so a domain that has **no
per-locale catalog at all** (never merged for that locale) is reported as
`never_merged` with every msgid counted as untranslated — instead of being
silently invisible (the earlier blind spot that hid `bonfire_ui_groups`).

Catalogs are parsed with `Expo` (the same PO parser Gettext uses), so
multi-line msgids, plurals and obsolete entries are handled correctly —
unlike a naive `grep '^msgstr ""'`.

## Usage

    # summary table for every locale and domain
    just mix bonfire.localise.untranslated

    # one locale only
    just mix bonfire.localise.untranslated --locale de

    # also print each missing msgid
    just mix bonfire.localise.untranslated --locale de --list

    # restrict to one extension/domain
    just mix bonfire.localise.untranslated --locale de --domain bonfire_ui_common

    # machine-readable output for a coverage dashboard
    just mix bonfire.localise.untranslated --csv priv/untranslated.csv

## Options

  * `--locale` - only this locale (e.g. `de`). Repeatable. Default: all locales found.
  * `--domain` - only this domain/extension (e.g. `bonfire_ui_common`). Default: all.
  * `--list` - print every untranslated msgid, not just counts.
  * `--include-fuzzy` - count fuzzy (needs-review) entries as translated. Default: fuzzy counts as untranslated.
  * `--include-obsolete` - include obsolete (`#~`) entries. Default: skipped.
  * `--csv PATH` - also write a `locale,domain,status,total,untranslated,fuzzy,percent` CSV.
  * `--path PATH` - override the localisation root (default: this extension's `priv/localisation`).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
