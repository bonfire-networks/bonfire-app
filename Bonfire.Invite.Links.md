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

# `allows_signup?`

Whether someone can sign up to an invite-only instance with this link (or its id): it still works, and either it is an invite to the instance, or it also invites to the instance (`with_signup`) and whoever made it may still invite to both.

# `create`

Creates an invite link: to the instance, or to the group or event given as `object:`.

Only a user with the `:invite` verb on what it is for can, whatever the signup mode, unless `skip_boundary_check: true`. A group's or event's link that also invites people to the instance (`with_signup`) needs the verb on both.

Whoever has a link to an object can read it on its own page, without being given any permission (`reading/3`). With `read: true` the link is only for that, as for a post, which nobody is invited into.

# `date_expires`

# `default_max_days_valid`

How many days the form for a link to a group or event starts on.

# `default_max_uses`

How many uses the form for a link to a group or event starts on. Nil is no limit.

# `delete`

Deletes an invite link, so that it stops working. Whoever it let in stays in. A link to a group or event can be deleted by whoever made it and anyone who moderates the group or event, an invite to the instance only by an instance admin. `skip_boundary_check: true` skips this.

# `expired?`

# `get`

# `go_after_signup`

Where to go once someone has signed up with a link (or its id) and has a profile: for a working link to a group or event, the address that lets them in, with a signed token that says which email address signed up with it. For any other link, `go` as given.

Call it before signing up, as signing up may take the link's last use, and give out the result only if that succeeds. The token does nothing in the address itself: once they have confirmed their email, `take_signup_token/1` moves it to their session.

# `invitation`

What the box at the top of a group's or event's page shows to whoever opened it with a link, from the object's context module (`invite_link_preview(object, person)`): its `type`, `object` and `name`, whether the person is `already` in, and whether people on other instances (`remote`) can be let in. Adds the `link` and the `inviter`. Changes nothing, and `person` is nil for a visitor.

Returns `{:error, :invite_not_valid}` as `use_link/2` does, except that someone who is already in gets the page even when the link no longer works.

# `invites_into?`

Whether the object is something people are invited into, as a group or event is, rather than something to read, as a post is.

# `let_in_after_signup`

Lets in someone who signed up with the link whose id this is, going by the signed token from `go_after_signup/3`. Signing up took a use, so this takes none, and works even if the link has expired or run out since.

The token can be used any number of times until it expires, so the caller must see to it that it is used once (`Bonfire.Invite.Links.Web.SignedUpController`).

Returns `{:ok, object}`, or `{:error, :invite_not_valid}` if the token isn't for this link and the person's email address, or what `use_link/2` returns.

# `link_url`

The address to share: the signup page for an invite to the instance, or for any other link one that leads to the page of what it is for (`Bonfire.Invite.Links.Web.InvitationController`).

# `list_paginated`

Lists a page of invite links to the instance, or to the group or event given as `object:`, for a user who may invite to it (or with `skip_boundary_check: true`).

# `maker_of_working`

Who made a link (or its id), and the id of what it is for: `{:ok, maker, object_id}`. Whoever holds the link may read that object, so its page is loaded as the maker would see it.

A link to read something that has a limit on uses takes one before showing it. So it returns `{:error, :needs_use}` while there are uses left, except in a browser that took one (`Bonfire.Invite.Links.Web.InvitationController`), whose links are given as `opened:` in `opts`. There it works until it is deleted or expires, even with no uses left.

Returns `{:error, :invite_not_valid}` for a link that was deleted, has expired or run out, whose maker may not invite to the object any more, or that is an invite to the instance.

# `may_offer_signup?`

The same for an event that is still being written, which its creator may invite to: signing up needs an invite, and the user may invite to the instance.

# `may_offer_signup?`

Whether the user may make a link to the group or event that also invites to the instance: signing up needs an invite, and they may invite to both.

# `offer_read_link?`

Whether links to read the object are worth offering to someone who may make them: visitors can't read it at its own address, and it isn't something people are invited into, as a group or event is.

# `one`

# `opens`

What a link (or its id) opens for someone (nil for a visitor): `{:ok, object}`, or `{:error, :invite_not_valid}` when it doesn't work any more, except for someone it let in already. Returns `{:error, :needs_use}` where `maker_of_working/2` does, except for someone who may read the object anyway.

# `public?`

Whether anyone can read the object at its own address, visitors included. Given the boundary the page loaded (`Bonfire.Boundaries.boundaries_on_objects/3`), it goes by the preset that names it, with no query.

# `query`

# `readable_boundary`

What the user (nil for a visitor) may do with the object, plus reading it, which a working link lets them. Only for showing the page: nothing is granted.

# `reading`

The object with this id and its activity, for whoever holds a working link (or its id) to it: `{:ok, object}`. It is loaded as whoever made the link. A post it quotes is included only if whoever is looking (`current_user:` in `opts`) may read that one. Changes nothing, gives nobody permission, and takes no use.

Returns `{:error, :invite_not_valid}` for a link to anything else, and for one that doesn't work any more, or `{:error, :needs_use}` (`maker_of_working/2`, which also says what `opened:` is).

# `redeem`

# `redeemable?`

Whether an invite (or its id) can still be used: always true or false, since callers let people in on it. False for an id that doesn't exist.

# `take_signup_token`

Splits an address from `go_after_signup/3` into the address without its token, and the token: `{go, token}`. The token is nil for any other address.

# `take_use`

Takes one of the uses of a link (or its id): `{:ok, _}`, or `{:error, :invite_not_valid}` if it doesn't work (any more).

# `use_link`

Lets the person into the group or event the link (or its id) is for, and takes one of its uses.

What letting in means is up to the object's context module, through `accept_invite_link(person, object, inviter, opts)`, with whoever made the link as the inviter. It checks that they may still invite, and returns `{:ok, result}` or an error. No use is taken when it refuses, nor when the result has `already: true`, as for someone who is a member.

Returns `{:error, :invite_not_valid}` for a link that has expired, run out, or is not for a group or event (an instance invite is used by signing up).

# `use_link_from_elsewhere`

Lets someone with an account on another instance use the link (or its id), by the address they give (`@alice@example.social`): that person alone is allowed in, and joins or answers from their own account. So giving someone else's address gives the giver nothing. Takes a use, unless that person was let in before.

Returns `{:ok, person}`, or an error: `:invalid_address`, `:sign_in` for an address on this instance, `:not_federated` if the group or event can't be reached from other instances, `:cannot_answer` for an event if their software takes no invitations to one, `:not_found`, or what `use_link/2` returns.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
