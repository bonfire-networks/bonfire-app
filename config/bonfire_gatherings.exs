import Config

# The FEP-8a8e values split as Lauti splits its lists (and FEP-2fa1 its schemes): what kind of event it is (a `#Form`, Lauti's "categories") is a topic, in the chip bar; what it is about (a `#Topic`, Lauti's "topics") is a label, beside it. Flavours can move values between the two.
config :bonfire_gatherings, Bonfire.Gatherings.Events,
  # the most hits a search of the events page takes from each search index
  search_limit: 100,
  # how long after an event ends it leaves the search index (`Bonfire.Gatherings.Workers.UnindexEnded`, daily)
  unindex_ended_after: to_timeout(day: 30),
  # how far from the viewer's saved location the events page starts, in the viewer's units (km, or miles when their measurement units are imperial); "anywhere" for no default filter. Each user can choose their own (`Bonfire.Gatherings.Settings.NearbyDefaultSettingLive`)
  default_nearby_radius: 50,
  # the most events the events map takes (the soonest in the area in view)
  map_limit: 200,
  # how wide the map's view can be, in degrees of longitude, before it takes the soonest events that have a place instead of those in the box
  map_wide_longitude: 180

# how an event's boundary is read and named (`Bonfire.Boundaries.Presets.object_type_config/1`): its `dimensions` loaded with a card's boundary, for what its block shows (an event's membership: who may join or ask to); named by its `presets`, whose visibility is a post boundary preset. A keyword list, so the extensions that declare a type merge
config :bonfire_boundaries, :object_types, [
  {Bonfire.Gatherings.Event,
   [
     dimensions: [:membership],
     presets: {:bonfire_gatherings, :event_presets},
     visibility: :post
   ]}
]

# The grouping (`parent:`) and the labels (`label: true`) of the FEP-8a8e values are now set on each category, in the `categories` list of `Bonfire.Gatherings.RuntimeConfig`, with its name and icon: these two keys are no longer read.
# categories_nesting: %{
#   "ARTS" => [
#     "THEATRE",
#     "COMEDY",
#     "FILM_MEDIA",
#     "PHOTOGRAPHY",
#     "CRAFTS",
#     "MUSIC",
#     "PERFORMING_VISUAL_ARTS"
#   ],
#   "COMMUNITY" => ["MOVEMENTS_POLITICS", "DIY_MAKER_SPACES", "NETWORKING", "BOOK_CLUBS", "GAMES"],
#   "CAUSES" => [
#     "LGBTQ",
#     "CLIMATE_ENVIRONMENT",
#     "MEDITATION_WELLBEING",
#     "SPIRITUALITY_RELIGION_BELIEFS"
#   ],
#   "LEARNING" => [
#     "LANGUAGE_CULTURE",
#     "SCIENCE_TECH",
#     "WORKSHOPS_SKILL_SHARING",
#     "CREATIVE_JAM",
#     "FAMILY_EDUCATION"
#   ],
#   "OUTDOORS_ADVENTURE" => ["SPORTS"]
#   # "FOOD_DRINK"
# },
# categories_as_labels: [
#   "MEETING",
#   "FESTIVALS",
#   "INCLUSIVE_SPACES",
#   "PETS",
#   "BUSINESS",
#   "PARTY",
#   "FASHION_BEAUTY",
#   "AUTO_BOAT_AIR"
# ]
