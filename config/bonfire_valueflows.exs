import Config

config :bonfire_valueflows,
  valid_agent_schemas: [Bonfire.Data.Identity.User]

# the Media columns this extension's schemas point at, which `Bonfire.Files.Media.referenced_elsewhere?/2` checks before a Media row is deleted
config :bonfire_files, Bonfire.Files.Media,
  referenced_by: [
    {ValueFlows.Planning.Intent, [:image_id]},
    {ValueFlows.EconomicResource, [:image_id]},
    {ValueFlows.Knowledge.ResourceSpecification, [:image_id]}
  ],
  # the uploader that stored a Waffle-era Media such a column points at: the GraphQL upload maps `image` to `ImageUploader`
  uploader_by_reference: [
    {ValueFlows.Planning.Intent, [image_id: Bonfire.Files.ImageUploader]},
    {ValueFlows.EconomicResource, [image_id: Bonfire.Files.ImageUploader]},
    {ValueFlows.Knowledge.ResourceSpecification, [image_id: Bonfire.Files.ImageUploader]}
  ]

# the boundary preset a record gets when its creator picks none: a type with no entry here is private (the ledger records, resources, processes, plans and agreements). A user's or the instance's own `default_boundary_preset` setting for the type overrides the entry. The types meant to be seen opt in to public: the knowledge types (specifications and recipes) and the offers and requests (intents and proposals).
config :bonfire_valueflows, ValueFlows.Knowledge.ResourceSpecification,
  default_boundary_preset: "public"

config :bonfire_valueflows, ValueFlows.Knowledge.ProcessSpecification,
  default_boundary_preset: "public"

config :bonfire_valueflows, ValueFlows.Recipe, default_boundary_preset: "public"
config :bonfire_valueflows, ValueFlows.RecipeExchange, default_boundary_preset: "public"
config :bonfire_valueflows, ValueFlows.RecipeFlow, default_boundary_preset: "public"
config :bonfire_valueflows, ValueFlows.RecipeProcess, default_boundary_preset: "public"
config :bonfire_valueflows, ValueFlows.Planning.Intent, default_boundary_preset: "public"
config :bonfire_valueflows, ValueFlows.Proposal, default_boundary_preset: "public"
