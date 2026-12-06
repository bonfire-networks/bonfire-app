# `Bonfire.API.GraphQL.QueryHelper`
[🔗](https://github.com/bonfire-networks/bonfire_api_graphql/blob/main/lib/graphql/query_helper.ex#L1)

Helpful functions for preparing to query or test Absinthe applications.

These functions make it trivially easy to generate very large, comprehensive queries for our types in Absinthe that will resolve every field in that type (and any number of subtypes as well to a given level of depth)

Adapted from https://github.com/devonestes/assertions (MIT license)

# `apply_overrides`

# `camelize`

# `do_format_fields`

# `document_for`

```elixir
@spec document_for(module(), atom(), non_neg_integer(), Keyword.t()) :: String.t()
```

Returns a document containing the fields in a type and any sub-types down to a limited depth of
nesting (default `3`).

This is helpful for generating a document to use for testing your GraphQL API. This function
will always return all fields in the given type, ensuring that there aren't any accidental
fields with resolver functions that aren't tested in at least some fashion.

## Example

    iex> document_for(:user, 2)

    ```
    name
    age
    posts {
      title
      subtitle
    }
    comments {
      body
    }
    ```

# `fields_for`

```elixir
@spec fields_for(module(), atom(), non_neg_integer()) :: [fields] | atom()
when fields: atom() | {atom(), [fields]}
```

Returns all fields in a type and any sub-types down to a limited depth of nesting (default `3`).

This is helpful for converting a struct or map into an expected response that is a bare map
and which can be used in some of the other assertions below.

# `format_fields`

# `get_fields`

# `maybe_debug_api`

# `padding`

# `query_with_id`

```elixir
@spec query_with_id(module(), atom(), non_neg_integer(), Keyword.t()) :: String.t()
```

# `run_query_id`

```elixir
@spec run_query_id(any(), module(), atom(), non_neg_integer(), Keyword.t(), boolean()) ::
  String.t()
```

---

*Consult [api-reference.md](api-reference.md) for complete listing*
