# `Bonfire.UI.Common.SmartInput.LiveHandler`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/smart_input/smart_input_live_handler.ex#L1)

# `active_smart_input_component`

# `active_smart_input_components`

# `activity_type_or_reply`

# `all_smart_input_components`

# `assign_open`

Open the composer by setting assigns

# `cancel_all_uploads`

Cancel all pending uploads for the smart input
This is useful when closing the composer or resetting it

# `clear_draft_status`

Ends the draft on the composer that owns it (`SmartInputContainerLive`, or an inline composer): after a post, a discard, or a reset sent from elsewhere.

# `close_smart_input`

# `confirm_close_smart_input`

# `handle_event`

# `inline_collapse`

# `inline_expand`

# `inline_focus`

# `max_length`

# `maximize`

# `maybe_from_json`

# `maybe_from_json_string`

# `merge_smart_input_opts`

Merges new opts with existing ones, maintaining important state
Use this helper for consistent merging across functions

# `minimize`

# `open`

# `open_base_type`

Like `open_type/3`, back to the base post composer.

# `open_quoting`

Opens the composer on `object_id` as a quote (quoting it, or broadcasting it with `extra_assigns`), previewed below the composer as a card.

As replying does (`Threads.LiveHandler`): the card's own object and loaded boundary, which the pressed button's component holds, else loaded here, once, as the person. The preview shows it only from a boundary that lets them read it, so `quoted_boundary` goes with it as `reply_to_boundary` goes with a reply.

# `open_type`

# `open_with_text_suggestion`

# `refused`

After the server refused what the composer sent: keep the composer as it is and give back the dock button that `submitting/1` disabled.

# `replace_input_next_time`

# `reply_audiences`

The audiences a reply to `reply_to` may choose, falling back to the personal choices when groups are not enabled.

# `reply_context_keys`

Keys that scope the composer to a reply target (a group/topic, specific circles, or mentions). Used to clear reply-specific state while preserving the draft.

# `reply_to_param`

# `reset_input`

# `reset_submitting`

# `set`

Set assigns in the smart input from anywhere in the app (whether using a live component or sticky live view)

# `set_smart_input_opts`

# `set_smart_input_opts`

# `set_smart_input_text`

# `show_expanded`

# `show_main`

# `sigil_p`
*macro* 

# `smart_input_name`

# `submitting`

# `switch_smart_input_type`

# `toggle_class`

# `toggle_expanded`

# `tray_types`

The types the composer's tray offers: enabled smart input modules other than `base`, unless `smart_input_tray?/0` says no.

# `type_icon`

Iconify name for a smart-input type in the composer's picker (behaviour-driven).

# `type_label`

Human-readable label for a smart-input type in the composer's picker (behaviour-driven).

# `type_policy_module`

The module of a create-object type that declares a policy dropdown (`SmartInputModule.smart_input_policy/3`), or nil.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
