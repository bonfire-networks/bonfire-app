# `Bonfire.Boundaries.Roles`
[🔗](https://github.com/bonfire-networks/bonfire_boundaries/blob/main/lib/roles.ex#L1)

 Roles are groups of verbs associated with permissions. While not stored in the database, they are defined at the configuration level to enhance readability and user experience.

Here are some preset roles and their associated actions:

- **Read**: can discover the content in lists (like feeds) and read it; request permission for another verb (e.g., request to follow).
- **Interact**: can read, plus like an object (and notify the author); follow a user or thread; boost an object (and notify the author); pin something to highlight it.
- **Participate**: can interact, plus reply to an activity or post; mention a user or object (and notify them); send a message.
- **Contribute**: can participate, plus create a post or other object; tag a user or object or publish in a topic.
- **Caretaker**: can perform all of the above actions and more, including actions like deletion.

There are also negative roles, indicating actions which you specifically do not want to allow a particular circle or user to do, such as:

- **Cannot Read**: not discoverable in lists or readable, and also can't interact or participate.
- **Cannot Interact**: cannot perform any actions related to interaction, including liking, following, boosting, and pinning, and also can't participate.
- **Cannot Participate**: cannot perform any actions related to participation, including replying, mentioning, and sending messages.

Negative permissions always take precedence over positive or undefined permissions. For example, if you share something giving permission to anyone to read and reply to it, and you assign the *Cannot Participate* role to your *Likely to troll* circle, the people in that circle will be able to read the content but will not be able to reply to it.

> Note that these negative roles do not grant any additional permissions. Assigning the Cannot Participate role to someone who wouldn't otherwise be able to read the content does not mean they will now have the ability to do so. Negative roles simply limit or override any permissions defined elsewhere, ensuring that the specified actions are explicitly restricted.

# `cannot_role_from_verbs`

Determines a matching negative role (if any) from a list of verbs.

## Examples

    iex> cannot_role_from_verbs(verbs)

# `create`

Creates a role with given attributes and options.

# `create`

Creates a role with a given name, usage, and options.

    iex> create("Mod", :ops, scope: :instance)
    # creates a Mod role for the instance, that will not be shown in the dropdown when creating content

    iex> create("Contributor", nil, current_user: current_user)
    # creates a Contributor role for the user

# `delete`

# `edit_details`

Edit a role with a given name and usage

    iex> edit_details("Mod", "Moderator", :ops, scope: :instance)
    # renames the moderator role for the instance, and ensure it will not be shown in the dropdown when creating content

    iex> edit_details("Contributor", "Editor", nil, current_user: current_user)
    # renames the contributor role for the user

# `edit_verb_permission`

Edits a verb permission for a role

## Examples

    iex> edit_verb_permission(:admin, :read, true, opts)
    # updates the read permission for the admin role to true

    iex> edit_verb_permission(:admin, :read, false, opts)
    # updates the read permission for the admin role to false

    iex> edit_verb_permission(:admin, :read, nil, opts)
    # resets the read permission for the admin role to default

# `get`

Retrieves the details of a role by `role_name`.

## Examples

    iex> get(:admin)
    # returns admin role details

# `preset_boundary_role_from_acl`

Determines the preset boundary role from an ACL summary or list of verbs.

Returns a 3-tuple `{role_atom, localized_role_name, verbs}` so callers can
branch on the locale-stable atom without depending on the translated name or
on whether a particular verb name is present in the verbs list.

## Examples

    iex> preset_boundary_role_from_acl(%{verbs: verbs})

    iex> preset_boundary_role_from_acl(verbs)

# `reset_instance_roles`

Clears instance-wide roles from config.

# `role_from_grants`

Determines the matching role (if any) from a list of verbs.

## Examples

    iex> role_from_grants(grants)

# `role_from_verb_names`

# `role_from_verbs`

Determines a matching positive role (if any) from a list of verbs.

## Examples

    iex> role_from_verbs(verbs)

# `role_name`

Returns the localised display name of a role, from the `label` declared alongside it in the `:role_verbs` config.

Use this rather than title-casing the role key at the call site: `Recase.to_title(to_string(role))` produces English that never reaches gettext, so every role except `:administer` rendered untranslated in every locale.

The label is re-localised here rather than trusted as-is, because config is evaluated once at boot: the `l/4` call in `RuntimeConfig` fixes the string under whichever locale was active then, so it has to go back through gettext per request. Same reason `localise_tree/4` exists for the preset metadata.

Roles with no configured label — including any an instance defines itself — fall back to the title-cased key. That is correct for instance-defined roles, whose names are the instance's own text rather than anything we ship.

# `role_verbs`

Retrieves role verbs based on the given `usage`.

## Examples

    iex> role_verbs(:all, scope: :instance)
    # returns all instance-level role verbs

    iex> role_verbs(nil, current_user: me)
    # returns my role verbs

# `roles_for_dropdown`

Returns a list of roles to be used in a user's a dropdown menu.

## Examples

    iex> roles_for_dropdown(:ops, current_user: me)

# `split_tuples_can_cannot`

Splits a list of tuples into can and cannot categories.

## Examples

    iex> split_tuples_can_cannot(tuples)
    # splits tuples into can and cannot categories

# `verbs_for_role`

Returns a list of positive and negative verbs for the given role.

## Examples

    iex> verbs_for_role(:admin)
    {:ok, positive_verbs, negative_verbs}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
