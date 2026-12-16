import Config

config :bonfire_common,
  # absolute, as the Gettext backend compiles from bonfire_common's own dir, which holds bonfire_common's own catalogues
  localisation_path: Path.expand("../priv/localisation", __DIR__)

config :bonfire_social,
  enabled: true

config :bonfire_social, Bonfire.Social.Import.Subscriptions,
  # the shortest time between two fetches of a link kept in sync (`Bonfire.Social.Import.Subscriptions`): a shorter interval, as a feed's own or one picked, is raised to it, and it is how often the wake-up (`Bonfire.Social.Import.SubscriptionsTick`) can run
  min_interval: to_timeout(hour: 1)

config :bonfire,
  verb_families: [
    reply: [:reply, :respond, :annotate],
    create: [:create, :write, :message, :mention],
    react: [:like, :boost, :flag, :tag, :pin, :react],
    simple_action: [
      :assign,
      :label,
      :schedule,
      :request,
      :quote_request,
      :follow_request,
      :join_request,
      :rsvp_going,
      :rsvp_interested,
      :rsvp_not_going,
      :rsvp_invited
    ]
  ]

config :bonfire_social, Bonfire.Social.Activities,
  experience_display_names: %{
    write: "Write",
    respond: "Respond",
    message: "Send",
    react: "React",
    follow_request: "Request to follow",
    join_request: "Request to join",
    quote_request: "Request to quote"
  }

config :paper_trail, repo: Bonfire.Common.Repo

config :paper_trail,
  item_type: Needle.UID,
  originator_type: Needle.UID,
  originator_relationship_options: [references: :id],
  originator: [name: :user, model: Bonfire.Data.Identity.User]
