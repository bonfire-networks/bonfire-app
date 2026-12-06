# `mix bonfire.full_docs`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix_tasks/extension/full_docs.ex#L1)

Generates docs for your app and *all* of its deps

## Command line options
  * `--only` - the environment to include dependencies for
  * `--target` - the target to include dependencies for
  * `--exclude` - exclude dependencies which you do not want to see in docs.
  * any arguments supported by `mix docs` will be passed along

# `generator`

A generator for `Mix.Tasks.Docs.run/3` that documents the `source_beam:` directories in place of ExDoc's own, and sets `apps:` to the apps in those directories so their modules link within the docs. Without `source_beam:`, ExDoc's directories and apps are kept. `next` is the generator to call, `ExDoc.generate/4` by default.

# `root_path`

The directory relative dep paths are expanded against: the configured root, else the current directory. Read at run time, as `:root_path` is only set by the runtime config.

# `run_docs`

Runs `mix docs` with `args` on the given project `config` (as `Mix.Project.config/0` returns it), documenting the beam dirs in its `docs: [source_beam: ...]`. ExDoc's own `mix docs` ignores `source_beam:` since ExDoc 0.40 and documents only the app's compile path. Used by this task with a config covering every dep, and by `mix bonfire.docs` with the app's own config.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
