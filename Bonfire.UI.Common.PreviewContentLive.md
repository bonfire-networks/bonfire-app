# `Bonfire.UI.Common.PreviewContentLive`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/modals/preview_content_live.ex#L1)

A special 'modal' for previewing objects from a feed without redirecting to a new view (so we can go back to where we were in the feed)

## Properties

* **id** *:string, required: true* - The id of the live component (required by LiveView for stateful components).

* **source_inspector_attrs** *:map, default: %{}*
* **title_text** *:string, default: nil* - The title of the modal. Only used if no title slot is passed.
* **title_class** *:css_class, default: nil* - The classes of the title of the modal
* **show** *:boolean, default: false* - Force modal to be open. This works with hide_main in layout_live,
which is the single source of truth for visibility state.

* **no_header** *:boolean, default: false* - Optional prop to hide the header at the top of the modal
* **modal_class** *:string, default: nil* - The classes of the modal.
* **opts** *:keyword, default: []* - Additional attributes to add onto the modal wrapper

## Slots

* **default, arg: [:autocomplete]** - Slots for the contents of the modal, title, buttons...

* **open_btn**
* **action_btns**
* **cancel_btn**
* **title**
* **extra_contents**

# `handle_event`

# `mount`

# `render`

# `sigil_p`
*macro* 

# `update`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
