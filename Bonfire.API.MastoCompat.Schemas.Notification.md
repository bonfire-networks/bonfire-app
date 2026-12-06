# `Bonfire.API.MastoCompat.Schemas.Notification`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/mastodon_compat/schemas/notification.ex#L2)

Mastodon Notification entity schema definition.

Based on the Mastodon API OpenAPI spec (mastodon-openapi.yaml line 2778+).
This module provides a single source of truth for Notification field structure and defaults.

All fields match the current implementation in graphql_masto_adapter.ex

# `defaults`

Returns the default values for all Notification fields.

These defaults match the exact values currently used in prepare_notification/1.

## Required fields (per Mastodon OpenAPI spec):
- id: The notification ID
- type: Type of notification (follow, mention, reblog, favourite, etc.)
- created_at: Timestamp of the notification
- account: Account that caused the notification

## Optional fields:
- status: Associated status (for mention, reblog, favourite, poll, status types)

# `new`

Returns a new Notification map with default values.
Can optionally merge custom values via the overrides parameter.

## Examples

    iex> Notification.new(%{"id" => "123", "type" => "follow"})
    %{"id" => "123", "type" => "follow", "created_at" => nil, ...}

# `required_fields`

List of required fields per the Mastodon OpenAPI specification.

# `type_atom`

Our atom for a Mastodon notification type: its name with the admin types' `.` as `_` (`"admin.report"` is `:admin_report`). `nil` for a name that isn't one of `valid_types/0`, so a client's `types[]` can't make atoms of whatever it sends.

## Examples

    iex> type_atom("admin.report")
    :admin_report

    iex> type_atom("follow_request")
    :follow_request

    iex> type_atom("not_a_type")
    nil

# `type_name`

Mastodon's name for one of our notification type atoms, looked up in `valid_types/0` rather than rebuilt, since only the admin types use a `.` (`:follow_request` stays `"follow_request"`). `nil` for one Mastodon has no name for.

## Examples

    iex> type_name(:admin_report)
    "admin.report"

    iex> type_name(:follow_request)
    "follow_request"

# `valid_types`

Every notification type the Mastodon API documents, as it names them, declared in this extension's compile-time config (`config/bonfire_api_graphql.exs`). The one list of Mastodon's type names: `type_atom/1` and `type_name/1` translate through it.

# `validate`

Validates that all required fields are present and non-nil.
Returns {:ok, notification} or {:error, reason}.

# `with_status?`

Whether a notification of this Mastodon type carries the status it is about, per the Mastodon spec, as declared beside `valid_types/0`. Also which ones the user stream sends as an `update` event too.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
