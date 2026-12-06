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
