# `Paginator.Page`
[🔗](https://github.com/bonfire-networks/paginator/blob/main/lib/paginator/page.ex#L1)

Defines a page.

## Fields

* `edges` - a list of entries contained in this page.
* `page_info` - meta-data attached to this page.

# `t`

```elixir
@type t() :: %Paginator.Page{edges: [any()] | [], page_info: Paginator.PageInfo.t()}
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
