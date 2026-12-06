# `Bonfire.Gatherings.EventPresets`
[🔗](https://github.com/bonfire-networks/bonfire_gatherings/blob/main/lib/contexts/event_presets.ex#L1)

The presets the event composer offers (`event_presets` in `:bonfire_gatherings` config), each bundling who can see the event (a post boundary preset) with who can attend it (a slug of the `membership` dimension).

The composer starts on `default_key/1`: the person's (else the instance's) `[:bonfire_gatherings, :default_event_preset]` setting, else the preset that matches their default post boundary.

A preset is chosen in the composer's dropdown. Its attendance can then be changed on its own, in the boundary modal's "Who can attend" section. The choice lives in the composer's `smart_input_opts` as `type_policy_choice` (a preset key) and `type_policy_membership` (a membership slug), and reaches `create_event` as the `policy_choice` and `policy_membership` form fields.

# `boundaries_for`

The boundary the composer holds: the default preset's while nothing has been chosen and the boundary is still the default post one, else the one it has.

# `choose`

What choosing in the dropdown (`%{"id" => preset key}`) or in the section (`%{"choice" => membership slug}`) sets, as `{:ok, boundary to hold (nil to keep the current one), new smart_input_opts entries}`.

# `default_key`

The preset key the composer starts on: the setting, if it names a preset, else the one matching the default post boundary (public: open, local: local community, anything else: private).

# `explicit_key`

The preset key the person (else the instance) has set as their default, if it names a preset, with no fallback: nil when none is set.

# `get`

A preset's config map (`label`, `description`, `icon`, `visibility`, `membership`), or nil.

# `keys`

The preset keys, in the order they are offered.

# `membership_for`

The attendance slug to apply to a new event, from the form's `policy_membership` and `policy_choice` fields (a missing or unknown one falls back to the preset's, and that to the default preset's).

# `membership_slugs`

The membership slugs offered in the "Who can attend" section, in order.

# `policy`

What the composer's dropdown and the modal's section show: the dropdown's options, the boundary the composer holds, the chosen attendance and the attendance choices.

# `setting_keys`

The setting that holds the default preset key.

# `slug`

The slug of a boundary list's first entry (`[{"public", "Public"}]` gives `"public"`).

# `to_boundaries`

A preset's visibility as a boundary list.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
