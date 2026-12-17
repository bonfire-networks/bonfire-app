# `Bonfire.Me.SensitiveActions.DeleteData`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/sensitive_actions/delete_data.ex#L1)

Deleting a selection of one's own data (eg. all events, or everything older than a year) after sudo verification, while keeping the profile, its followers and its settings.

The sudo pages carry one string, the `target`, so what to delete travels in it: `target/3` builds it from a profile, the filters that select the data and whether to tell other servers, and signs it, and `execute/1` reads it back. The target is `"<payload>~<token>"`: the payload holds the profile, filters and federate choice, and the token is a `Bonfire.Me.Auth.URIAuthToken` for that profile, named `"delete_data"` and scoped to the exact payload string, so a link whose filters were edited, or that was made for another profile, is refused. The token is valid for one hour by default (config `max_age` of this module, in milliseconds), and not after `Bonfire.Me.Auth.URIAuthToken.rotate/2` or `rotate_all/1`. The profile must also be owned by the account that is signed in, and the filters are checked again by `Bonfire.Social.BulkDelete.enqueue/4` (which also forces the subject to that profile), so a hand-made target can at most delete the account's own data.

The payload also holds the scope, `"own"` (the default, and what a target made before there was a scope is) or `"remote"` (an instance admin pruning old remote posts); any other value is refused, and the permission to prune is checked by `Bonfire.Social.BulkDelete.enqueue/4`.

Limitations: only a person's own profile and the `:own` and `:remote` scopes are supported; the account of a caretaker or an admin cannot delete another profile's data this way. The target holds the filters in the address of the confirm page, so very large selections are not suited to it. A signed link is a bearer credential for its hour: anyone who holds it and is signed in as that account (and passes the sudo check) can confirm it. To delete a whole profile, use `Bonfire.Me.SensitiveActions.DeleteUser`.

# `target`

The signed `target` of the confirm page for deleting what `filters` select of `user`'s own data. With `federate: false` the deletions are not sent to other servers (default: they are). With `scope: :remote` it is an instance admin's prune of old remote posts (see `Bonfire.Social.BulkDelete`), which the confirm refuses to queue for anyone who may not do that; the default is `:own`. The scope is signed with the rest, so it cannot be changed in a link. Any other scope raises `ArgumentError`.

Limitations: `filters` must be encodable as JSON (as the filters of the filters editor are). The target can only be used for the `max_age` of this module (see the moduledoc), so build it when the confirm link is shown, not earlier. An alternative that is not signed does not exist: the sudo pages only carry the `target`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
