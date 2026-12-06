# `Bonfire.Classify.Appearance`
[🔗](https://github.com/bonfire-networks/bonfire_classify/blob/main/lib/appearance.ex#L1)

The colour and the icon of a group, topic or label (a `Bonfire.Classify.Category`), kept in its own settings (`[:ui, :colour]` and `[:ui, :icon]`, scoped to the category).

The colour is a swatch name (`Bonfire.Common.Swatches`). `colour/1` is the category's own, else its parent's (a topic or a group, going up), else a swatch hashed from its id, so every category has one and the same one every time. The icon is the category's own only, or nil.

These only read what is on the struct, never loading it, so a category whose `:settings` (or `:parent_category`) are not preloaded is as if it had none set: callers that want them preload first (`preload/1`).

# `can_edit?`

Whether the user may change the category's colour and icon: whoever may edit the category's other settings (`Bonfire.Classify.ensure_update_allowed/2`: its creator, those who can edit or moderate it, and the instance's admins).

# `colour`

The swatch name the category shows: its own, else its parent's (and the parent's parent's, as far as they are loaded), else the one hashed from its id. nil only for no category.

# `icon`

The icon name the category has set, if any.

# `own_colour`

The swatch name the category has set itself, if any (a name outside the set counts as none).

# `preload`

Preloads what a lookup reads (`preloads/0`): one batched query for each level, for a list too.

# `preloads`

The preloads a lookup reads: the settings and the parent's settings (it works on a pointer with its mixins too, as an event's tags are).

# `reset_colour`

Removes the category's own colour, so its parent's or the hashed one shows again.

# `reset_icon`

Removes the category's own icon.

# `set_colour`

Sets the category's colour to a swatch of the set (`opts` as for `Bonfire.Common.Settings.put/3`, with the `current_user`).

# `set_icon`

Sets the category's icon to a name like `ph:music-notes-fill`.

# `settings_loaded?`

Whether the category's settings are loaded: if not, what `colour/1` and `icon/1` give is only the fallback, so a caller that would rather show nothing than a fallback checks this.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
