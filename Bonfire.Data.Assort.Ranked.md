# `Bonfire.Data.Assort.Ranked`
[🔗](https://github.com/bonfire-networks/bonfire_data_assort/blob/main/lib/ranked.ex#L1)

A reusable table to link child or related items and also rank sibling items.

Usage (for global ranking, otherwise you should specify scope):
```
{:ok, first} = Bonfire.Data.Assort.Ranked.changeset(%{item_id: "01FGTH48ZZD08ADBHQ260KYJHW"}) |> repo().insert
second = Bonfire.Data.Assort.Ranked.changeset(%{item_id: "01FGTH0N3YPBS5MNNAEAEVV54J"}) |> repo().insert

import Ecto.Query
Bonfire.Data.Assort.Ranked |> order_by(:rank) |> repo().all

first |> Bonfire.Data.Assort.Ranked.changeset(%{rank_set: :last}) |> repo().update

Bonfire.Data.Assort.Ranked |> order_by(:rank) |> repo().all
```

# `changeset`

# `preload_order`

A `preload_order` for a `many_to_many` joined through this table, so the items come back in rank order rather than in whatever order the database returns them (Ecto binds the join table last).

---

*Consult [api-reference.md](api-reference.md) for complete listing*
