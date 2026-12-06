# `Bonfire.UI.Common.LiveExampleLive`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/live_example/live_example_live.ex#L1)

Shows the real component of an examples module, with the fake data of one of its examples, in a page such as a guide (see `Bonfire.Common.Docs.example_parts/1`). The same examples module feeds the dev component catalogue at `/storybook`.

Clicks change only this copy, in memory: the component's events come here (as its `event_target`) and go to the examples module's `handle_event/3` when it has one, which returns the new attributes. It is a plain `Phoenix.LiveComponent`, not Bonfire's `:live_component`, whose event router would pass events such as `edit_verb_value` to the real handlers.

# `handle_event`

# `render`

# `update`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
