# `Bonfire.UI.Common.Testing.Helpers`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/testing/helpers.ex#L1)

# `assert_field_error`

> This function is deprecated. Use assert_form_field_error/3 instead.

# `assert_field_good`

> This function is deprecated. Use assert_form_field_error/3 instead.

# `assert_flash`

# `assert_flash_kind`

# `assert_flash_message`

# `assert_form_field_error`

Helper function to test errors in form fields. Compatible with most recent versions of phoenix, unlike deprecated
assert_field_error.

# `assert_form_field_good`

# `assert_has_count`

# `assert_has_or`

# `assert_has_or_open_browser`

# `assert_has_text`

# `component_selector`

A CSS selector for a stateful component whose id comes from `Bonfire.UI.Common.ComponentID.new/3`, eg. `component_selector(Bonfire.Classify.Web.JoinButtonLive, id(group))`, whichever parent rendered it. Options:
- `parent:` only the one rendered with that parent id (as passed to `new/3`), eg. to tell the group hero's Follow button from the Join button's own follow toggle for the same group
- `suffix:` an element whose id is derived from the component's, eg. `"-leave"` for the Leave dialog's button

# `composer_view`

The LiveView the composer lives in: the sticky `PersistentLive` child where the page has one, else the page itself.

Read or submit the composer through this rather than the page. A Reply press reaches the composer as a message to that child (`PersistentLive.maybe_send/2`), and `render/1` on the child is a synchronous call, so the message is handled before the read. The page's copy can still show the composer's unopened defaults.

# `conn`

# `conn`

# `conn`

# `eventually`

Calls `fun` until it returns something other than `nil`, `false` or `[]`, up to `tries` times 50ms apart (2 seconds by default), and returns its last result. For what arrives a moment later from another process, eg. a broadcast's update to a component, or the `Accept` another instance sends back for a follow, rather than a fixed sleep.

    assert eventually(fn -> Follows.following?(me, someone_elsewhere) end)

# `fake_account!`

# `fake_admin!`

# `fake_user!`

# `fake_user_and_conn!`

# `fancy_fake_user!`

# `fancy_fake_user_on_test_instance`

# `find_flash`

# `find_form_error`

> This function is deprecated. Use find_form_field_error/2 instead.

# `find_form_field_error`

# `floki_attr`

# `floki_click`

# `floki_live`

# `floki_redirect`

# `floki_response`

# `floki_submit`

# `forwarded_to`

Where the answer to a form post leads outside this instance: follows it to the page that forwards by itself (see `Bonfire.UI.Common.ExternalForward`), as a browser would, and returns that page's target.

# `get_conn_render`

The static render a browser gets from a GET of `path`, as a `PhoenixTest` session, with no LiveView connected.

`PhoenixTest.visit/2` connects a LiveView on every LiveView page. A guest has no LiveView socket, so a guest sees only this render: use it to test what a guest gets. Assert on it with `assert_has/3`, `refute_has/3` and the other `PhoenixTest` helpers.

    conn()
    |> get_conn_render("/groups/discover")
    |> assert_has("a[data-id=next_page]")

Redirects are not followed: the session holds the 3xx response. Clicking a link from the session goes through `visit/2`, which connects a LiveView on a LiveView page; call this again with the link's path to stay on the static render.

# `go_target`

Where a response says to go after signing in: what the app itself (`Bonfire.UI.Common.go_after/1`) reads on the next request, with the cookies the browser would send back.

# `live_assigns`

The current assigns of a LiveView, given a `PhoenixTest` session, a `LiveViewTest` view, or a pid.

For working out why a test sees what it sees; assert on rendered output rather than on assigns.

    live_assigns(session)[:feed_filters]

# `live_async_wait`

# `live_pubsub_wait`

Wait for the LiveView to receive any queued PubSub broadcasts

# `live_select_simulate_search`

Simulates typing in a `LiveSelect` autocomplete: notifies the component (un-hides the
dropdown), then pushes `"live_select_change"` to `target` (the configured
`event_target`). Returns the LiveSelect DOM id; pass `ls_id` if the page has several.

# `live_sockets_disconnect`

Disconnect all LiveViews associated with current user or account

# `live_view_stop`

Stop a specific LiveView

# `open_menu`

Opens one of the composer's lazily loaded menus (e.g. `composer_audience_picker` or `composer_visibility_picker`) by pressing its trigger, as a person would, so its `load` event runs before its options are read.

# `open_more_menu`

Opens an activity's "More actions" menu in a `PhoenixTest` session, so the rows it loads on opening (boundary details, edit, delete…) are rendered. Expects a single activity menu on the page.

# `qualifiers_to_input_name`

# `refute_has_or`

# `refute_has_or_open_browser`

# `refute_has_text`

# `render_stateful`

Render a STATEFUL component (Surface OR converted plain live component) by module.
Checks `component_type`: a still-Surface module renders via `render_surface`, a converted
plain live component via `render_component(mod, …)` (with an `id`).

# `render_stateless`

Render a STATELESS component (Surface OR converted plain function component) by module.
Checks `component_type`: a still-Surface module renders via `render_surface`, a converted
plain function component via `render_component(&mod.render/1, …)`.

# `save_page_html`

Writes the page as it stands to a file, and returns the session so a pipeline carries on.

For working out why a selector matched nothing: `open_browser/1` wants a display and leaves nothing behind to grep, while a file on disk can be searched by the next command. Drop the call once the answer is in hand.

# `session_conn`

# `static_href`

The `href` of the one element `selector` finds on the static render in a `get_conn_render/2` session, to fetch with `get_conn_render/2` again.

Clicking the link through `PhoenixTest.click_link/3` goes through `visit/2`, which connects a LiveView, so a guest test reads the href and fetches it instead:

    conn()
    |> get_conn_render("/users")
    |> static_href("a[data-id=next_page]")

# `submit_composer`

Submits the composer with `content`, as pressing Post would.

The fields the composer already holds are sent along, so this finishes whatever the page set up, such as a Reply press's `reply_to`, `context_id` and boundaries. `extra_params` adds or overrides fields, e.g. `%{"context_id" => group_id}` to post into a group from a page that sets none.

`open: selector` first presses the button that opens the composer on this page, such as a group page's `#inline_composer_placeholder_open` or the `[data-role=composer_button]` one, so the composer holds what that button gives it (a group's `context_id` and boundaries) rather than what a test passes by hand.

Takes a `PhoenixTest` session, returning the session, or a `LiveViewTest` view, returning the render result. `PhoenixTest` cannot fill the body itself, since the editor fills a hidden input from JS.

# `wait_async`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
