import Config

yes? = ~w(true yes 1)
no? = ~w(false no none 0)

default_locale = "en"

## Localisation & internationalisation
# Only compile additional locales in prod or when explicitly requested
compile_all_locales? =
  (System.get_env("COMPILE_ALL_LOCALES") not in no? and config_env() == :prod) or
    System.get_env("COMPILE_ALL_LOCALES") in yes?

#  fr_CA is a good test case for regional locale with underscore
locales =
  if compile_all_locales?,
    do: [default_locale, "fr", "fr-FR", "fr_CA", "es", "it"],
    else: [default_locale, "fr_CA"]

config :bonfire_common,
  otp_app: :bonfire,
  app_module: Bonfire.Application,
  # absolute, as the Gettext backend compiles from bonfire_common's own dir, which holds bonfire_common's own catalogues
  localisation_path: Path.expand("../priv/localisation", __DIR__),
  ecto_repos: [Bonfire.Common.Repo]

# Sizing of the Cachex stores from the RAM of the instance (see `Bonfire.Common.Cache.caps_for_ram/2`, which states how rough this is).
# `ram_share`: the part of the RAM the caches may use.
# `caps`: the entry cap of each store at the reference size, which is also the cap when the RAM is not known.
# `entry_bytes`: the average size of an entry of each store (`:erlang.external_size/1`, first 200 entries, measured once on one instance); re-measure on your own instance if its content differs a lot.
config :bonfire_common, Bonfire.Common.Cache,
  ram_share: 0.05,
  caps: %{
    bonfire_cache: 2_500,
    ap_actor_cache: 20_000,
    ap_object_cache: 2_500,
    ap_host_cache: 2_500,
    ap_context_cache: 2_500
  },
  entry_bytes: %{
    bonfire_cache: 200,
    ap_actor_cache: 4_500,
    ap_object_cache: 3_000,
    ap_host_cache: 80,
    ap_context_cache: 250
  }

# internationalisation
config :bonfire_common, Bonfire.Common.Localise.Cldr,
  default_locale: default_locale,
  # locales that will be made available on top of those for which gettext localisation files are available
  locales: locales,
  providers: [
    Cldr.Language,
    Cldr.DateTime,
    Cldr.Number,
    Cldr.Unit,
    Cldr.List,
    Cldr.Calendar,
    Cldr.Territory,
    Cldr.LocaleDisplay,
    Cldr.Trans
  ],
  gettext: Bonfire.Common.Localise.Gettext,
  extra_gettext: [Timex.Gettext],
  data_dir: "./priv/cldr",
  add_fallback_locales: compile_all_locales?,
  # precompile_number_formats: ["¤¤#,##0.##"],
  # precompile_transliterations: [{:latn, :arab}, {:thai, :latn}]
  force_locale_download: Mix.env() == :prod,
  generate_docs: true

# structs that hold one value, which `Bonfire.Common.Enums.nested_structs_to_maps/1` keeps as they are (read at compile time); geometries keep their own JSON encoder, which writes GeoJSON
config :bonfire_common, Bonfire.Common.Enums,
  value_structs: [
    DateTime,
    NaiveDateTime,
    Date,
    Time,
    Decimal,
    Geo.Point,
    Geo.PointZ,
    Geo.PointM,
    Geo.PointZM,
    Geo.LineString,
    Geo.LineStringM,
    Geo.LineStringZ,
    Geo.LineStringZM,
    Geo.Polygon,
    Geo.PolygonZ,
    Geo.MultiPoint,
    Geo.MultiPointZ,
    Geo.MultiLineString,
    Geo.MultiLineStringZ,
    Geo.MultiPolygon,
    Geo.MultiPolygonZ,
    Geo.GeometryCollection
  ]

config :ex_cldr_units,
  default_backend: Bonfire.Common.Localise.Cldr

config :ex_cldr,
  default_locale: default_locale,
  default_backend: Bonfire.Common.Localise.Cldr,
  json_library: Jason

config :mdex_native, syntax_highlighter: :lumis

pg_username = System.get_env("POSTGRES_USER") || "postgres"
pg_pw = System.get_env("POSTGRES_PASSWORD") || "postgres"
database = System.get_env("POSTGRES_DB") || "bonfire_dev"
pg_host = System.get_env("POSTGRES_HOST") || "localhost"

config :bonfire_common, Bonfire.Common.Repo,
  database: database,
  username: pg_username,
  password: pg_pw,
  hostname: pg_host,
  # show_sensitive_data_on_connection_error: true,
  # EctoSparkles does the logging instead
  log: false,
  stacktrace: true

if Map.has_key?(Mix.Project.deps_paths(), :sql) do
  config :sql,
    pools: [
      default: %{
        username: pg_username,
        password: pg_pw,
        hostname: pg_host,
        database: database,
        adapter: SQL.Adapters.Postgres,
        repo: Bonfire.Common.Repo,
        ssl: false
      }
    ]
end

config :rustler_precompiled, force_build_all: System.get_env("RUSTLER_BUILD_ALL") in ["true", "1"]

# `os_mon` raises the OTP alarms that `Bonfire.Common.Telemetry.SystemMonitor` logs and emails: a disk at 85% or more (checked every 60 minutes), the memory used high (every 15 minutes). The CPU check is off, since `Bonfire.Common.Overload` watches the run queue instead
config :os_mon,
  disk_space_check_interval: 60,
  memory_check_interval: 15,
  disk_almost_full_threshold: 0.85,
  start_cpu_sup: false

# a watched disk sets a `disk_low` alarm (logged and emailed by `Bonfire.Common.Telemetry.SystemMonitor`) when its free space is under the smaller of `min_free_gb` and `min_free_percent` of its size; the disks watched are the ones holding `paths`
config :bonfire_common, Bonfire.Common.Telemetry.DiskSpace,
  min_free_gb: 10,
  min_free_percent: 10,
  paths: ["data/uploads", "/"]
