# `Bonfire.Common.Localise.Cldr.Rbnf.Spellout`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/localise/cldr.ex#L1)

Functions to implement the spellout rule-based-number-format rules of CLDR.

As CLDR notes, the data is incomplete or non-existent for many languages.  It
is considered complete for English however.

The standard public API for RBNF is via the `Cldr.Number.to_string/2` function.

The functions on this module are defined at compile time based upon the RBNF rules
defined in the Unicode CLDR data repository.  Available rules are identified by:

    iex> Bonfire.Common.Localise.Cldr.Rbnf.Spellout.rule_sets("en")
    ...> |> Enum.sort()
    [
      :spellout_cardinal,
      :spellout_cardinal_verbose,
      :spellout_numbering,
      :spellout_numbering_verbose,
      :spellout_numbering_year,
      :spellout_ordinal,
      :spellout_ordinal_verbose
    ]

A rule can then be invoked on an available rule_set. For example:

    iex> Bonfire.Common.Localise.Cldr.Rbnf.Spellout.spellout_ordinal(123, "en")
    "one hundred twenty-third"

This call is equivalent to the call through the public API of:

    iex> Bonfire.Common.Localise.Cldr.Number.to_string(123, format: :spellout)
    {:ok, "one hundred twenty-three"}

# `all_rule_sets`

# `and`

# `and_o`

# `cents_f`

# `cents_m`

# `cents_o`

# `commas`

# `commas_o`

# `et_un`

# `et_une`

# `et_unieme`

# `fem_with_a`

# `fem_with_i`

# `fem_with_o`

# `lenient_parse`

# `mille_o`

# `msc_no_final`

# `msc_with_a`

# `msc_with_a_nofinal`

# `msc_with_i`

# `msc_with_i_nofinal`

# `msc_with_o`

# `msc_with_o_nofinal`

# `msco_with_a`

# `msco_with_i`

# `msco_with_o`

# `ord_ste`

# `ordinal_esima`

# `ordinal_esima_with_a`

# `ordinal_esima_with_i`

# `ordinal_esima_with_o`

# `ordinal_esime`

# `ordinal_esime_with_a`

# `ordinal_esime_with_i`

# `ordinal_esime_with_o`

# `ordinal_esimi`

# `ordinal_esimi_with_a`

# `ordinal_esimi_with_i`

# `ordinal_esimi_with_o`

# `ordinal_esimo`

# `ordinal_esimo_with_a`

# `ordinal_esimo_with_i`

# `ordinal_esimo_with_o`

# `r2d_year`

# `rule_sets`

# `rule_sets`

# `spellout_cardinal`

# `spellout_cardinal_feminine`

# `spellout_cardinal_masculine`

# `spellout_cardinal_verbose`

# `spellout_leading`

# `spellout_numbering`

# `spellout_numbering_verbose`

# `spellout_numbering_year`

# `spellout_ordinal`

# `spellout_ordinal_feminine`

# `spellout_ordinal_feminine_plural`

# `spellout_ordinal_masculine`

# `spellout_ordinal_masculine_adjective`

# `spellout_ordinal_masculine_plural`

# `spellout_ordinal_verbose`

# `subcents_f`

# `subcents_m`

# `subcents_o`

# `th`

# `tieth`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
