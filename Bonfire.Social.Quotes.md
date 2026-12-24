# `Bonfire.Social.Quotes`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/quotes.ex#L1)

Handles quote post requests and approvals following FEP-044f.

Provides functionality for requesting permission to quote posts,
accepting/rejecting requests, and verifying quote authorizations.

# `accept`

# `accept_quote`

# `accept_quote_request`

# `ap_extract_quote_tags`

Separates the quotes declared in an incoming post's AP `tags` from its regular links, fetching each quoted object.

Returns `{quotes, refused_urls, links}`:
- `quotes`: the quoted objects to embed now: the `quoter`'s own, and those whose policy lets them quote or that have no quote policy (see `quotable_by/2`), whichever field or tag the quote came in. In a post that declares no quote, a tag linking to an AP object (FEP-e232, with no quote `rel`) counts as one
- `refused_urls`: the URLs of the other quotes, to show as links. The ones with an authorization become quotes once that was checked, see `queue_authorization_check/2`
- `links`: the tags that are regular links

Options:
- `quote_post_id:` the post, when this is an edit of it. An edit only keeps quotes the post still has, so that it can't bring back one that was rejected or revoked: only a valid authorization adds a quote
- `authorized?:` whether the post says it has an authorization, so an edit keeps its quote while that is checked again
- the others go to the fetch of each quoted object: `addressed_to:` (the local actors the quoting post is addressed to) has it signed as one of them, so its origin serves what it shows that actor

Limitations: FEP-044f wants an authorization for every quote but one's own, so going by the policy, or by there being none, is more lenient than it allows. A server that doesn't know about authorizations can't ask for one, so its quotes of posts that need approval are only links, and its edits can't add a quote.

# `ap_publish_activity`

# `ap_put_pending_quote`

Adds `quote` to an outgoing AP `object` that is published with `pending_quotes` (objects that still need their author's approval), unless it has an approved one. Their server needs it to approve the quote: Mastodon can't when it already received the post without it (eg. for a follower).

Only that field, with no `quoteAuthorization` nor Link tag: servers that check approvals show the quote as pending, and others don't show it. Limitation: `quote` holds one object, so only the first pending quote is named.

# `ap_quote_fields`

Returns quote-related AP fields (`quote`, `quoteAuthorization`, and Link tags) for an outgoing Note.
Per FEP-044f, only the quoted author's server creates the QuoteAuthorization;
the quote author's server uses the URL received from the Accept's `result`.

# `ap_receive_activity`

# `ap_receive_quotes`

Does the same for a post that `quoter` made on another instance, for those of the quotes it was received with that are of posts by people here. A server that doesn't know about approvals never sends a `QuoteRequest`, so without this the quoted author would not be told. When one does come, it finds this request.

Costs reading the received object's tags, and for one with tags, who made them.

# `apply_authorization_check`

Checks the authorization of an incoming post's quote, then embeds the quote if it is valid, or removes it if it isn't (eg. it was revoked before an edit).

An authorization that isn't valid wins over a policy that allows the quote, as that is how a revoked one shows.

Sends nothing and leaves any request to quote as it is, since a failed check of what someone else sent is not the quoted author's answer. Returns `{:error, reason}` when it couldn't be checked, so it can be tried again.

# `check_quote_permission`

# `count`

Counts visible quote posts linking to a thread, excluding pending requests.

# `create_accepted_quote_requests`

Creates requests that are accepted already, for the `approved_quotes` that `quote_post` was published with, because the `user` may quote those posts without asking. They tell each quoted author of the quote, and are what `reject_quote/3` looks up to take it back.

None is made for one's own posts, nor for what the instance's service actor made, which has nobody to tell. They aren't federated, as nobody has to be asked.

# `create_quote_requests`

Creates quote requests for pending quotes after the post has been created.

# `federation_module`

# `fetch_fresh_quote_authorization`

Fetches the QuoteAuthorization for a quote post using fresh data.

## Parameters

- `quote_post`: The quote post to get authorization for
- `quoted_object`: The quoted object (optional - if not provided, gets first quoted object)

## Returns

`{:ok, authorization}` if found, `{:error, :not_found}` otherwise.

## Examples

    iex> fetch_fresh_quote_authorization(quote_post)
    {:ok, %ActivityPub.Object{}}

    iex> fetch_fresh_quote_authorization(quote_post, quoted_object)
    {:ok, %ActivityPub.Object{}}

# `link_refused_quotes`

Adds a link to each quoted URL that isn't embedded to the `html` of an incoming post, unless the text already links to it (by its AP id, or its web page as Mastodon does) or has a fallback link of its own (`quote-inline`).

# `list_paginated`

Lists visible quote posts in pages, with their authors preloaded.

# `made_by_service_actor?`

Whether the (loaded) `quoted_object` was created by the instance's service actor, which approves every quote request to what it made (eg. an event made from a link to a web page, which has no person to ask).

Limitation: reads `created` as loaded (`check_quote_permission/3` loads it), and is false when the service actor module isn't there.

# `process_quote`

# `process_quotes`

Requests permission to quote a post, checking boundaries and creating requests as needed.

Takes loaded objects or their ids. An id costs a query to load it, as the author has to be known to ask and notify them.

Returns a tuple with {approved_quotes, pending_quotes} where:
- approved_quotes can be tagged immediately
- pending_quotes need quote requests after post creation

# `query_quoter_ids`

A query of the ids of who quoted `quoted`: the creators of the posts `Tagged` with it, which is how a quote links to the post it quotes. Not boundarised: for a caller that composes it (eg. to keep the local ones).

# `queue_authorization_check`

Queues a check of the quote authorization that an incoming post (`post_data`, its AP JSON) says it has, for each quote it declares. The post was made as `quote_post_id`. Does nothing when there is no authorization.

# `quotable_by`

Of the objects a remote post by `quoter` links to in its text, those to embed as quotes: their own, those whose policy lets them quote, and remote ones with no quote policy (eg. from PeerTube), whose software gave the author no way to say. Unlike `check_quote_permission/3`, it doesn't say that the author's server must still be asked, as that is up to the quoter's server.

# `quote_participants_ap_ids`

The AP ids of the people on other instances that `post` is tied to by a quote, whatever was answered to the request: the authors it asked to quote, and those who asked to quote it. Their server has the post, from our `QuoteRequest` or because it fetched it to quote it, so it needs its edits and deletion too, even when nobody there follows the post's author.

Costs two queries on every edit and deletion of a post, plus who made the other posts when there are any. Limitation: finds nobody for the other post once that was deleted here.

# `quote_verb`

# `quote_verb_id`

# `quoted_object_by_ap_id`

The Bonfire object (with `peered` loaded) that the AP id of a quoted object stands for, found from its AP row or, once `ActivityPub.Pruner` deleted that, from its `Peered` canonical URI. Returns `{:ok, object}` or `{:error, :not_found}`.

Limitations: only finds objects Bonfire holds (a remote one it never ingested is not fetched), and loads without a boundary check, so it is for activities already addressed to us.

# `reject`

Rejects a quote request.

## Parameters

- `request`: The request to ignore
- `opts`: Additional options

## Returns

Result of the ignore operation.

## Examples

    iex> reject(request, current_user: user)
    {:ok, ignored_request}

# `reject`

# `reject_quote`

# `requested`

# `requested?`

Checks if a quote request has been made.

## Parameters

- `subject`: The subject (requester)
- `quote_post`: The quote post (instrument)
- `quoted_object`: The quoted object

## Returns

Boolean indicating if a quote request exists.

## Examples

    iex> Bonfire.Social.Quotes.requested?(quote_post, quoted_object)
    true

# `update_quote_add`

# `update_quote_remove`

# `verify_quote_authorization`

Verifies that a quote authorization is valid.

## Parameters

- `quote_post`: The quote post to verify authorization for
- `quoted_object`: The quoted object (optional - will call get_quote_authorization to get it)

## Returns

- `{:ok, :valid}` if authorization exists and is valid
- `{:error, :invalid}` if authorization exists but is invalid (wrong signatures, etc)
- `{:error, :revoked}` if authorization was deleted/revoked or network errors

## Examples

    iex> Bonfire.Social.Quotes.verify_quote_authorization(quote_post)
    {:ok, :valid}

    iex> Bonfire.Social.Quotes.verify_quote_authorization(quote_post, quoted_object)
    {:error, :invalid}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
