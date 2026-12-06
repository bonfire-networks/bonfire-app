# `Iconify`
[🔗](https://github.com/bonfire-networks/iconify_ex/blob/main/lib/iconify.ex#L1)

Phoenix helpers for using 100,000+ SVG icons from 100+ icon sets compiled by [Iconify](https://icon-sets.iconify.design) (visit that site to browse the sets available and preview the icons)

It copies only the icons you use from the iconify library into your project, preparing them on-the-fly when you first use an icon in a view or component (either at compile time if using the Surface component, or on the first run during development).

It can be configured to embed the icons one of three ways:

- `css` (default): generate a single CSS file containing SVGs of all the icons used
- `img` (default for emojis): to create SVG files in your static assets, used to be included with `img` tags and loaded over HTTP (you may want to include [svg-inject](https://github.com/iconfu/svg-inject) on your site to enable styling of the SVGs, e.g. to change their colour)
- `inline`: to generate a Phoenix Component for each icon used, used to embed the icons as `svg` tags inline in the HTML of your views (meaning the SVG will be included in LiveView diffs)
- `set`: to generate an SVG sprite set for each family, and reference icons with a `use` tag inside of inline SVGs.

There is also an optional integration of [phoenix_live_favicon](https://github.com/BartOtten/phoenix_live_favicon) so you can set an icon (or emoji) as favicon on a page with `Iconify.maybe_set_favicon(socket, icon_name_or_emoji)`.

## Installation

```elixir
def deps do
  [
    {:iconify_ex, "~> 0.1.0"}
  ]
end
```

After running `mix deps.get` you need to fetch the latest [iconify icon sets](https://github.com/iconify/icon-sets) by running something like:

```bash
cd deps/iconify_ex/assets && yarn && cd -
```

## Usage

1. Add `import Iconify` in your Phoenix or LiveView module where you want to use it (or just once in the macros in your Web module).

2. Set one of these options in config to choose which approach you want to use (see above for explanations):

- `config :iconify_ex, :mode, :css`
- `config :iconify_ex, :mode, :img`
- `config :iconify_ex, :mode, :inline`
- `config :iconify_ex, :mode, :set`

Along with this `config :iconify_ex, :env, config_env()` so the library knows when to prepare icons (only when not in prod env).

If using CSS mode, you'll need to include the CSS file in your layout (e.g. `<link phx-track-static rel="stylesheet" href={~p"/images/icons/icons.css"} />` in your app's equivalent of `lib/my_app_web/components/layouts/root.html.heex`) and set some default styles that will be applied to all icons, by adding something like this to your app's main CSS (e.g. `assets/css/app.css`):

```css
[iconify] {
  background-color: currentColor;
  -webkit-mask-size: cover;
  mask-size: cover;
  min-width: 0.5rem;
  min-height: 0.5rem;
}
```

> Note: when using the CSS mode, there's sometimes a race condition that adds an icon several times. Until a fix is found you can run something like `sort -u -o icons_dir/icons.css icons_dir/icons.css` to clean up the CSS file.

Other configurations include:

```elixir
config :iconify_ex, :fallback_icon, "heroicons-solid:question-mark-circle" # when an icon is not found
config :iconify_ex, :generated_icon_modules_path, "./lib/web/icons" # for :inline mode
config :iconify_ex, :generated_icon_static_path, "./priv/static/images/icons" # where CSS and images are stored
config :iconify_ex, :generated_icon_static_url, "/images/icons/" # where CSS and images are served from
```

3. In all three cases, usage is the same (meaning you can easily switch between modes at any time) by including a component:

Embed an icon using default classes (copy the icon name from the [iconify website](https://icon-sets.iconify.design)):

```html
<.iconify icon="heroicons:collection-solid" />
```

Specify custom classes:

```html
<.iconify icon="heroicons:collection-solid" class="w-8 h-8 text-base-content" />
```

Or if you use [Surface](https://surface-ui.org), it is highly recommended to use the macro component which means icons will be prepared at compile time rather than runtime:

Add `alias Iconify.Icon` to your Web module, and then:

```html
<#Icon iconify="heroicons:collection-solid" />
```

If your icon is dynamic, you'll still want to use the first form:

```html
<.iconify icon={@my_icon} />
```

**Special handling for Heroicons:** This library supports Heroicons v2 with backwards compatibility for v1 names:

- **v2 naming** (recommended): `heroicons:icon-name` (24px outline), `heroicons:icon-name-solid` (24px solid), `heroicons:icon-name-20-solid` (20px mini), `heroicons:icon-name-16-solid` (16px micro)
- **v1 naming** (backwards compatible): `heroicons-solid:icon-name` (auto-translates to v2 24px solid), `heroicons-outline:icon-name` (auto-translates to v2 24px outline)

# `add_icon_to_css`

# `complex?`

Checks if the icon is part of a known emoji set or any set shouldn't use CSS mode (eg. includes color or animation).

## Examples

    iex> Iconify.complex?("twemoji:smile")
    true
    iex> Iconify.complex?("heroicons:user-solid")
    false

# `emoji?`

Checks if the icon is part of a known emoji set

## Examples

    iex> Iconify.emoji?("twemoji:smile")
    true
    iex> Iconify.emoji?("heroicons:user-solid")
    false

# `fallback_icon`

Returns the fallback icon name.

## Examples

    iex> Iconify.fallback_icon()
    "heroicons:question-mark-circle-solid"

# `generate_css_from_components`

Generates CSS icons from existing components.

## Examples

    iex> Iconify.generate_css_from_components()
    :ok

# `generate_css_from_static_files`

Generates CSS icons from existing static files.

## Examples

    iex> Iconify.generate_css_from_static_files()
    :ok

# `generate_sets_from_components`

Generates icon sets from existing components.

## Examples

    > Iconify.generate_sets_from_components()
    [:ok, :ok, _]

# `generate_weight_variant_css`

Backfills the weight-variant stylesheets (see `weight_variants_config/0`) for every icon
already present in `icons.css`. Idempotent: only missing rules are appended. Run via
`mix iconify.weight_variants` after enabling or changing the `:weight_variants` config
(newly used icons are kept in sync automatically at compile time).

# `iconify`

Renders an icon as a `Phoenix.Component` based on the given assigns.

## Examples

    iex> assigns = %{icon: "heroicons:user-solid", class: "size-6", __changed__: nil}
    iex> Iconify.iconify(assigns) # Returns rendered icon HTML

    iex> assigns = %{icon: "heroicons-solid:user", class: "size-6", __changed__: nil}
    iex> Iconify.iconify(assigns) # Returns rendered icon HTML (v1 backwards compat)

# `list_all_existing`

Lists all existing icons (components and CSS).

## Examples

    > Iconify.list_all_existing()
    %{
      "HeroiconsSolid" => [Iconify.HeroiconsSolid.User, "user", _],
      "HeroiconsOutline" => [Iconify.HeroiconsOutline.User, "user", _]
    }

# `list_components`

Lists all available icon components.

## Examples

    > Iconify.list_components()
    %{
      "HeroiconsSolid" => [Iconify.HeroiconsSolid.User, Iconify.HeroiconsSolid.Star, _],
      "HeroiconsOutline" => [Iconify.HeroiconsOutline.User, Iconify.HeroiconsOutline.Star, _]
    }

# `list_entire_icon_family`

# `list_icons_in_css`

Lists all icons defined in the CSS file.

## Examples

    > Iconify.list_icons_in_css()
    %{
      "HeroiconsSolid" => ["user", "star", _],
      "HeroiconsOutline" => ["user", "star", _]
    }

# `list_icons_in_images`

# `manual`

Prepares and renders an icon.

## Examples

    iex> %Phoenix.LiveView.Rendered{} = Iconify.manual("heroicons:user-solid", mode: :css) # Returns rendered icon HTML or data

# `maybe_phx_live_set_dynamic`

# `maybe_set_favicon`

Sets the favicon for a Phoenix LiveView socket.

## Examples

    iex> socket = %Phoenix.LiveView.Socket{}
    iex> %Phoenix.LiveView.Socket{} = Iconify.maybe_set_favicon(socket, "heroicons:star-solid")

# `path`

Returns the configured path for generated icon modules.

## Examples

    iex> Iconify.path()
    "./lib/web/icons"

# `preparation_enabled?`

# `prepare`

Prepares an icon based on the given assigns and mode (such as CSS, inline SVG, or image URL).

Heroicons v1 names (heroicons-solid:*, heroicons-outline:*) are automatically translated to v2 equivalents.

## Examples

    iex> {:css, _function, %{icon: "heroicons:user-solid", class: "size-4", icon_name: "heroicons:user-solid"}} = Iconify.prepare(%{icon: "heroicons:user-solid", __changed__: nil}, :css)

    iex> {:inline, _fun, %{icon: "heroicons:user-solid"}} = Iconify.prepare(%{icon: "heroicons:user-solid", __changed__: nil}, :inline)

    iex> {:img, _fun, %{src: "/images/icons/heroicons/user-solid.svg"}} = Iconify.prepare(%{icon: "heroicons:user-solid", __changed__: nil}, :img)

    iex> {:set, _fun, %{href: "/images/icons/heroicons.svg#user-solid"}} = Iconify.prepare(%{icon: "heroicons:user-solid", __changed__: nil}, :set)

    iex> {:img, _fun, %{src: "/images/icons/twemoji/rabbit.svg"}} = Iconify.prepare(%{icon: "twemoji:rabbit", __changed__: nil})

    iex> {:css, _fun, %{icon_name: "heroicons:question-mark-circle-solid"}} = Iconify.prepare(%{icon: "non-existent-icon", __changed__: nil})

     > Iconify.prepare(%{icon: "<svg>...</svg>", __changed__: nil})
    {:inline, _fun, %{icon: "<svg>...</svg>"}}

# `prepare_entire_icon_family`

Prepares an entire icon family for a particular mode.

## Examples

    iex> Iconify.prepare_entire_icon_family("heroicons", :inline) # creates a Phoenix.Component module file for each icon in the set

# `prepare_name!`

# `static_path`

Returns the configured path for generated static icon assets.

## Examples

    iex> Iconify.static_path()
    "./priv/static/images/icons"

# `static_url`

Returns the configured URL for generated static icon assets.

## Examples

    iex> Iconify.static_url()
    "/images/icons"

# `translate_heroicons_v1_to_v2`

Translates Heroicons v1 naming to v2 naming for backwards compatibility.

## Examples

    iex> Iconify.translate_heroicons_v1_to_v2("heroicons-solid", "camera")
    {"heroicons", "camera-solid"}

    iex> Iconify.translate_heroicons_v1_to_v2("heroicons-outline", "camera")
    {"heroicons", "camera"}

    iex> Iconify.translate_heroicons_v1_to_v2("other-family", "icon")
    {"other-family", "icon"}

# `using_svg_inject?`

Checks if SVG injection is enabled in config.

## Examples

    iex> Iconify.using_svg_inject?()
    false

# `weight_variants_config`

Per-family alternative icon weights for which scoped override stylesheets are generated,
configured as e.g. `config :iconify_ex, :weight_variants, %{"ph" => ["thin", "duotone"]}`.

For each configured weight an `icons-<weight>.css` is maintained next to `icons.css`,
holding one rule per icon of that family:

    [data-icon-weight="thin"] [iconify="ph:gear-fill"]{--Iy:url("...thin svg...")}

Only the `--Iy` variable is overridden: the base rule in `icons.css` already applies
`mask-image:var(--Iy)`, and the extra ancestor selector gives the override higher
specificity regardless of stylesheet order. Setting `data-icon-weight` on `<html>`
(with the matching stylesheet loaded) switches every icon of the family to that
weight without touching any markup.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
