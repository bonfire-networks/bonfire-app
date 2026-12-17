# `Bonfire.Social.Quotes`
[🔗](https://github.com/bonfire-networks/bonfire_social/blob/main/lib/quotes.ex#L1)

Handles quote post requests and approvals following FEP-044f.

Provides functionality for requesting permission to quote posts,
accepting/rejecting requests, and verifying quote authorizations.

# `accept`

# `accept_quote`

# `accept_quote_request`

# `ap_extract_quote_tags`

Separates quote Link tags from regular links in incoming AP tags.
Fetches the quoted objects and returns them alongside remaining non-quote links.

# `ap_publish_activity`

# `ap_quote_fields`

Returns quote-related AP fields (`quote`, `quoteAuthorization`, and Link tags) for an outgoing Note.
Per FEP-044f, only the quoted author's server creates the QuoteAuthorization;
the quote author's server uses the URL received from the Accept's `result`.

# `ap_receive_activity`

# `check_quote_permission`

# `count`

Counts visible quote posts linking to a thread, excluding pending requests.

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

# `list_paginated`

Lists visible quote posts in pages, with their authors preloaded.

# `made_by_service_actor?`

Whether the (loaded) `quoted_object` was created by the instance's service actor, which approves every quote request to what it made (eg. an event made from a link to a web page, which has no person to ask).

Limitation: reads `created` as loaded (`check_quote_permission/3` loads it), and is false when the service actor module isn't there.

# `process_quote`

# `process_quotes`

Requests permission to quote a post, checking boundaries and creating requests as needed.

Returns a tuple with {approved_quotes, pending_quotes} where:
- approved_quotes can be tagged immediately
- pending_quotes need quote requests after post creation

# `query_quoter_ids`

A query of the ids of who quoted `quoted`: the creators of the posts `Tagged` with it, which is how a quote links to the post it quotes. Not boundarised: for a caller that composes it (eg. to keep the local ones).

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
