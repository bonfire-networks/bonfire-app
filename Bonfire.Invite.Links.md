# `Bonfire.Invite.Links`
[🔗](https://github.com/bonfire-networks/bonfire_invite_links/blob/main/lib/invite_links.ex#L1)

An extension for [Bonfire](https://bonfire.cafe/) to generate invite links

## Handy commands

## Copyright and License

Copyright (c) 2020 Bonfire, VoxPublica, and CommonsPub Contributors

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU Affero General Public License as
published by the Free Software Foundation, either version 3 of the
License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public
License along with this program.  If not, see <https://www.gnu.org/licenses/>.

# `create`

Creates an invite link. Only a user with the `:invite` verb on the instance can, whatever the signup mode, unless `skip_boundary_check: true`.

# `date_expires`

# `delete`

Deletes an invite link. Only an instance admin can (invites have no owner), unless `skip_boundary_check: true`.

# `expired?`

# `get`

# `list_paginated`

Lists a page of invite links, for a user who may invite (or with `skip_boundary_check: true`).

# `one`

# `query`

# `redeem`

# `redeemable?`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
