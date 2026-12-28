# `Bonfire.UI.Common.SidebarChildLinks`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/components/nav/sidebar_child_links/sidebar_child_links.ex#L1)

A sidebar row's link with the links under it, folded away in a `<details>`: the groups sidebar shows a group's topics so, the settings sidebar a page's sub-pages.

The caller gives the parent link (`:parent`), what sits in the disclosure button (`:summary`) and how a child renders (`:child`, given each item of `children`). The disclosure is open when the parent or a child is the current page (`parent_active` and a child's `active?`), unless the caller says otherwise with `open`. With no children there is no disclosure, only the parent link.

    <.sidebar_child_links id="row" children={@pages} parent_active={@active?} summary_label="Pages">
      <:parent><LinkLive to={@path}>{@name}</LinkLive></:parent>
      <:summary><span>caret</span></:summary>
      <:child :let={page}><LinkLive to={page.path}>{page.name}</LinkLive></:child>
    </.sidebar_child_links>

# `sidebar_child_links`

## Attributes

* `id` (`:string`) (required) - The id of the disclosure.
* `children` (`:list`) - Maps, each with `active?` to tell the current page. Defaults to `[]`.
* `parent_active` (`:boolean`) - Defaults to `false`.
* `open` (`:boolean`) - Forces the disclosure open or closed. Defaults to `nil`.
* `summary_label` (`:string`) - Defaults to `nil`.
* `class` (`:any`) - Defaults to `"group/sidebar-group !block"`.
* `summary_class` (`:any`) - Defaults to `nil`.
* `list_class` (`:any`) - Defaults to `"sidebar-child-list"`.
* `list_role` (`:string`) - The `data-role` of the list. Defaults to `"sidebar-topics"`.
* `item_class` (`:any`) - Defaults to `"!block w-full min-w-0 !pl-10 lg:!pl-12"`.
## Slots

* `parent`
* `summary`
* `child`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
