# `Bonfire.UI.Common`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/ui_common.ex#L1)

A library of common utils and helpers used across Bonfire extensions

- Many common functions for web UIs 
- Common and generic re-usable components
- Etc

## Handy commands

## Copyright and License

Copyright (c) 2022 Bonfire Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program.  If not, see <https://www.gnu.org/licenses/>.

# `assign_error`

# `assign_flash`

# `assign_generic`

# `assign_generic`

# `assign_global`

# `assign_global`

# `assigned_object_or_id`

The object this socket holds, when it is the one an event names by `id`, else the `id`. Looked for at each of `paths` in the assigns, in order (by default only `object`), eg. `[[:object], [:activity, :object]]` for a component holding an activity.

An event carries only an id. When it reaches the component that renders the button, that component's `object` is the one meant, already loaded; when it reaches the page's LiveView, the page's `object` may be something else on the same page (a Follow button for someone taking part in a thread, on the thread's page), so it's used only when the ids match.

# `assigns`

# `assigns_clean`

# `assigns_merge`

# `assigns_merge`

# `assigns_minimal`

# `assigns_subscribe`

# `batch_update_many_async`

Like `update_many_async/3`, but to run several update/preload functions in parallel

# `batch_update_many_async`

# `can?`

# `cast_public`

Warning: this will set assigns for any/all users who subscribe to them. You want to `cast_self/2` instead if dealing with user-specific actions or private data.

# `cast_self`

# `click_elements`

Creates a JS command to click all elements matching the specified data-id within a container.

## Parameters

* `container_selector` - CSS selector for the container element
* `selector` - The type of element or CSS selector to match (defaults to "a")

## Example

    click_elements_with_data_id("#user_list", "a.follow_button")

# `click_with_data_id`

Creates a JS command to click all elements matching the specified data-id within a container.

## Parameters

* `container_selector` - CSS selector for the container element
* `data_id` - The value of the data-id attribute to match (eg. "follow")
* `element_type` - The type of element to match (defaults to "a")

## Example

    click_elements_with_data_id("#user_list", "follow", "button")

# `code_of_conduct_set?`

Whether this instance has a code of conduct at all.

`/conduct` is always a route and shows whatever `[:bonfire, :terms, :conduct]` holds, so an instance that set nothing has a page with nothing on it. One question with two readers: whether the footer links there, and whether a getting-started step asks anybody to read it.

Not in `Bonfire.UI.Common.RuntimeConfig`, where the step that uses it is declared, because a config module's `import Config` and this module's `Config` are different modules and cannot both be in scope.

# `component_attrs`

A component's declared props/attrs (`[%{name:, opts:}]`, `opts` carrying `:default`),
regardless of HOW it declares them — unioning every source, each read its native way:

  * still-Surface `prop` → `Surface.API.get_props/1`
  * plain Phoenix `attr` → `__components__/0` (LiveView-native)
  * `surf_live_attr` `live_attr` (the cases `attr` can't express: live-component / internal defaults) → `SurfLiveAttr.live_attrs/1`

`live_attr` wins on a name clash. `fun` is the component function whose attrs to read
(defaults to `:render`). A module uses one declaration style, so sources don't overlap.

# `component_data`

# `component_default_assigns`

# `component_type`

Classifies a component module:

  * still-Surface module → its own `component_type/0`
    (`Surface.Component` or `Surface.LiveComponent`)
  * else, LiveView's `__live__/0` present → `Phoenix.LiveComponent`
  * else → `Phoenix.Component`

Order matters: Surface live components ALSO export `__live__/0`, so check Surface's `component_type/0` first.

# `copy_go`

copies the `go` param into a query string, if any

# `current_url`

# `current_user_or_remote_interaction`

# `declared_extension`

# `deterministic_dom_id`

Generates a deterministic DOM ID based on component type, object ID, context, and parent ID.

## Parameters
- component_type: The type or name of the component
- object_id: The ID of the object being displayed
- context: The context where the component is displayed (optional)
- parent_id: The ID of the parent component (optional)

## Returns
A string with format: component_type_parent_id_context_object_id

## Examples

    iex> deterministic_dom_id("dropdown", "user789")
    "dropdown_user789"

    iex> deterministic_dom_id("modal", "post123", "feed", "container456")
    "modal_container456_feed_post123"

# `dynamic_component`

Renders a function component chosen at runtime — the plain-LiveView replacement for Surface's `<StatelessComponent module={...}>` (see the docs' [dynamic component rendering](https://hexdocs.pm/phoenix_live_view/Phoenix.Component.html#module-dynamic-component-rendering)pattern). `module` is applied as a function component (its `render/1`, or
`@function`) with the remaining assigns and slots forwarded. Pair it with `maybe_component/2` at the call site, which resolves a disabled module to `DisabledModuleLive` rather than nil, so `module` is always renderable:

    <.dynamic_component module={maybe_component(Some.Live, @__context__)} foo={@bar} />

A stateful `<StatefulComponent>` maps instead to Phoenix's own
`<.live_component module={...}>`, which takes a dynamic module natively.

# `filename_for_module_template`

# `go_after`

Where to go after signing in, as `set_go_after/2` saved it: earlier in this request, or in the cookie the browser sent back, if it hasn't expired it. A cookie that doesn't decrypt (planted, or from another key) is dropped by Plug.

# `go_query`

Generate a query string adding a `go` redirection path to the URI (for redirecting somewhere after auth flows).
It is recommended to use `set_go_after/2` where possible instead.

# `guest_interaction_url`

Where to send a logged-out visitor who tries to `verb` an object.

Only user profiles have an `/interact/:type` deeplink (the `/@:username/:tab/:extra` route,
handled in `Bonfire.UI.Me.ProfileLive`), which renders the remote-interaction form in the
context of the profile being acted on. No other object type has such a route, so appending
`/interact/<verb>` to eg. a post's path 404s — those go to the standalone
`/remote_interaction` page instead, falling back to local login when no canonical URL can be
resolved for the object.

# `hero_icons_list`

# `http_accepts?`

Whether the request's `Accept` header includes the given media type, for content negotiation at LiveView mount time (e.g. serving the markdown or RSS variant of a browser page).

Reads the copy of the header that `save_accept_header/2` (see `Bonfire.UI.Common.EndpointTemplate`) puts in the session, so it takes the LiveView `session` map rather than a conn.

## Examples

    iex> http_accepts?(%{"accept_header" => "text/markdown"}, "text/markdown")
    true

    iex> http_accepts?(%{"accept_header" => "text/html,application/xhtml+xml;q=0.9"}, "text/markdown")
    false

    iex> http_accepts?(%{}, "text/markdown")
    false

# `internal_go_path?`

Whether a `go` target stays on this instance: a local path (a single leading `/`, so neither `//host` nor `/\host`, which browsers read as another host), or an absolute URL whose scheme, host and port are exactly this instance's (no userinfo, so a look-alike such as `https://our.host@evil.example` never passes).

# `js_hide`

Hides element using LiveView JS when connected, vanilla JS when not.

## Options
Same as `Phoenix.LiveView.JS.hide/1`:
- `:to` - DOM selector to hide. Defaults to the clicked element.

## Examples
    <button onclick={js_hide()}>Hide self</button>
    <button onclick={js_hide(to: "#error")}>Hide error</button>

# `js_hybrid`

Creates a JavaScript function call that executes LiveView JS when connected, vanilla JS when not.

Escapes quotes in both JS strings and wraps them in a JS_exec.call() function.

## Parameters
- `lv_js` - A Phoenix.LiveView.JS command or encoded string
- `vanilla_js` - A vanilla JavaScript string

# `js_hybrid_action`

Combines LiveView JS and vanilla JS into a hybrid command that works whether the socket is connected or not.

Takes a LiveView JS command and vanilla JS action with options, then creates a hybrid function call.

## Parameters
- `lv_js` - A Phoenix.LiveView.JS command
- `vanilla_js` - A string representing the vanilla JS action (e.g., "toggle('hidden')")
- `opts` - Options including `:to` selector

# `js_show`

Shows element using LiveView JS when connected, vanilla JS when not.

## Options
Same as `Phoenix.LiveView.JS.show/1`:
- `:to` - DOM selector to show. Defaults to the clicked element.

## Examples
    <button onclick={js_show()}>Show self</button>
    <button onclick={js_show(to: "#modal")}>Show modal</button>

# `js_take_focus`

Moves the focus to `target` inside the element with this `id`, unless it is on a link or button there already.

For the `phx-mounted` of what takes the place of a button once it is pressed: losing that button would leave keyboard and screen reader users at the top of the page.

## Examples

    iex> js_take_focus("steps", "[data-id=next]") == Phoenix.LiveView.JS.focus(to: "#steps:not(:has(a:focus, button:focus)) [data-id=next]")
    true

# `js_toggle`

Toggles element visibility using LiveView JS when connected, vanilla JS when not.

## Options
Same as `Phoenix.LiveView.JS.toggle/1`:
- `:to` - DOM selector to toggle. Defaults to the clicked element.

## Examples
    <button onclick={js_toggle()}>Toggle self</button>
    <button onclick={js_toggle(to: "#content")}>Toggle content</button>

# `js_vanilla_action`

Generates vanilla JavaScript for DOM manipulation with optional selector targeting.

Creates JavaScript that either operates on the current element (`this`) or targets elements via querySelector.

## Parameters
- `action` - The classList action to perform (e.g., "toggle('hidden')", "add('active')")
- `opts` - Options including `:to` for element selector

## Examples

    iex> js_vanilla_action("toggle('hidden')", [])
    "this.classList.toggle('hidden')"

    iex> js_vanilla_action("add('active')", to: "#button")
    "document.querySelectorAll('#button').forEach(el => el.classList.add('active'))"

    iex> js_vanilla_action("remove('disabled')", to: ".form-input")
    "document.querySelectorAll('.form-input').forEach(el => el.classList.remove('disabled'))"

# `listen_for_request_answers`

For each component socket whose `state_key` is `:requested` (eg. a follow or join button showing a pending request), subscribes this LiveView process, once, to where the answer will be broadcast (`Bonfire.Social.Requests.answered_topic/2`), so the button changes when the answer arrives. Returns what it was given.

Called from a component's `update_many`, which runs in the LiveView process (a preload run in a Task comes back to it as an update).

# `live_aliases`
*macro* 

# `live_render_component`

Special LiveView helper function which allows loading LiveComponents in regular Phoenix views: `live_render_component(@conn, MyLiveComponent)`

TODO: deduplicate if same as `render_inline`

# `live_render_with_conn`

# `live_upload_files`

Stores the files uploaded to `upload_field`, returning the stored media, in upload order.

# `live_upload_files_by_ref`

Like `live_upload_files/5`, as `{ref, media}` for each stored file (`ref` being its upload entry's), in upload order, eg. to put each stored file where the body has its `upload:<ref>`.

# `live_upload_files_checked`

Like `live_upload_files_by_ref/5`, but all or nothing: `{:ok, [{ref, media}]}` if every file was stored, else `{:error, message}` naming each file that failed and why, with every entry left in the upload, so the user can remove the failed one and send again. The files stored before a later one failed are deleted (their `Media` and every stored version), so the next send doesn't store them twice.

# `live_upload_files_into`

For a composer that publishes a body with its uploads (a post, event, page, poll or message): stores the files uploaded to `:files`, and puts each one the body places as `upload:<ref>` at its stored URL (see `Bonfire.Files.InlineMedia.swap_upload_refs/2`). The body is in `attrs` at `opts[:body_path]`, by default `[:post_content, :html_body]`, or at each of `opts[:body_paths]`, where `:each` stands for every value of a map or list (eg. `[:choices, :each, :name]` for a poll's options). Returns `{attrs, media}`, the media in upload order. If any file fails to upload it returns `{:error, message}` instead, the message naming each file that failed (by its upload entry's `client_name`) and why, and consumes nothing: every entry stays in the upload so the user can remove the failed one and send again.

# `markdown`

# `maybe_apply_or_ret`

# `maybe_assign`

# `maybe_assign_context`

# `maybe_component`

# `maybe_consume_uploaded_entries`

# `maybe_consume_uploaded_entry`

# `maybe_cute_gif`

# `maybe_last_sentry_event_id`

# `maybe_loading_msg`

# `maybe_push_event`

# `maybe_send_context`

As `maybe_assign_context/2`, for a stateful component whose saved setting is also drawn by the page around it: `assign_global/2` only reaches the component's own context, as `live_handler_via_module` isn't set on the socket its handler gets. Setting it there makes every component's `assign_global/2` redraw the page, which then passes components their old props back (eg. a thread's layout).

# `maybe_send_update`

# `maybe_set_go_after`

Stashes a `:go` return path from a params map's `"go"`/`:go` key (via `set_go_after/2`) when present, else returns the conn unchanged.

# `maybe_stream_insert`

Inserts one or many items in an existing stream.
See `Phoenix.LiveView.stream_insert/4` for opts.

# `opts_for_update_many_async`

# `patch_to`

# `path_fallback`

# `picked_media`

The media picked in the composer from the author's own (see its media picker), which `metadata` (the form's `upload_metadata`) carries as `upload_metadata[<media id>][media_id]`, beside its `alt`: the same `Media`, so it's attached again rather than uploaded again. Only the author's own media are taken (one query). An alt text that differs from the stored one is saved on the `Media`, so it changes for every post using it.

# `random_dom_id`

Generates a random DOM ID.

DEPRECATED: Use deterministic_dom_id/4 instead for consistent IDs across renders.

# `redirect_self`

# `redirect_to`

# `redirect_to_previous_go`

# `refusal_text`

What a disabled action button says, given why `Bonfire.Boundaries.interaction_refusal/4` refused it: federation when that's why, else the button's own `otherwise`.

# `remote_interaction_url`

Builds the local `/remote_interaction` URL for an object or an id.

Given the object, loaded with its locality, it puts the object's address in the link, or returns `nil` when another server couldn't reach it or no address can be worked out, so the caller falls back to signing in here (an empty address dead-ends on the remote server). Given only an id, it links with the id, and the remote interaction page looks the object up when opened and decides there.

# `render_inline`
*macro* 

Renders a HEEx template inline in a controller.

## Example

    use Bonfire.UI.Common.Web, :controller
    use Phoenix.Component

    def index(conn, _) do
      render_inline conn, ~H"<u><%= @current_user.name %></u>"
    end

# `rich`

# `rich_untrusted`

Like `rich/2`, for text that was not sanitised when stored (e.g. fields of remote objects kept as received): strings are sanitised first, or escaped when no sanitiser is available, so they never come out as raw HTML.

# `self_subscribe`

Subscribe to assigns targeted at the current account/user

# `send_self`

# `send_self_global`

# `session_logged_in?`

Whether the (fetched) session carries a login, a DB-free check for plugs/layouts.

Used to keep GUESTS COOKIELESS, with advantages:
- GDPR: nothing to consent to; 
- caching: no `Set-Cookie` busting shared caches on public pages; 
- the `Bonfire.UI.Common.OverloadShedPlug` cookie-presence check stays a correct login discriminator. 

Guest requests must never trigger a session WRITE, so e.g. the CSRF meta tag is only emitted when someone is logged in (guest LiveViews are dead renders that never connect, so the token would be useless to them anyway, while guest-usable FORMS like login/signup still generate their own hidden token + session write, the strictly-necessary case).

# `set_go_after`

Save a `go` redirection path (for redirecting somewhere after auth flows), in an encrypted cookie of its own that the browser deletes after `[Bonfire.UI.Common, :go_after_max_age]` (15 minutes by default).

Not in the session, which lasts for weeks: there, the target of a flow someone abandoned (an OAuth authorization, say) waited for their next sign-in and took them back into it.

# `show_activity_counts?`

Whether to display activity counts (likes/boosts/replies) in the UI.

Pass a pre-resolved boolean as `override` (e.g. assigned once per batch by an `update_many` preload) to skip the per-render settings lookup; `nil` falls back to reading the `[:ui, :show_activity_counts]` setting from the context.

# `socket_connected?`

Checks if the socket is connected.

## Examples

    iex> socket_connected?(%{socket_connected?: true})
    true

    iex> socket_connected?(%{socket_connected?: false})
    false

    iex> socket_connected?(%{__context__: %{socket_connected?: true}})
    true

    iex> socket_connected?(%Phoenix.LiveView.Socket{transport_pid: 1})
    true

    iex> socket_connected?(%Phoenix.LiveView.Socket{transport_pid: nil})
    false

# `stateful_component?`

Whether a component module is a live (stateful) one, rendered with an id: a `Surface.LiveComponent` or a `Phoenix.LiveComponent`, as `component_type/1` classifies it.

Limits: a module that isn't loaded is loaded first, and one that can't be (it doesn't exist) is not stateful, as is `nil`. A module that is no component at all is not stateful either, since `component_type/1` takes it for a `Phoenix.Component`.

# `templated`

# `templated_or_remote_markdown`

# `the_object`

# `undead_mount`

Run a function and expects tuple.
If anything else is returned, like an error, a flash message is shown to the user.

# `undead_on_mount`

# `undead_render`

# `undead_update`

# `uniq_assign`

# `update_endpoint_url`

Updates the Phoenix endpoint's `:url` config at runtime and restarts the endpoint.
Accepts a keyword list, domain, or full URL.

## Examples

    iex> update_endpoint_url([host: "newdomain.com", port: 443, scheme: "https"])
    :ok

    iex> update_endpoint_url("localhost")
    :ok

    iex> update_endpoint_url("https://example.com:443")
    :ok

    iex> update_endpoint_url("example.com")
    :ok

Optionally, you can pass a different endpoint or supervisor:

    iex> update_endpoint_url([host: "foo"], Bonfire.Web.Endpoint, Bonfire.Supervisor)
    :ok

# `update_many_async`

# `update_many_async`

# `user_socket_connected?`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
