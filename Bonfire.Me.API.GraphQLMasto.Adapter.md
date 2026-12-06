# `Bonfire.Me.API.GraphQLMasto.Adapter`
[🔗](https://github.com/bonfire-networks/bonfire_me/blob/main/lib/api/graphql_masto_adapter.ex#L2)

Account/User related API endpoints for Mastodon-compatible client apps.

This adapter handles:
- User profile queries (GET /api/v1/accounts/:id, /api/v1/accounts/verify_credentials)
- Follow/unfollow actions
- Followers/following lists with batch-loaded stats
- Account relationships

User → Mastodon Account transformation is delegated to `Mappers.Account`.

# `accounts`

Get several accounts by id, in the order asked; ids that do not exist or that the reader may not see are left out.
Mastodon API: GET /api/v1/accounts?id[]=1&id[]=2

# `alias_account`

Set up an account alias for migration.
Mastodon API: POST /api/v1/accounts/alias

Adds the specified account(s) to the alsoKnownAs field of the current user's
ActivityPub actor. This is required before the target account can perform
a Move activity.

Params:
- `also_known_as_uris`: Array of ActivityPub actor URIs

# `authorize_follow_request`

Accept/authorize a follow request (POST /api/v1/follow_requests/:account_id/authorize)

# `default_visibility`

# `delete_account`

Delete the authenticated user's account.
Mastodon API: POST /api/v1/accounts/delete

Requires password confirmation. Queues the account for async deletion.

# `delete_avatar`

Delete the authenticated user's avatar. Mastodon API: DELETE /api/v1/profile/avatar

# `delete_header`

Delete the authenticated user's header/banner. Mastodon API: DELETE /api/v1/profile/header

# `familiar_followers`

# `familiar_followers_gql`

Get familiar followers for given account IDs.
Returns accounts that the current user follows AND who also follow each target.
Mastodon API: GET /api/v1/accounts/familiar_followers?id[]=1&id[]=2

# `follow_account`

Follow an account through GraphQL. `notify` turns notifications of their posts on or off (`Bonfire.Notify.Bells`), and leaving it out leaves them as they were, as Mastodon does for an existing follow.

# `follow_requests`

List incoming follow requests (GET /api/v1/follow_requests)

# `follow_requests_gql`

# `follow_requests_outgoing`

List outgoing follow requests (GET /api/v1/follow_requests/outgoing)

# `follow_requests_outgoing_gql`

# `followers`

List followers of an account

# `followers_gql`

# `following`

List accounts that an account is following

# `following_gql`

# `get_preferences`

Get user preferences

# `graphql`

# `liveql`

# `lookup_account`

Lookup an account by webfinger address.
Mastodon API: GET /api/v1/accounts/lookup?acct=username or acct=username@domain

# `me`

Get the current user's profile (verify_credentials)

# `move_account`

Move the account to another account on a different instance.
Mastodon API: POST /api/v1/accounts/move

Params:
- `moved_to_account`: The ActivityPub URI of the target account
- `password`: Current password for verification

Preconditions:
- Target account must have this account in its alsoKnownAs field
- Password verification required

# `own_account_gql`

# `reject_follow_request`

Reject a follow request (POST /api/v1/follow_requests/:account_id/reject)

# `relationships`

Get relationships between the current user and given accounts.
Mastodon API: GET /api/v1/accounts/relationships?id[]=1&id[]=2

# `resend_confirmation`

Resend confirmation email.

Mastodon API: POST /api/v1/emails/confirmations

Only works for the app that created the account (verified by token).
Returns empty response on success.

# `search_accounts`

# `search_accounts_gql`

Search for accounts by username or display name.
Mastodon API: GET /api/v1/accounts/search?q=query

# `signup`

Create a new account via Mastodon API signup.

Requires an app token (client credentials) in the Authorization header.
Returns a user access token on success.

# `suggestions`

# `suggestions_gql`

Get suggested accounts to follow.

Mastodon API v2: GET /api/v2/suggestions

Returns accounts from the curated "Suggested Profiles" circle maintained by admins/mods.
Falls back to discoverable users from the local instance if the circle is empty.

## Parameters

- `limit` - Maximum number of suggestions to return (default: 40, max: 80)

See: https://docs.joinmastodon.org/methods/suggestions/#v2

# `suggestions_v1`

GET /api/v1/suggestions: the same query as v2, as plain accounts (Mastodon's v1 shape, masto-live-fixes step 3).

# `unfollow_account`

Unfollow an account through GraphQL.

# `update_credentials`

Update the authenticated user's profile.
Mastodon API: PATCH /api/v1/accounts/update_credentials

# `user`

Get a user profile by id or username (`GET /api/v1/accounts/:id`)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
