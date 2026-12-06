# `Bonfire.Common.Localise.Cldr.Number.Formatter.Decimal`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/localise/cldr.ex#L1)

# `metadata!`

# `to_string`

```elixir
@spec to_string(
  Cldr.Math.number_or_decimal(),
  String.t() | Cldr.Number.Format.Meta.t(),
  Keyword.t() | Cldr.Number.Format.Options.t()
) :: {:ok, String.t()} | {:error, {module(), String.t()}}
```

Formats a number according to a decimal format string.

## Arguments

* `number` is an integer, float or Decimal

* `format` is a format string.  See `Bonfire.Common.Localise.Cldr.Number` for further information.

* `options` is a map of options.  See `Bonfire.Common.Localise.Cldr.Number.to_string/2`
  for further information.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
