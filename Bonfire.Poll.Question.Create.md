# `Bonfire.Poll.Question.Create`
[🔗](https://github.com/bonfire-networks/bonfire_poll/blob/main/lib/acts/question.create.ex#L1)

Builds the initial `Bonfire.Poll.Question` changeset for the poll-creation
epic and registers it for insertion via `Bonfire.Ecto.Acts.Work`.

Epic Options:
  * `:current_user` — user that will create the question, required.
  * `:question_attrs` (configurable) — attrs to create the question from,
    required.

Act Options:
  * `:as` — key to assign the changeset to, default: `:question`.
  * `:attrs` — epic options key to find the attributes at,
    default: `:question_attrs`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
