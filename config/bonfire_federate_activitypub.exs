import Config

alias Bonfire.Federate.ActivityPub.Adapter

actor_types = ["Person", "Group", "Application", "Service", "Organization"]

config :bonfire,
  # enable/disable logging of federation logic
  log_federation: true,
  federation_fallback_module: Bonfire.Social.APActivities

config :bonfire, actor_AP_types: actor_types

# Incoming activity types Bonfire does not model and skips before storing them (e.g. PeerTube `View` view-count pings, a threadiverse downvote `Dislike` that a community relays), instead of erroring and retrying. Read by `ActivityPub.Config.skip_activity_types/0`, at compile time. See bonfire-app#1802.
# config :bonfire_federate_activitypub, :skip_activity_types, ["View", "Listen", "WatchAction"]
config :activity_pub, :instance, skip_activity_types: ["View", "Listen", "WatchAction", "Dislike"]

# The instance bot, which signs our fetches (see `AdapterUtils.service_character_id/0`). To replace it with a bot other servers have never seen (eg. when GoToSocial servers refuse its signatures because they hold an old key of it), set a new id (a UID) and handle, add that id to `service_character_ids`, and restart: the new bot is made on first use.
# config :bonfire_federate_activitypub,
#   service_character_id: "1NSTANCEB0TACT0RSACTS4M0DS",
#   service_character_username: "Instance Bot"

# Every bot of ours, the current one and earlier ones (read by `AdapterUtils.service_character_ids/0`): each has a stable username-based actor URL whatever its id (see `Bonfire.Common.URIs` `new_actor_scheme?/1`), and stays out of user lists. So it lists every bot, the current one included.
config :bonfire_federate_activitypub,
  service_character_ids: ["1NSTANCEB0TACT0RSACTS4M0DS", "1ACT1V1TYPVBREM0TESFETCHER"]

# Each incoming `interactionPolicy` key, and the verbs it grants or denies (see `AdapterUtils.ap_incoming_interaction_policy_to_verb_grants/2`)
config :bonfire_federate_activitypub, :interaction_policy_verbs, %{
  "canLike" => [:like],
  "canAnnounce" => [:boost],
  "canReply" => [:reply],
  "canQuote" => [:quote]
}

# Deleting one of these takes an activity back, so it federates as its module's `Undo` (`ap_publish_activity(_, :delete, _)`) rather than a `Delete`. Only list types whose module has that clause: any other falls into its catch-all and publishes a create
config :bonfire_federate_activitypub, :undo_on_delete_types, [
  Bonfire.Data.Social.Boost,
  Bonfire.Data.Social.Like,
  Bonfire.Data.Social.Follow,
  Bonfire.Label
]

# config :bonfire, Bonfire.Instance,
# hostname: hostname,
# description: desc
