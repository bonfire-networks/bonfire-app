# `Bonfire.UI.Common.SmartInputModule`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/extension_behaviours/smart_input_module.ex#L1)

Find a smart input module via the object type(s) it can create, or vice versa. Backed by a global cache of known smart input modules.

To add a module to this list, you should declare `@behaviour Bonfire.UI.Common.SmartInputModule` in it and define a `smart_input_module/0` function which returns a list of object types that it can create.

Example:
```
@behaviour Bonfire.UI.Common.SmartInputModule
def smart_input_module, do: [:page, Bonfire.Pages.Page]
```

You can then open the smart input composer / object creator using that declared type, for example:
```
<Bonfire.UI.Common.SmartInputButtonLive
  create_object_type={:page}
  prompt={l("New page")}
  icon="mdi:pencil"
/>
```

Switching type carries what was typed as `smart_input_opts.text`: start your body field from it, and post the body as `post[post_content][html_body]` or `post[note]`.

# `smart_input_icon`
*optional* 

```elixir
@callback smart_input_icon(type :: atom()) :: binary()
```

Iconify icon name to show for a given create-object `type` in the composer picker.

# `smart_input_label`
*optional* 

```elixir
@callback smart_input_label(type :: atom()) :: binary()
```

Human-readable label for a given create-object `type`, as a noun (e.g. "Poll").

# `smart_input_module`

```elixir
@callback smart_input_module() :: any()
```

Declares a smart input module

# `smart_input_policy`
*optional* 

```elixir
@callback smart_input_policy(
  smart_input_opts :: map(),
  to_boundaries :: any(),
  context :: any()
) ::
  map() | nil
```

A policy dropdown for this type, shown in the composer's policy line instead of the personal "Visible to" picker. Returns nil, or a map with `label`, `icon`, `selected_label`, `description`, `options` (maps with `id`, `label`, `icon`, `description`, `selected?`), `to_boundaries` (the boundary the composer holds), `fields` (a map of form field names to values, sent with the form as hidden inputs for the type's own submit handler) and `section` (`title` and `options`, for a section of the boundary modal), and optionally `extra_sections` (more such sections, each with an `id`).

# `smart_input_policy_choose`
*optional* 

```elixir
@callback smart_input_policy_choose(
  params :: map(),
  smart_input_opts :: map(),
  context :: any()
) ::
  {:ok, list() | nil, map()} | :error
```

What a choice in the type's policy dropdown (`%{"id" => id}`) or modal section (`%{"choice" => id}`, with `"section" => section id` for an extra section) sets: `{:ok, to_boundaries_or_nil, smart_input_opts_entries}` or `:error`.

# `smart_input_tray?`
*optional* 

```elixir
@callback smart_input_tray?() :: boolean()
```

Whether the composer's type tray offers this type (e.g. not for a form without the composer toolbar, which would leave no way back). Without it, offered.

# `app_modules`

# `modules`

```elixir
@spec modules() :: [atom()]
```

# `smart_input_modules_types`

Returns a list of smart input modules and the object type(s) it can create, and vice versa.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
