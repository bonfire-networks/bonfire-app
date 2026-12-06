# `Bonfire.Common.Modularity.DeclareHelpers`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/modularity/declare_helpers.ex#L1)

Helpers for declaring the existence of an extension (i.e., so it gets included in extension settings and nav).

# `app`

Gets the OTP app name for a module

# `declare_extension`
*macro* 

Declares an extension by setting up the module with the given name and options.

## Examples

    iex> defmodule MyExtension do
    ...>   use Bonfire.Common.Localise
    ...>   import Bonfire.Common.Modularity.DeclareHelpers
    ...>   declare_extension(l("My Extension"), readme: "MY_README.md")
    ...> end

# `generate_link`

Generates a map representing a link with metadata for the extension with the given name, module, and options.

## Examples

    iex> Bonfire.Common.Modularity.DeclareHelpers.generate_link(:bonfire_common, Bonfire.Common, href: "/my_extension")
    %{
      name: :bonfire_common,
      module: Bonfire.Common,
      app: :bonfire_common,
      href: "/my_extension",
      type: :link, 
      sub_widgets: []
    }

---

*Consult [api-reference.md](api-reference.md) for complete listing*
