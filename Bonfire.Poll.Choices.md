# `Bonfire.Poll.Choices`
[🔗](https://github.com/bonfire-networks/bonfire_poll/blob/main/lib/contexts/choices.ex#L1)

# `add_proposal`

Submit a new proposal (Choice) to an existing Question during its
proposal phase. Gates on proposal window being open, the boundary check,
and a non-empty name. The proposer is attached via the
`Bonfire.Data.Social.Created` mixin so attribution renders on the preview.

# `find_choice_by_name`

# `put_choice`

# `remove_choice`

Removes the association between a choice and a question.
Deletes the Ranked record linking the choice to the question.
Returns :ok if deleted, {:error, reason} otherwise.

# `simple_create_and_put`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
