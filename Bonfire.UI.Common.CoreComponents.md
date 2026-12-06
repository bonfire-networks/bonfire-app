# `Bonfire.UI.Common.CoreComponents`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/core_components.ex#L1)

Provides core UI components.

At first glance, this module may seem daunting, but its goal is to provide
core building blocks for your application, such as modals, tables, and
forms. The components consist mostly of markup and are well-documented
with doc strings and declarative assigns. You may customize and style
them in any way you want, based on your application growth and needs.

The default components use Tailwind CSS, a utility-first CSS framework.
See the [Tailwind CSS documentation](https://tailwindcss.com) to learn
how to customize them or feel free to swap in another framework altogether.

Icons are provided by [heroicons](https://heroicons.com). See `icon/1` for usage.

# `back`

Renders a back navigation link.

## Examples

    <.back navigate={~p"/posts"}>Back to posts</.back>

## Attributes

* `navigate` (`:any`) (required)
## Slots

* `inner_block` (required)

# `css_class`

Joins a list of CSS classes with Surface's `:css_class` semantics — vendored from `Surface.TypeHandler.CssClass` so templates converted from Surface (`class={css_class([...])}`) keep identical behavior without the Surface dependency.

Accepts strings/atoms (split on whitespace), `{class, boolean-ish}` pairs (included unless the value is `nil` or `false`), and nested lists.

## Examples

    iex> Bonfire.UI.Common.CoreComponents.css_class(["card", "max-w-sm", "rounded-box": true])
    "card max-w-sm rounded-box"

    iex> Bonfire.UI.Common.CoreComponents.css_class(["a b", nil, "c-1": false, "d-2": 1])
    "a b d-2"

    iex> Bonfire.UI.Common.CoreComponents.css_class([["a", b: true], "c"])
    "a b c"

# `dynamic_live_component`

Renders a plain (converted) LIVE component chosen at runtime, the stateful analogue of `Bonfire.UI.Common.dynamic_component/1`.

`Bonfire.UI.Common.dynamic_component/1` renders a stateless module by `apply`ing
its `render/1`, but a stateful module needs the `<.live_component>` builtin, which
a Surface `~F` template cannot emit directly. So a still-Surface caller (e.g.
`WidgetLive`) invokes this as a remote function component instead. `module` + `id`
are required (LiveView needs `id` for stateful components); all other assigns pass
through to the live component.

# `error_msg`

Generates a generic error message.

## Accessibility
- Uses `role="alert"` for screen reader announcements
- Accepts optional `id` for linking with `aria-describedby`

## Attributes

* `id` (`:string`) - Defaults to `nil`.
## Slots

* `inner_block` (required)

# `flash`

Renders flash notices.

## Examples

    <.flash kind={:info} flash={@flash} />
    <.flash kind={:info} phx-mounted={show("#flash")}>Welcome Back!</.flash>

## Attributes

* `id` (`:string`) - the optional id of flash container.
* `flash` (`:map`) - the map of flash messages to display. Defaults to `%{}`.
* `title` (`:string`) - Defaults to `nil`.
* `kind` (`:atom`) - used for styling and flash lookup. Must be one of `:info`, or `:error`.
* Global attributes are accepted. the arbitrary HTML attributes to add to the flash container.
## Slots

* `inner_block` - the optional inner block that renders the flash message.

# `flash_connection_group`

# `flash_group`

Shows the flash group with standard titles and content.

## Examples

    <.flash_group flash={@flash} />

## Attributes

* `flash` (`:map`) (required) - the map of flash messages.
* `id` (`:string`) - the optional id of flash container. Defaults to `"flash-group"`.

# `header`

Renders a header with title.

## Attributes

* `class` (`:string`) - Defaults to `nil`.
## Slots

* `inner_block` (required)
* `subtitle`
* `actions`

# `hide`

# `hide_modal`

# `input`

Renders an input with label and error messages.

A `Phoenix.HTML.FormField` may be passed as argument,
which is used to retrieve the input name, id, and values.
Otherwise all attributes may be passed explicitly.

## Types

This function accepts all HTML input types, considering that:

  * You may also set `type="select"` to render a `<select>` tag

  * `type="checkbox"` is used exclusively to render boolean values

  * For live file uploads, see `Phoenix.Component.live_file_input/1`

See https://developer.mozilla.org/en-US/docs/Web/HTML/Element/input
for more information. Unsupported types, such as hidden and radio,
are best written directly in your templates.

## Examples

    <.input field={@form[:email]} type="email" />
    <.input name="my-input" errors={["oh no!"]} />

## Attributes

* `id` (`:any`) - Defaults to `nil`.
* `name` (`:any`)
* `label` (`:string`) - Defaults to `nil`.
* `value` (`:any`)
* `class` (`:string`) - Defaults to `nil`.
* `label_class` (`:string`) - Defaults to `nil`.
* `type` (`:string`) - Defaults to `"text"`. Must be one of `"checkbox"`, `"color"`, `"date"`, `"datetime-local"`, `"email"`, `"file"`, `"hidden"`, `"month"`, `"number"`, `"password"`, `"range"`, `"search"`, `"select"`, `"tel"`, `"text"`, `"textarea"`, `"time"`, `"url"`, or `"week"`.
* `field` (`Phoenix.HTML.FormField`) - a form field struct retrieved from the form, for example: `@form[:email]`.
* `errors` (`:list`) - Defaults to `nil`.
* `checked` (`:boolean`) - the checked flag for checkbox inputs.
* `prompt` (`:string`) - the prompt for select inputs. Defaults to `nil`.
* `options` (`:list`) - the options to pass to `Phoenix.HTML.Form.options_for_select/2`.
* `multiple` (`:boolean`) - the multiple flag for select inputs. Defaults to `false`.
* Global attributes are accepted. Supports all globals plus: `["accept", "autocomplete", "capture", "cols", "disabled", "form", "list", "max", "maxlength", "min", "minlength", "multiple", "pattern", "placeholder", "readonly", "required", "rows", "size", "step"]`.

# `label`

Renders a label.

## Attributes

* `for` (`:string`) - Defaults to `nil`.
* `class` (`:string`) - Defaults to `nil`.
## Slots

* `inner_block` (required)

# `list`

Renders a data list.

## Examples

    <.list>
      <:item title="Title">{@post.title}</:item>
      <:item title="Views">{@post.views}</:item>
    </.list>

## Slots

* `item` (required) - Accepts attributes:

  * `title` (`:string`) (required)

# `modal`

Renders a modal.

## Examples

    <.modal id="confirm-modal">
      This is a modal.
    </.modal>

JS commands may be passed to the `:on_cancel` to configure
the closing/cancel event, for example:

    <.modal id="confirm" on_cancel={JS.navigate(~p"/posts")}>
      This is another modal.
    </.modal>

## Attributes

* `id` (`:string`) (required)
* `show` (`:boolean`) - Defaults to `false`.
* `on_cancel` (`Phoenix.LiveView.JS`) - Defaults to `%Phoenix.LiveView.JS{ops: []}`.
## Slots

* `inner_block` (required)

# `show`

# `show_modal`

# `simple_form`

Renders a simple form.

## Examples

    <.simple_form for={@form} phx-change="validate" phx-submit="save">
      <.input field={@form[:email]} label="Email"/>
      <.input field={@form[:username]} label="Username" />
      <:actions>
        <.button>Save</.button>
      </:actions>
    </.simple_form>

## Attributes

* `for` (`:any`) (required) - the data structure for the form.
* `as` (`:any`) - the server side parameter to collect all input under. Defaults to `nil`.
* `action_class` (`:string`) - Defaults to `nil`.
* `opts` (`:list`) - Extra attributes.
* Global attributes are accepted. the arbitrary HTML attributes to apply to the form tag. Supports all globals plus: `["autocomplete", "name", "rel", "action", "enctype", "method", "novalidate", "target", "multipart"]`.
## Slots

* `inner_block` (required)
* `actions` - the slot for form actions, such as a submit button.

# `table`

Renders a table with generic styling.

## Examples

    <.table id="users" rows={@users}>
      <:col :let={user} label="id">{user.id}</:col>
      <:col :let={user} label="username">{user.username}</:col>
    </.table>

## Attributes

* `id` (`:string`) (required)
* `rows` (`:list`) (required)
* `row_id` (`:any`) - the function for generating the row id. Defaults to `nil`.
* `row_click` (`:any`) - the function for handling phx-click on each row. Defaults to `nil`.
* `row_item` (`:any`) - the function for mapping each row before calling the :col and :action slots. Defaults to `&Function.identity/1`.
## Slots

* `col` (required) - Accepts attributes:

  * `label` (`:string`)
* `action` - the slot for showing user actions in the last table column.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
