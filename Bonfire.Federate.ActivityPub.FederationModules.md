# `Bonfire.Federate.ActivityPub.FederationModules`
[🔗](https://github.com/bonfire-networks/bonfire_federate_activitypub/blob/main/lib/federation_modules.ex#L2)

A automatically-generated global list of federation modules which can queried by activity and/or object type.

To add a module to this list, you should declare `@behaviour Bonfire.Federate.ActivityPub.FederationModules` in it and define a `federation_module/0` function which returns a list of object and/or activity types which that module handles.

Example:
```
@behaviour Bonfire.Federate.ActivityPub.FederationModules
def federation_module,
  do: [
    "Announce",
    {"Create", "Announce"},
    {"Undo", "Announce"},
    {"Delete", "Announce"}
  ]
```

You should also then implement these two functions:
- for outgoing federation: `ap_publish_activity(subject_struct, verb, object_struct)`
- for incoming federation: `ap_receive_activity(subject_struct, activity_json, object_json)`

# `federation_module`

```elixir
@callback federation_module() :: any()
```

Get a Federation Module identified by activity and/or object type, given a activity and/or object (string or {activity, object} tuple).

# `app_modules`

# `federation_module`

# `federation_module!`

Look up a Federation Module, throw :not_found if not found.

# `federation_modules`

Look up many types at once, throw :not_found if any of them are not found

# `federation_modules_data_types`

# `maybe_federation_module`

# `modules`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
