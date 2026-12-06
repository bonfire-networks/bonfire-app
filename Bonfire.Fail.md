# `Bonfire.Fail`
[🔗](https://github.com/bonfire-networks/bonfire_fail/blob/main/lib/fail.ex#L1)

An library for [Bonfire](https://bonfire.cafe/) that contains:

- Handling, standardizing, and formatting errors and error messages
- Mapping of error atoms, exceptions, and Changesets to HTTP codes and friendly messages (see https://hexdocs.pm/plug/Plug.Conn.Status.html#code/1-known-status-codes and `Bonfire.Fail.RuntimeConfig` for built-in lists of errors, which you can extend)
- `Bonfire.Fail` error struct (e.g. `%Bonfire.Fail{code: :gateway_timeout, message: "Gateway Timeout", status: 504`)
- `Bonfire.Fail` and `Bonfire.Fail.Auth` exceptions (e.g. `raise Bonfire.Fail, :unauthorized` or `raise Bonfire.Fail.Auth, :needs_login`)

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

# `changeset_message`

# `fail`

Creates a Bonfire.Fail exception from the given reason and extra information.

## Parameters

  - reason: The error reason, which can be an atom, tuple, or other value.
  - extra: Additional information about the error (optional).
  - struct: The struct to use for the error (default: Bonfire.Fail).

## Examples

    iex> Bonfire.Fail.fail(:not_found)
    %Bonfire.Fail{code: :not_found, message: "Not Found", status: 404}

    iex> Bonfire.Fail.fail(:unauthorized, "Access denied")
    %Bonfire.Fail{code: :unauthorized, message: "Unauthorized: Access denied", status: 401}
    
    iex> Bonfire.Fail.fail({:error, :unauthorized}, "Access denied")
    %Bonfire.Fail{code: :unauthorized, message: "Unauthorized: Access denied", status: 401}

# `get_error`

Retrieves the error details for a given error term.

## Parameters

  - error_term: The error term to look up (atom, integer, or string).

## Examples

    iex> Bonfire.Fail.get_error(:not_found)
    {404, "%s Not Found."}

    iex> Bonfire.Fail.get_error(404)
    {:not_found, "%s Not Found."}
    
    iex> Bonfire.Fail.get_error("not_found")
    {404, "%s Not Found."}

# `get_error_msg`

Retrieves the error message for a given error term.

## Parameters

  - error_term: The error term to look up.
  - error_applies_to: Additional context for the error message (optional).

## Examples

    iex> Bonfire.Fail.get_error_msg(:not_found)
    "Not Found"

    iex> Bonfire.Fail.get_error_msg(:unauthorized, "User")
    "Unauthorized: User"

# `get_error_tuple`

Retrieves the error tuple (status and message) for a given error term.

## Parameters

  - error_term: The error term to look up.
  - error_applies_to: Additional context for the error message (optional).

## Examples

    iex> Bonfire.Fail.get_error_tuple(:not_found)
    {404, "Not Found"}

    iex> Bonfire.Fail.get_error_tuple(:unauthorized, "User")
    {401, "Unauthorized: User"}

# `list_errors`

Lists all defined common errors.

## Examples

    iex> Bonfire.Fail.list_errors()
    [not_found: {404, "Not Found"}, unauthorized: {401, "Unauthorized"}, ...]

# `list_http_errors`

Lists all defined HTTP errors.

## Examples

    iex> Bonfire.Fail.list_http_errors()
    [{404, {:not_found, "Not Found"}}, {401, {:unauthorized, "Unauthorized"}}, ...]

# `metadata`

Generates metadata (status code and message) for a given error term.

## Parameters

  - error_term: The error term to generate metadata for.
  - error_applies_to: Additional context for the error message (optional).

## Examples

    iex> Bonfire.Fail.metadata(:not_found)
    {404, "Not Found"}

    iex> Bonfire.Fail.metadata(:unauthorized, "User")
    {401, "Unauthorized: User"}

---

*Consult [api-reference.md](api-reference.md) for complete listing*
