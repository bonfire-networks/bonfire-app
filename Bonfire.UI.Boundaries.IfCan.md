# `Bonfire.UI.Boundaries.IfCan`
[🔗](https://github.com/bonfire-networks/bonfire_ui_boundaries/blob/main/lib/web/components/check/if_can_live.ex#L1)

Shows its content only if the viewer may do `check_object_boundary`'s verbs on `object`, checked in one batch for every `IfCan` on the page (`Bonfire.Boundaries.LiveHandler.maybe_check_boundaries/2`). Otherwise it shows `if_not` or `if_not_say`, or with neither renders an empty `hidden` root.
## Properties

* **id** *:string, required: true* - The id of the live component (required by LiveView for stateful components).

* **source_inspector_attrs** *:map, default: %{}*
* **object** *:any*
* **if_not_say** *:string, default: nil*
* **check_object_boundary** *:any, default: true* - The verbs to check, eg. `[:see]`, or `true` for `:read`. Falsy means no check, eg. when there's no viewer to check for, and the content shows.
* **boundary_can** *:boolean, default: false*

## Slots

* **default**
* **if_not**

# `handle_event`

# `mount`

# `render`

# `sigil_p`
*macro* 

# `update`

# `update_many`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
