# `Bonfire.UI.Common.ReusableModalLive`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/modals/reusable_modal_live.ex#L1)

The classic **modal**

## Properties

* **id** *:string, required: true* - The id of the live component (required by LiveView for stateful components).

* **source_inspector_attrs** *:map, default: %{}*
* **title_text** *:string, default: nil* - The title of the modal. Only used if no title slot is passed.
* **image_preview** *:boolean, default: false* - If the modal is a preview of an image, set this to true.
* **title_class** *:css_class, default: nil* - The classes of the title of the modal
* **modal_class** *:css_class, default: ""* - The classes of the modal.
* **wrapper_class** *:css_class, default: nil* - The classes of the modal wrapper.
* **action_btns_wrapper_class** *:css_class, default: nil* - The classes around the action/submit button(s) on the modal
* **cancel_btn_class** *:css_class, default: nil* - The classes of the close/cancel button on the modal. Only used if no close_btn slot is passed.
* **cancel_label** *:string, default: nil*
* **show** *:boolean, default: false* - Force modal to be open
* **form_opts** *:map, default: %{}*
* **no_actions** *:boolean, default: false* - Optional prop to hide the actions at the bottom of the modal
* **no_header** *:boolean, default: false* - Optional prop to hide the header at the top of the modal
* **no_backdrop** *:boolean, default: false*
* **overflow** *:boolean, default: false*
* **modal_assigns** *:any, default: []* - Additional assigns to pass on to the optional modal sub-component

* **opts** *:keyword, default: []* - Additional attributes to add onto the modal wrapper

* **autocomplete** *:list, default: []*
* **xl** *:boolean, default: false* - Optional prop to make the modal wider

## Slots

* **open_btn, arg: [autocomplete: :list, value: :any]** - Slots for the contents of the modal, title, buttons...

* **action_btns**
* **cancel_btn**
* **title**
* **default, arg: [autocomplete: :list, value: :any]**

# `close_js`

The client side of closing: send `event` to the modal, then give keyboard focus back to the
element that opened it (`JS.push_focus` in `OpenModalLive`), or to the main content when that
element is gone or the modal was opened from the server (WCAG 2.4.3).

# `default_assigns`

# `handle_event`

# `modal_id`

# `mount`

# `render`

# `set`

# `sigil_p`
*macro* 

# `update`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
