# `Bonfire.Messages`
[🔗](https://github.com/bonfire-networks/bonfire_messages/blob/main/lib/messages.ex#L1)

An extension for [Bonfire](https://bonfire.cafe/) that handles:

- DM
- Group messaging

## Handy commands

## Copyright and License

Copyright (c) 2023 Bonfire Contributors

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

# `ap_publish_activity`

Publishes an activity to the ActivityPub.

## Examples

    iex> Bonfire.Messages.ap_publish_activity(subject, verb, message)

# `ap_publish_prepare_metadata`

# `changeset`

# `draft`

Save a new message as a draft (without sending it).

## Examples

    iex> Bonfire.Messages.draft(creator, attrs)
    {:ok, %Message{}}

# `filter`

# `list`

Lists messages sent by the user or sent to them, excluding replies.

## Options
- `latest_in_threads` (boolean): return only the last reply in each thread (or the first message if the thread only has one)

## Examples

    iex> Bonfire.Messages.list(current_user)
    [%Message{}]

# `list`

# `mark_thread_seen`

Marks the messages of a conversation in the current user's inbox as read, and tells their open pages how many unread messages are left.

## Examples

    > Bonfire.Messages.mark_thread_seen(thread_id, current_user: me)
    2

# `maybe_index_message`

# `maybe_spam_check`

# `read`

Attempt to read a message by its ID.

## Examples

    iex> Bonfire.Messages.read(message_id, current_user: me)
    %Message{}

# `schema_module`

# `send`

Sends a message to the specified recipients.

## Examples

    iex> Bonfire.Messages.send(me, %{post_content: %{html_body: "test message"}}, to_user_id)

---

*Consult [api-reference.md](api-reference.md) for complete listing*
