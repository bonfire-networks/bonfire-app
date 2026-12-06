# `EctoSparkles.ErlangTermBinary`
[🔗](https://github.com/bonfire-networks/ecto_sparkles/blob/main/lib/erlang_term_binary.ex#L1)

A custom Ecto type for handling the serialization of arbitrary
data types stored as binary data in the database. Requires the
underlying DB field to be a binary.

# `cast`

# `cast`

Provides custom casting rules for params. Nothing changes here.
We only need to handle deserialization.

# `clean_and_load`

# `dump`

Converting the data structure to binary for storage.

# `embed_as`

# `equal?`

# `load`

Convert the raw binary value from the database back to
the desired term.

Uses `Plug.Crypto.non_executable_binary_to_term/2` - a restricted version of `:erlang.binary_to_term/2` that forbids executable terms, such as anonymous functions.

This function restricts atoms, with the [:safe] option set, so only existing (and loaded) atoms will be deserialized.

# `type`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
