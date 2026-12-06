# `mix bonfire.docs`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix_tasks/extension/docs.ex#L1)

Runs `mix docs` with the beam directories listed in the project's `docs: [source_beam: ...]`, so every listed extension gets its module pages. See `Mix.Tasks.Bonfire.FullDocs.run_docs/2`.

The app aliases `docs` to this task, so `mix docs` and `just docs` go through it. Takes the same arguments as `mix docs`.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
