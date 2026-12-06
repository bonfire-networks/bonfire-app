# `Bonfire.Social.Graph`
[🔗](https://github.com/bonfire-networks/bonfire_social_graph/blob/main/lib/graph.ex#L1)

An extension for [Bonfire](https://bonfire.cafe/) that handles:

- Following
- Follow Requests
- Social graph analysis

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

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `graph_add`

Adds a relationship to the graph.

## Examples

    iex> Bonfire.Social.Graph.graph_add("subject_id", "object_id", "type")
    :ok

# `graph_clear`

Clears the graph database by deleting all nodes and relationships. Use with care!

## Examples

    iex> Bonfire.Social.Graph.graph_clear()
    :ok

# `graph_conn`

Retrieves the graph DB connection: the name the Boltx pool is registered under, which `Boltx.query/2` accepts as a connection.

# `graph_distance`

Calculates the distance between two nodes in the graph.

## Examples

    iex> Bonfire.Social.Graph.graph_distance("subject_id", "object_id")
    {:ok, length}

# `graph_distances`

Retrieves distances from a given subject to all other nodes.

## Examples

    iex> Bonfire.Social.Graph.graph_distances("subject_id")
    [{id, length}]

# `graph_query`

Executes a query on the graph database.

## Examples

    iex> Bonfire.Social.Graph.graph_query("MATCH (n) RETURN n")
    {:ok, result}

# `graph_remove`

Removes a relationship from the graph.

## Examples

    iex> Bonfire.Social.Graph.graph_remove("subject_id", "object_id", "type")
    :ok

# `init`

Initializes the GenServer and calls `init_and_load/0`

# `init_and_load`

Initializes the graph DB and calls `load_from_db/0`

# `load_from_db`

Loads follows from the SQL DB and stores them the in-memory graph DB.

# `maybe_applications`

Retrieves the possible applications to be started based on configuration.

Returns a list of OTP applications (including the Bolt Neo4j driver to connect to the graph database) or an empty list if disabled.

# `start_link`

Starts the GenServer link.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
