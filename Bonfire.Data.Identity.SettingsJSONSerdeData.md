# `Bonfire.Data.Identity.SettingsJSONSerdeData`
[🔗](https://github.com/bonfire-networks/bonfire_data_identity/blob/main/lib/settings_json_serde_data.ex#L1)

A custom Ecto type (based on `EctoSparkles.JSONSerdeData`) for handling the serialization of arbitrary data types stored as JSON data in the database. Requires the underlying DB field to be a map / JSONB field.

# `cast`

# `cast`

Provides custom casting rules for params. Nothing changes here.
We only need to handle deserialization.

# `dump`

Converting the data structure to a JSON binary for storage.

# `embed_as`

# `equal?`

# `load`

Convert the JSON binary value from the database back to the desired term.

The decoding is `EctoSparkles.JSONSerdeData.safe_load/1`: the stored data cannot create atoms, structs or load modules, and any part of the row that cannot be decoded safely is dropped and logged in full (its path, the refused marker and its raw JSON, so it can be restored by hand), while every other stored key loads normally. The next save of the row removes the dropped parts from the database. See there for what is refused. The type does not get the row, so the row id and scope are not in that log.

The keys of every map are converted to existing atoms where possible (`keys: :existing_atoms`), and the others stay strings, so the settings of an extension that is not loaded are kept.

If the stored JSON is not valid JSON, the row is not a plain map holding the refused part, or decoding fails, the error is logged and an empty map is loaded, so one bad row does not crash the page.

# `type`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
