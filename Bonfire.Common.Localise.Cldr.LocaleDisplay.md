# `Bonfire.Common.Localise.Cldr.LocaleDisplay`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/localise/cldr.ex#L1)

Manages the display name data for language tags
and presents a public API for rendering
display names for locales.

# `display_name`
*since 1.1.0* 

```elixir
@spec display_name(
  Cldr.Locale.locale_reference(),
  Cldr.LocaleDisplay.display_options()
) ::
  {:ok, String.t()} | {:error, {module(), String.t()}}
```

Returns a localised display name for a
locale.

UI applications often have a requirement
to present locale choices to an end user.

This function takes a `t.Cldr.LanguageTag`
and using the [CLDR locale display name algorithm](https://unicode-org.github.io/cldr/ldml/tr35-general.html#locale_display_name_algorithm)
produces a string suitable for presentation.

### Arguments

* `language_tag` is any `t:Cldr.LanguageTag` or
  a binary locale name.

* `options` is a keyword list of options.

### Options

* `:language_display` determines if a language
  is displayed in `:standard` format (the default)
  or `:dialect` format.

* `:prefer` signals the preferred name for
  a subtag when there are alternatives.
  The default is `:standard`. Few subtags
  provide alternative renderings. Some of
  the alternative preferences are `:short`,
  `:long`, `:menu` and `:variant`.

* `:locale` is a `t:Cldr.LanguageTag` or any valid
  locale name returned by `Cldr.known_locale_names/1`.

### Returns

* `{:ok, string}` representing a name
  suitable for presentation purposes or

* `{:error, {exception, reason}}`

### Examples

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name "en"
    {:ok, "English"}

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name "en-US"
    {:ok, "English (United States)"}

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name "en-US", language_display: :dialect
    {:ok, "American English"}

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name "en-US-u-ca-gregory-cu-aud", language_display: :dialect
    {:ok, "American English (Gregorian Calendar, Currency: A$)"}

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name "en-US-u-ca-gregory-cu-aud", locale: "fr", language_display: :dialect
    {:ok, "anglais américain (calendrier grégorien, devise : A$)"}

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name "nl-BE"
    {:ok, "Dutch (Belgium)"}

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name "nl-BE", language_display: :dialect
    {:ok, "Flemish"}

# `display_name!`
*since 1.1.0* 

```elixir
@spec display_name!(
  Cldr.Locale.locale_reference(),
  Cldr.LocaleDisplay.display_options()
) ::
  String.t() | no_return()
```

Returns a localised display name for a
locale.

UI applications often have a requirement
to present locale choices to an end user.

This function takes a `t.Cldr.LanguageTag`
and using the [CLDR locale display name algorithm](https://unicode-org.github.io/cldr/ldml/tr35-general.html#locale_display_name_algorithm)
produces a string suitable for presentation.

### Arguments

* `language_tag` is any `t:Cldr.LanguageTag` or
  a binary locale name.

* `options` is a keyword list of options.

### Options

* `:language_display` determines if a language
  is displayed in `:standard` format (the default)
  or `:dialect` format.

* `:prefer` signals the preferred name for
  a subtag when there are alternatives.
  The default is `:standard`. Few subtags
  provide alternative renderings. Some of
  the alternative preferences are`:short`,
  `:long`, `:menu` and `:variant`.

* `:locale` is a `t:Cldr.LanguageTag` or any valid
  locale name returned by `Cldr.known_locale_names/1`.

* `:backend` is any module that includes `use Cldr` and therefore
  is a `Cldr` backend module. The default is `Cldr.default_backend!/0`.

### Returns

* a string representation of the language tag
  suitable for presentation purposes or

* raises an exception.

### Examples

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name!(:en)
    "English"

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name!(:"en-US")
    "English (United States)"

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name!(:"en-US", language_display: :dialect)
    "American English"

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name!("en-US-u-ca-gregory-cu-aud", language_display: :dialect)
    "American English (Gregorian Calendar, Currency: A$)"

    iex> Bonfire.Common.Localise.Cldr.LocaleDisplay.display_name!("en-US-u-ca-gregory-cu-aud", locale: "fr", language_display: :dialect)
    "anglais américain (calendrier grégorien, devise : A$)"

# `display_names`
*since 1.0.0* 

```elixir
@spec display_names(Cldr.Locale.locale_reference()) ::
  {:ok, map()} | {:error, {module(), String.t()}}
```

Returns the localised display names data
for a locale name.

### Arguments

* `language_tag` is any `t:Cldr.LanguageTag` or
  a binary locale name.

### Returns

* A map of locale display names.

### Examples

    => Bonfire.Common.Localise.Cldr.LocaleDisplay.display_names("en")

# `time_zone_names`
*since 1.0.0* 

```elixir
@spec time_zone_names(Cldr.Locale.locale_reference()) ::
  {:ok, map()} | {:error, {module(), String.t()}}
```

Returns the localised time zone names data
for a locale name.

### Arguments

* `language_tag` is any `t:Cldr.LanguageTag` or
  a binary locale name.

### Returns

* A map of locale time zone names.

### Examples

    => Bonfire.Common.Localise.Cldr.LocaleDisplay.time_zone_names("en")

---

*Consult [api-reference.md](api-reference.md) for complete listing*
