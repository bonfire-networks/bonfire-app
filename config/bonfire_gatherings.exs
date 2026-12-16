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

config :bonfire_gatherings, Bonfire.Gatherings.Web.Preview.EventLive,
  # the hosts (and their subdomains) whose participation link is the event's own page rather than a place to book, so the card says "See more event details" instead of "Register on their site"
  event_page_hosts: ["facebook.com", "fb.me"]

config :bonfire_gatherings, Bonfire.Gatherings.Import.ICal,
  # the hosts (and their subdomains) whose image links expire, so "Download event images" is ticked by default for a calendar with an image on one: a link kept to it would break later. Facebook's image links expire
  expiring_image_hosts: ["fbcdn.net"]

config :bonfire_gatherings, Bonfire.Gatherings.Import.Eventbrite,
  # the most pages of an Eventbrite organiser's events read when importing (50 events a page), a stop for an answer that never ends
  max_pages: 100

config :bonfire_gatherings, Bonfire.Gatherings.Calendar,
  # how long an event with no end lasts in the "Add to calendar" links of the web calendars, which need an end (its ICS file has none)
  default_duration: to_timeout(hour: 1),
  # how many characters of an event's description the "Add to calendar" links of the web calendars carry (cut at a word), since browsers and calendars limit a URL's length; its ICS file has it all
  link_description_length: 1000,
  # how often a calendar app is told to fetch a calendar feed again (`REFRESH-INTERVAL` and `X-PUBLISHED-TTL` of `Bonfire.Gatherings.Calendar.to_ics/2`); each app decides for itself whether to follow it
  refresh_interval: to_timeout(hour: 6),
  # the items of the "Add to calendar" and "Subscribe in calendar" menus, in the order shown. An item with a `subscribe` format is also in the second menu, with a link to subscribe to a feed (its ICS URL): `:google`, `:outlook` (both on the host of the item's `url`) or `:webcal` (a `webcal://` URL, for apps that take one); one without is only in the first. Each has an `id`, a `name` (shown unless the id has a localised one), the `format` of its link: `:google`, `:outlook`, `:yahoo` (Yahoo's own, which AOL takes too), `:proton` (title, place and description only, it has no time parameters), `:ics` (the event's ICS file, for calendar apps), or `{Module, :function}` for another, called with the provider and the event's data and returning the URL; the web calendars also have the `url` their link starts from. Items with the same `group` are shown together in a submenu of that name. An item with `fixed: true` stays where the list puts it, whatever order a user saves or uses. The list is replaced as a whole by a config that sets it
  providers: [
    %{id: :ics, name: "Download iCal", format: :ics, subscribe: :webcal, fixed: true},
    %{
      id: :proton,
      name: "Proton",
      url: "https://calendar.proton.me/?action=create",
      format: :proton
    },
    %{
      id: :google,
      name: "Google",
      url: "https://calendar.google.com/calendar/render",
      format: :google,
      subscribe: :google
    },
    %{
      id: :outlook_com,
      name: "Outlook.com",
      url:
        "https://outlook.live.com/calendar/deeplink/compose?path=/calendar/action/compose&rru=addevent",
      format: :outlook,
      subscribe: :outlook,
      group: "Outlook"
    },
    %{
      id: :outlook_work,
      name: "Work or school",
      url:
        "https://outlook.cloud.microsoft/calendar/deeplink/compose?path=/calendar/action/compose&rru=addevent",
      format: :outlook,
      subscribe: :outlook,
      group: "Outlook"
    },
    %{
      id: :outlook_desktop,
      name: "Desktop app",
      format: :ics,
      subscribe: :webcal,
      group: "Outlook"
    },
    %{id: :yahoo, name: "Yahoo", url: "https://calendar.yahoo.com/?v=60", format: :yahoo},
    %{id: :aol, name: "AOL", url: "https://calendar.aol.com/?v=60", format: :yahoo}
  ]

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
