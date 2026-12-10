# `Bonfire.Common.Settings.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/settings/settings_live_handler.ex#L1)

# `handle_event`

Handles the settings events, told apart by the first argument.

## "delete"

Removes a setting, so whatever it defaults to applies again: the counterpart of `put`, with `keys` the same `"a:b:c"` string.

What a "Default" choice sends (`SettingsToggleThroupleLive`'s middle segment), since storing a blank would be a value of its own rather than no choice. Keys are read as existing atoms, since that is what a setting is stored under.

## "calm_reset"

Put a calm-settings consumer (see `Bonfire.Common.Settings.Calm`) back to its defaults: drop the admin's saved preset/toggles/knobs and undo whatever those had projected onto the running system.

The module arrives as a form param, so it is resolved to an EXISTING module and then required to implement the Calm behaviour and expose `reset_to_defaults/0`, as a param can never name something arbitrary to call. Instance settings are admin-only, so it checks that too rather than relying on the page's admin gate alone.

## "reset_theme"

Reverts the scope's own theme choices (mode + light/dark theme names) so the instance defaults cascade through again ("Follow instance theme", the default for new users).

Keeps the scope's saved custom-theme overrides: they only apply when the `:custom` mode is explicitly chosen again, and this way it isn't lost by trying out the instance theme.

## "put_custom_theme_token"

Saves one allow-listed custom-theme token, applies the updated theme immediately, and optionally closes the shared colour-picker modal.

## "reset_custom_theme_token"

Removes one stored custom-theme token so it inherits from the configured base theme again.

## "reset_custom_theme"

Resets the whole custom theme by removing every stored override.

Configured instance defaults may return when configuration is reloaded.

# `input_name`

# `maybe_assign_input_value_from_keys`

# `save_widget_order`

Saves a widget list's order as `%{key => position}` under `[:ui, setting, parent_item]`, as read by `Bonfire.UI.Common.WidgetsLive.sort_by_saved_order/3`.

# `scoped`

# `show_inherited_value`

For controls with no placeholder to hint at an inherited value (select, radios, toggle): with no value of this scope's own, show the parent scope's `:inherited_value` (from `maybe_assign_input_value_from_keys/1`) as chosen, rather than the first option or the off state.

    iex> show_inherited_value(%{current_value: nil, inherited_value: true})
    %{current_value: true, inherited_value: true}

    iex> show_inherited_value(%{current_value: false, inherited_value: true})
    %{current_value: false, inherited_value: true}

    iex> show_inherited_value(%{current_value: nil})
    %{current_value: nil}

# `sigil_p`
*macro* 

---

*Consult [api-reference.md](api-reference.md) for complete listing*
