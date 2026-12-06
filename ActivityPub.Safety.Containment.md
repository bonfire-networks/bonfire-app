# `ActivityPub.Safety.Containment`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/safety/containment.ex#L4)

This module contains some useful functions for containing objects to specific
origins and determining those origins.  They previously lived in the
ActivityPub `Transformer` module.

Object containment is an important step in validating remote objects to preventspoofing, therefore removal of object containment functions is NOT recommended.

# `contain_origin`

Checks that an imported AP object's actor matches the host it came from.

# `get_object`

# `restrict_unauthenticated_access?`

# `restrict_unauthenticated_access?`

# `visible_for_user?`

```elixir
@spec visible_for_user?(ActivityPub.Object.t() | nil, User.t() | nil) :: boolean()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
