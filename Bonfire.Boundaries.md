# `Bonfire.Boundaries`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/boundaries.ex#L1)

Bonfire's boundaries framework provides a flexible way to control user access to specific actions and data. It ensures that users can only see and do what they're authorized to.

You can create custom groups of contacts (circles) and grant them specific permissions to interact with you and your content. They can help you take control of your online presence and ensure that your data is shared only with the people you want.

> Boundaries are limits that you set for yourself or others to define what you're comfortable with.
> These limits can be physical, like curtains or doors; digital, like sharing settings on social media; in writing, like codes of conduct; emotional, like feeling comfortable to take time for self-care; or mental, like choosing what you pay attention to. In Bonfire, boundaries can help limit the type of interactions that others may have with you or things you post.
> Boundaries are important because they help you protect yourself, maintain your autonomy, and communicate your needs and expectations clearly.

## Glossary

| Term                                                  | Definition                                                                                           |
| ----------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| **Subject** or **User**                               | An individual who interacts with the system.                                                         |
| **[Circle](Bonfire.Boundaries.Circles.html)**         | A categorization method for users, allowing users to group other users (e.g., colleagues, friends).  |
| **[Verb](Bonfire.Boundaries.Verbs.html)**             | An action that a user can perform (e.g., read, reply).                                               |
| **Permission**                                        | A value indicating whether an action is allowed (`true`), denied (`false`), or `nil`.                |
| **[Grant](Bonfire.Boundaries.Grants.html)**           | Links a user or circle with a verb and permission.                                                   |
| **[ACL](Bonfire.Boundaries.Acls.html)**               | Access Control List, a collection of grants. Also called "boundary" or "boundary preset" in the app. |
| **[Controlled](Bonfire.Boundaries.Controlleds.html)** | Links an object to one or more ACLs, to determine access based on the grants.                        |
| **[Role](Bonfire.Boundaries.Roles.html)**             | A group of verbs linked to a permission.                                                             |

## Users and Circles

Circles are a way of categorizing users. Each user can have their own set of circles to categorize other users. Circles allow a user to group work colleagues differently from friends for example, and to allow different interactions for users in each circle or limit content visibility on a per-item basis.

## Verbs

Verbs represent actions users can perform, such as reading a post or replying to a message. Each verb has a unique ID and are defined in configuration.

## Permissions

A permission is a decision about whether the action may be performed or not. There are 3 possible values:

- `true`: yes, the action is allowed
- `false`: no, the action is explicitly denied (i.e. never permit)
- `null`/`nil`: unknown, the action isn't explicitly allowed (defaults to not allowed)

### Grants

A `Grant` links a `subject` (user or circle) with a `Verb` and a permission. It defines the access rights for a specific user or circle in relation to a particular action.

## ACLs

An `Acl` is a list of `Grant`s used to define access permissions for objects.

Because a user could be in more than one circle and each circle may have a different permission, when a user attempts an action on an object, the system combines all relevant grants to determine the final permission. This combination prioritizes permissions as follows: `false > true > nil`, resulting in:

| input   | input   | result  |
| :------ | :------ | :------ |
| `nil`   | `nil`   | `nil`   |
| `nil`   | `true`  | `true`  |
| `nil`   | `false` | `false` |
| `true`  | `nil`   | `true`  |
| `true`  | `true`  | `true`  |
| `true`  | `false` | `false` |
| `false` | `nil`   | `false` |
| `false` | `true`  | `false` |
| `false` | `false` | `false` |

In simpler terms, a final permission is granted only if the combined result is `true`. Think of it as requiring an explicit "yes" for permission, while "no" always takes precedence. Notably, `nil` acts as a sort of "weak no," it can be overridden by a `true` but not granting access on its own. This approach provides flexibility for implementing features like user blocking (`false` is crucial here).

For efficiency, `nil` is the assumed default and not stored in the database.

## Controlled - Applying boundaries to an object

The `Controlled` multimixin link an object to one or more ACLs. This allows for applying multiple boundaries to the same object. In case of overlapping permissions, the system combines them following the logic described above.

### Roles

Roles are groups of verbs associated with permissions. While not stored in the database, they are defined at the configuration level to enhance readability and user experience.

## Practical example: Surprise birthday party

Let's illustrate how boundaries work with a real-world example: planning a surprise party without the birthday girl finding out.

### 1. Setting up users

```elixir
iex> import Bonfire.Me.Fake
iex> organizer = fake_user!()
iex> birthday_girl = fake_user!()
iex> friends = [fake_user!(), fake_user!()]
iex> family = [fake_user!(), fake_user!()]
```

### 2. Define your Circles

Organize users into relevant circles (friends and family).

```elixir
iex> alias Bonfire.Boundaries.Circles
iex> {:ok, friends_circle} = Circles.create(organizer, %{named: %{name: "friends"}})
iex> Circles.add_to_circles(friends, friends_circle)
iex> Circles.is_encircled_by?(List.first(friends), friends_circle)
true
iex> {:ok, family_circle} = Circles.create(organizer, %{named: %{name: "family"}})
iex> Circles.add_to_circles(family, family_circle)
```

### 3. Create the ACL (boundary preset)

This boundary will control access to the surprise party plans.

```elixir
iex> alias Bonfire.Boundaries.Acls
iex> {:ok, boundary} = Acls.simple_create(organizer, "Surprise party")
```

### 4. Grant permissions

Allow friends to discover, read, and respond to party plans, while family members can also edit details and send invitations.

```elixir
iex> alias Bonfire.Boundaries.Grants
iex> Grants.grant(friends_circle.id, boundary.id, [:see, :read, :reply], true, current_user: organizer)
iex> Grants.grant(family_circle.id, boundary.id, [:see, :read, :reply, :edit, :invite], true, current_user: organizer)
```

Prevent the birthday person from accessing any party information.

```elixir
iex> Grants.grant(birthday_girl.id, boundary.id, [:see, :read], false, current_user: organizer)
```

### 5. Post about the party

```elixir
iex> alias Bonfire.Posts
iex> {:ok, party_plan} = Posts.publish(
        current_user: organizer,
        boundary: boundary.id,
        post_attrs: %{post_content: %{name: "Surprise party!"}})
```

### 6. Double-check applied boundaries

```elixir
iex> Boundaries.can?(List.first(friends).id, :read, party_plan.id)
true
iex> Boundaries.can?(List.first(family).id, :invite, party_plan.id)
true
iex> Boundaries.can?(birthday_girl.id, :see, party_plan.id)
false
iex> Boundaries.load_pointer(party_plan.id, current_user: birthday_girl)
nil
```

By following these steps, the organizer can effectively manage access to ensure the birthday girl cannot see the party plans, while friends and family can.

## Copyright and License

Copyright (c) 2020 Bonfire Contributors

This Source Code Form is subject to the terms of the Mozilla Public License, v. 2.0. If a copy of the MPL was not distributed with this file, You can obtain one at http://mozilla.org/MPL/2.0/.

# `boundaries_on_objects`

The boundary each of these objects has for the viewer, as a map of object id to `%{id: object_id, object_id: object_id, verbs: verbs, preset: preset}`, so templates can ask `can?/3` without a query each.

- `verbs`: what the viewer may do (`Queries.granted_verbs_on/2`, a guest's included), so `can?/3` answers in memory. A boundary built elsewhere with `verbs: nil` is asked about as the object it names, by its `id`
- `preset`: the object's preset ACL, which names its boundary ("Public", "Local"…, `Presets.preset_boundary_tuple_from_acl/3`)

Kept apart rather than merged: a merge made the preset ACL's id the boundary's id, so a boundary with no verbs had `can?/3` ask about the ACL instead of the object. `nil` for an object with neither.

Options:
- `presets`: a map of object id to preset ACL already loaded, instead of loading them
- `membership_object_ids`: the objects (among those listed) whose membership ACL ids are also loaded, in the query that loads the presets, and kept in their boundary as `membership_acl_ids` (a `MapSet`, empty for none), for `Presets.membership_slug_from_acl_ids/1`. The other boundaries have no such key. Not used with `presets`

# `boundary_guest_discoverable?`

Whether a boundary name (or any of a list of them), as given when publishing, applies an ACL that lets guests find the object, so an object is put in the same search index on create (by its boundary name) as on an edit (by its ACLs, `object_guest_discoverable?/1`). Read from the presets' ACLs, the same map that publishing applies.

    iex> Bonfire.Boundaries.boundary_guest_discoverable?("public")
    true
    iex> Bonfire.Boundaries.boundary_guest_discoverable?("public_remote")
    true
    iex> Bonfire.Boundaries.boundary_guest_discoverable?("public:preview")
    true
    iex> Bonfire.Boundaries.boundary_guest_discoverable?("nonfederated")
    true
    iex> Bonfire.Boundaries.boundary_guest_discoverable?(["mentions", "nonfederated:preview"])
    true
    iex> Bonfire.Boundaries.boundary_guest_discoverable?("local:preview")
    false
    iex> Bonfire.Boundaries.boundary_guest_discoverable?("mentions")
    false
    iex> Bonfire.Boundaries.boundary_guest_discoverable?(nil)
    false

# `boundary_on_object`

# `boundary_on_object`

As `boundaries_on_objects/3`, for one object.

# `can!`

# `can?`

Checks if a subject has permission to conduct the specified action(s)/verb(s) on an object.

A list means ALL of them: every verb, on every object. `{:any, list}` in place of the verbs or the objects means at least one. Several subjects in a plain list are pooled, as one person's grants and circles are; `{:any, subjects}` (each on their own) is not supported yet, and `permitted_users/3` answers which of several users may.

## Examples

    iex> Bonfire.Boundaries.can?(%User{id: 1}, [:see], %{id: 2})
    false

    iex> Bonfire.Boundaries.can?(moderator, {:any, [:grant, :mediate]}, post)
    true

# `can_interact?`

Like `can?/4`, but for an action that ALSO requires federation to reach the target (follow,
reply, like, boost, DM, mention). The subject must have the boundary permission AND — when the
target is remote — federation must be possible given the current mode (open / allowlist-only /
manual / disabled). The federation subject is `opts[:target_user]` if given, else `object` or its creator (a
post boundary often can't carry the author, so callers pass `target_user:` for those). Degrades to plain `can?`
when the federate extension is disabled.

# `can_interact_or_unloaded?`

Optimistic (template) variant of `can_interact?/4`, mirroring `can_or_unloaded?/3`.

# `can_or_unloaded?`

Optimistic permission check for use in feed action button templates that may
render before `object_boundary` has been preloaded by `update_many` as
`%{object_id: ..., verbs: ...}` (`boundaries_on_objects/3`).

Returns `true` (so the button stays enabled) when:
  * `object_boundary` is `nil` or `:skip_boundary_preload` — defer to server-side
    validation when the action is performed
  * there is no current user — guest users see enabled buttons that prompt login
    on click (consistent with the existing boost/like/reply UX)

Otherwise delegates to `can?/3` against the preloaded boundary, which runs
in-memory (no DB query) when the viewer's verbs are loaded.

Use this instead of `can?/3` in any per-activity template to avoid n+1
permission queries when the surrounding preload chain didn't finish.

# `combine_users_grants_on`

Combines several `users_grants_on/2` entries for ONE object into the permissions the subject actually holds.

That function groups by `{subject, object, value}`, so one user's permissions on one object arrive as several entries: their own grants plus each locality circle they belong to, with positives and negatives split apart. Negatives win, matching `boundarise/3`'s `bool_and` in SQL rather than inventing a second rule.

Callers that took `List.first/1`, keyed a map by `object_id`, or matched a one-element list were correct only while the query matched the user's own id alone and could return no more than one entry per object.

# `do_set_boundaries`

# `filter_circles_who_can`

# `find_caretaker_stereotype`

Finds a caretaker stereotype based on the specified caretaker and stereotype IDs.

# `find_caretaker_stereotypes`

Finds caretaker stereotypes based on the specified caretaker and stereotype IDs.

## Examples

    iex> Bonfire.Boundaries.find_caretaker_stereotypes(%User{id: 1}, [%{id: 2}])
    [%Needle.Pointer{id: 1}]

# `interaction_refusal`

Why `can_interact_or_unloaded?/4` refuses, so a disabled button can say: `nil` when it doesn't, `:boundary` when the object's boundary does, `:federation` when the target is remote and federation can't reach it from here (off, paused, or not allowlisted).

# `list_grants_on`

Lists the grants on a set of objects, by any subject, one entry per `{subject, object, value}` with the verbs it covers.

For inspecting grants, as `Bonfire.Boundaries.Debug` does, NOT for deciding what someone may do: an entry with `value: false` is a denial, and a grant to a circle is listed under the circle rather than its members. Use `can?/4` for one subject, or `permitted_users/3` for several.

## Examples

    iex> Bonfire.Boundaries.list_grants_on([1, 2, 3])

# `list_grants_on`

As `list_grants_on/1`, narrowed to the entries covering every one of these verbs.

An entry covering `[:see, :read]` may be a denial of both (`value: false`), so this is not "who may see and read it" either: that is `permitted_users/3`.

## Examples

    iex> Bonfire.Boundaries.list_grants_on([1, 2, 3], [:see, :read])

# `list_object_acls`

Lists ACLs for a given object.

## Examples

    iex> Bonfire.Boundaries.list_object_acls(%{id: 1})
    [%Bonfire.Data.AccessControl.Acl{id: 42}]

# `list_object_boundaries`

Lists boundaries (ACLs and grants) for a given object 

    iex> Bonfire.Boundaries.list_object_boundaries(%{id: 1})
    [%Bonfire.Data.AccessControl.Acl{id: 42, grants: [...]}]

# `list_user_circles_who_can`

Returns a list of built-in and stereotyped circle structs for the subject that have permission for the given verb(s) on the object.

## Options

  * `:include_circles` - restrict which built-in circles to check (list of atoms, defaults to all)
  * `:return` - set to `:names` to return a list of circle slugs/atoms (e.g. `:followers`, `:public`), or `:structs` to return Circle structs, or `:ids` to just return circles IDs (default)

## Examples

    iex> list_user_circles_who_can(subject, [:read], object)
    [%Circle{id: ...}, ...]

    iex> list_user_circles_who_can(subject, [:read], object, include_circles: [:followers, :public], return: :names)
    [:followers]

# `load_pointer`

Loads a pointer based on the permissions which are checked based on provided options.

## Examples

    iex> Bonfire.Boundaries.load_pointer(%{id: 1}, verbs: [:read], current_user: %{id: 2})
    %Needle.Pointer{id: 1}

# `load_pointers`

Loads pointers based on boundaries (which are checked based on provided options) and returns a list of permitted pointers.

## Examples

    iex> Bonfire.Boundaries.load_pointers([%{id: 1}], verbs: [:read], current_user: %{id: 2})
    [%Needle.Pointer{id: 1}]

# `load_pointers!`

Loads pointers based on boundaries (which are checked based on provided options) and raises an error if not all pointers are permitted.

# `object_acls_public?`

# `object_guest_discoverable?`

Whether a guest may find (`:see`) this object, used to choose its search index. `:see` is discoverability: an object a guest may see but not read (`preview`) goes in the public index too, and is shown there without its content, as feeds show it.

Unlike `object_public?/1`, this does not decide federation: a post that guests may see but not read must not be addressed to everyone.

# `object_public?`

# `permitted_users`

Which of these users may do every one of these verbs on the object, each as `can?/3` would answer for them alone, in one query whatever their number. Returns those of the given users who may, as given.

## Examples

    iex> Bonfire.Boundaries.permitted_users([bob, carol], [:see, :read], post)
    [bob]

# `pointer_permitted?`

Checks if a pointer has permission based on the specified options.

## Examples

    iex> Bonfire.Boundaries.pointer_permitted?(%{id: 1}, verbs: [:edit], current_user: %{id: 2})
    true

# `set_boundaries`

Sets or replace boundaries for a given object.

## Set boundaries on a black object

    iex> Bonfire.Boundaries.set_boundaries(%User{id: 1}, %{id: 2}, [boundary: "public"])
    {:ok, :granted}
    
## Replace boundaries on an existing object that previously had a preset applied

    iex> Bonfire.Boundaries.set_boundaries(%User{id: 1}, %{id: 2}, [boundary: "local", remove_previous_preset: "public"])
    {:ok, :granted}

# `take_care_of!`

Assigns the user as the caretaker of the given object or objects, replacing the existing caretaker, if any.

## Examples

    iex> Bonfire.Boundaries.take_care_of!([%{id: 1}], %{id: 2})
    [%{id: 1, caretaker: %{id: 1, caretaker_id: 2, caretaker: %{id: 2}}}]

# `user_default_boundaries`

Returns the default boundaries to be set for new users from config.

# `users_grants_on`

Lists the grants that count for these users on a set of objects: their own, and their locality circle's, one entry per `{subject, object, value}`.

The raw material of a user's permissions rather than the answer: `combine_users_grants_on/1` combines one user's entries into what they hold (as the loaded boundaries `can?/4` reads do), an entry with `value: false` is a denial, and a locality circle's grants are listed under the circle. To decide what someone may do, use `can?/4`, or `permitted_users/3` for several.

## Examples

    iex> Bonfire.Boundaries.users_grants_on([%{id: 1}], [%{id: 2}])

---

*Consult [api-reference.md](api-reference.md) for complete listing*
