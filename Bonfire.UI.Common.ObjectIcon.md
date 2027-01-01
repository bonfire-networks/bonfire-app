# `Bonfire.UI.Common.ObjectIcon`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/icons/object_icon.ex#L1)

The icon that stands for an object (`name/2`), and the shape of an icon as an SVG (`svg/1`) for where the stylesheet doesn't reach, such as inside an image.

# `name`

The name of the icon for an object, or for an `:invite`. nil for a type that has none, and for an organisation.

A group or topic has the one it picked, if any. An event, an article, a post and so on have the one that their composer declares (`c:Bonfire.UI.Common.SmartInputModule.smart_input_icon/1`).

It only reads what is loaded and makes no queries, so a group without its settings has the icon of any group, and a user without `:shared_user` that of a person.

Options:
- `object_type`: when the caller knows it already
- `reply?`: whether a post is a reply, which has an icon of its own

# `svg`

The SVG of an icon by its name, in `currentColor`, or nil if it isn't in the compiled set. It reads the stylesheet each time, so it is for an image that is made now and then, not for a page.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
