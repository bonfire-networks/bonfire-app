import Config

IO.puts("Preparing compile-time config...")

yes? = ~w(true yes 1)
no? = ~w(false no none 0)

default_flavour = "classic"
flavour = System.get_env("FLAVOUR", default_flavour)
# flavour_path = System.get_env("FLAVOUR_PATH", "flavours/" <> flavour)
project_root = File.cwd!()
as_desktop_app? = System.get_env("AS_DESKTOP_APP") in yes?
env = config_env()

bonfire_deps =
  if Code.ensure_loaded?(Bonfire.Mixer),
    do:
      Bonfire.Mixer.deps_for(:bonfire)
      |> Bonfire.Mixer.deps_names_list(true),
    else: []

dep_paths =
  if Code.ensure_loaded?(Bonfire.Mixer), do: Bonfire.Mixer.dep_paths(bonfire_deps), else: []

# whether an app is part of this build, to avoid warnings about configuring an app that is not available
in_build? = fn app -> Map.has_key?(Mix.Project.deps_paths(), app) end

#### Basic configuration

# You probably won't want to touch these. You might override some in
# other config files.
repo = Bonfire.Common.Repo

import_config "config_basics_extra.exs"

IO.puts("Basic compile-time config prepared")

config :bonfire,
  otp_app: :bonfire,
  umbrella_otp_app: :bonfire,
  env: env,
  project_path: project_root,
  flavour: flavour,
  # flavour_path: flavour_path,
  app_name: System.get_env("APP_NAME", "Bonfire"),
  repo_module: repo,
  use_pathex: System.get_env("WITH_PATHEX") not in no?,
  web_module: Bonfire.UI.Common.Web,
  endpoint_module: if(as_desktop_app?, do: Bonfire.Desktop.Endpoint, else: Bonfire.Web.Endpoint),
  mailer_module: Bonfire.Mailer,
  default_web_namespace: Bonfire.UI.Common,
  default_layout_module: Bonfire.UI.Common.LayoutView,
  graphql_schema_module: Bonfire.API.GraphQL.Schema,
  user_schema: Bonfire.Data.Identity.User,
  org_schema: Bonfire.Data.Identity.User,
  home_page: :home,
  user_home_page: :dashboard,
  # default limit for prod
  default_pagination_limit: 20,
  # very high limit for prod (so we can load nested threads)
  pagination_hard_max_limit: 500,
  ap_base_path: System.get_env("AP_BASE_PATH", "/pub"),
  signing_salt: "this-will-be-overriden-by-a-secure-string-in-runtime.exs",
  encryption_salt: "this-will-be-overriden-by-a-secure-string-in-runtime.exs"

config :bonfire_common,
  # absolute, as the Gettext backend compiles from bonfire_common's own dir, which holds bonfire_common's own catalogues
  localisation_path: Path.expand("../priv/localisation", __DIR__)

endpoint_live_view = [
  # the time of inactivity allowed in the LiveView before compressing its own memory and state (LV's own default is 15000ms).
  # Compile-time fallback only: the `LV_HIBERNATE_AFTER` env read lives in runtime.exs (so it works in releases), and the value is also live-tunable via the instance-tuning knob.
  # NOTE: see also `LV_TIMEOUT` and `LV_FULLSWEEP_AFTER` for the socket in the endpoint module
  hibernate_after: 7_000,
  signing_salt: System.get_env("SIGNING_SALT")
  # ^ should be overridden at runtime
]

endpoint_render_errors = [
  # view: Bonfire.UI.Common.ErrorView,
  accepts: ~w(html json),
  # layout: false,
  layout: [html: {Bonfire.UI.Common.BasicView, :error}],
  # root_layout: [html: {Bonfire.UI.Common.BasicView, :error}],
  formats: [html: Bonfire.UI.Common.ErrorView, json: Bonfire.UI.Common.ErrorView]
]

config :bonfire, Bonfire.Web.Endpoint,
  # Phoenix defaults to Cowboy, which is only compiled in on demand (see below)
  adapter: Bandit.PhoenixAdapter,
  url: [host: "localhost"],
  check_origin: :conn,
  http: [
    # this gets overridden in runtime.exs
    port: String.to_integer(System.get_env("SERVER_PORT", "4000"))
  ],
  render_errors: endpoint_render_errors,
  live_view: endpoint_live_view,
  pubsub_server: Bonfire.Common.PubSub

# Cowboy is only compiled in when PLUG_SERVER is cowboy or cowboy_socket at build time (see mix.exs). Its `http` options are kept apart from the endpoint's, because runtime.exs can still switch to Bandit, which rejects them. runtime.exs merges them in when it keeps Cowboy.
if System.get_env("PLUG_SERVER") in ["cowboy", "cowboy_socket"] do
  config :bonfire, Bonfire.Web.Endpoint, adapter: Phoenix.Endpoint.Cowboy2Adapter

  config :bonfire,
    cowboy_http_options: [
      transport_options: [max_connections: 16_384],
      protocol_options:
        # Cowboy's default limit for one header value is 4096 bytes, under the `Signature` header of an RFC 9421 request signed with ML-DSA-65 (4.4 KB) or ML-DSA-87 (6.2 KB); Bandit takes 10,000 (name and value), nginx 8 KB per line
        [max_header_value_length: 8192] ++
          if(config_env() == :dev, do: [idle_timeout: to_timeout(minute: 2)], else: [])
    ]
end

if as_desktop_app? do
  config :bonfire, Bonfire.Desktop.Endpoint,
    adapter: Bandit.PhoenixAdapter,
    server: true,
    url: [host: "localhost"],
    check_origin: :conn,
    http: [
      # so it gets set automatically
      port: 0
    ],
    render_errors: endpoint_render_errors,
    live_view: endpoint_live_view,
    pubsub_server: Bonfire.Common.PubSub,
    secret_key_base: System.get_env("SECRET_KEY_BASE")
end

# Optionally run a 2nd endpoint for testing federation (only used in dev/prod)
config :bonfire, Bonfire.Web.FakeRemoteEndpoint,
  adapter: Bandit.PhoenixAdapter,
  server: true,
  pubsub_server: Bonfire.Common.PubSub,
  render_errors: [view: Bonfire.UI.Common.ErrorView, accepts: ~w(html json), layout: false],
  live_view: endpoint_live_view

config :bonfire, :markdown_library, MDEx

config :phoenix, :json_library, Jason
config :phoenix_gon, :json_library, Jason

repos = [repo]
config :bonfire, ecto_repos: repos
config :paginator, ecto_repos: repos
config :activity_pub, ecto_repos: repos
config :activity_pub, :repo, repo
config :activity_pub, :endpoint_module, Bonfire.Web.Endpoint
config :paper_trail, repo: repo

if in_build?.(:rauversion_extension) do
  config :rauversion_extension, :repo_module, repo
  config :rauversion_extension, :user_schema, Bonfire.Data.Identity.User
  config :rauversion_extension, :router_helper, Bonfire.Web.Router.Helpers
  config :rauversion_extension, :default_layout_module, Bonfire.UI.Common.LayoutView
  config :rauversion_extension, :user_table, "pointers_pointer"
  config :rauversion_extension, :user_key_type, :uuid
end

config :bonfire, Bonfire.Common.Repo, types: Bonfire.Geolocate.PostgresTypes

config :bonfire, Bonfire.Common.TestInstanceRepo,
  types: Bonfire.Geolocate.PostgresTypes,
  database: "bonfire_#{env}_dance_instance_#{System.get_env("MIX_TEST_PARTITION") || 0}"

# priv: flavour_path <> "/repo"

# ecto query filtering
# config :query_elf, :id_types, [:id, :binary_id, Needle.ULID]

# disable Tzdata and replace with Tz library
# config :tzdata, :autoupdate, :disabled
# config :elixir, :time_zone_database, Tz.TimeZoneDatabase # FIXME: disabled for now because crashes on Yunohost / Debian 11

config :logger,
  handle_otp_reports: true,
  handle_sasl_reports: false

config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :elixir, :dbg_callback, {Untangle, :custom_dbg, []}

config :untangle, env: config_env(), time: System.get_env("UNTANGLE_TIME") in yes?

config :surface, :compiler,
  warn_on_undefined_props: false,
  hooks_output_dir: "config/current_flavour/assets/hooks/",
  css_output_file: "config/current_flavour/assets/components.css",
  variants_output_file: "config/current_flavour/assets/variants.js",
  enable_variants: true

# context threading for plain-LV templates (see forks/surf_context + web.ex live_view_helpers)
config :surf_context,
  # third-party components that declare attrs and can't read context
  skip_modules: [LiveSelect, SEO, Bonfire.UI.Common.CoreComponents]

config :needle_uid, pride_enabled: false

if in_build?.(:pride) do
  config :pride, use_rust: true
end

config :paper_trail,
  item_type: Needle.UID,
  originator_type: Needle.UID,
  originator_relationship_options: [references: :id],
  originator: [name: :user, model: Bonfire.Data.Identity.User]

config :nx, default_backend: EXLA.Backend

# NOTE: need to declare any types we want to allow to upload in `Bonfire.Files.MimeTypes` to avoid LiveView uploads failing with `invalid accept filter provided to allow_upload. Expected a file extension with a known MIME type.`
Code.eval_file(
  "mime_types.ex",
  cond do
    File.exists?("extensions/bonfire_files/lib/mime_types.ex") ->
      "extensions/bonfire_files/lib/"

    File.exists?("deps/bonfire_files/lib/mime_types.ex") ->
      "deps/bonfire_files/lib/"

    true ->
      # fallback in case the extension is not present
      Path.dirname(__ENV__.file)
  end
)

config :mime,
       :types,
       Bonfire.Files.MimeTypes.supported_media()

# define which is preferred when more than one
config :mime, :extensions, Bonfire.Files.MimeTypes.unique_extension_for_mime()

IO.puts("Mime types prepared")

# `os_mon` is only started by an extension that lists it in its `extra_applications`
if in_build?.(:article_ai) do
  config :os_mon,
    disk_space_check_interval: 60,
    memory_check_interval: 15,
    disk_almost_full_threshold: 0.85,
    start_cpu_sup: false
end

if in_build?.(:wobserver) do
  config :wobserver,
    mode: :plug,
    remote_url_prefix: "/admin/system/wobserver"
end

# the `sentry` dep is only included in dev and prod
if config_env() != :test do
  config :sentry,
    # dsn: "this-should-be-set-in-env-and-loaded-in-runtime.exs",
    environment_name: Mix.env(),
    # TODO? see https://hexdocs.pm/sentry/upgrade-10-x.html#actively-package-your-source-code
    # NOTE: enabling `enable_source_code_context` errors with `Found two source files in different source root paths with the same relative path`
    enable_source_code_context: false,
    root_source_code_paths: [project_root] ++ dep_paths,
    # NOTE: source_code_exclude_patterns moved to runtime.exs (cannot include regex in release config with Elixir 1.19+)
    context_lines: 15,
    # to not send client IP addresses to Sentry:
    before_send: {Bonfire.Common.Errors, :sentry_before_send},
    tags: %{app_version: Mix.Project.config()[:version]}
end

# OpenTelemetry base configuration
# This ensures OpenTelemetry is properly initialized with minimal setup
# The actual exporter configuration is done in runtime.exs based on env vars
config :opentelemetry,
  span_processor: :batch,
  traces_exporter: :none

# native app
if System.get_env("WITH_LV_NATIVE") in ["1", "true"] do
  config :live_view_native_stylesheet,
    content:
      [
        swiftui:
          (["lib/**/*swiftui*"] ++
             for dep <- bonfire_deps do
               if Mix.Project.deps_paths()[dep], do: {dep, "lib/**/*swiftui*"}
             end)
          |> Enum.reject(&is_nil/1)
      ]
      |> Bonfire.Mixer.log("SwiftUI stylesheet paths"),
    output: "assets/static/assets"

  import_config "native.exs"

  IO.puts("Native app config prepared")
else
  if in_build?.(:live_view_native) do
    config :live_view_native,
      modularity: :disabled
  end

  IO.puts("Native app config skipped")
end

# NOTE: putting this here to avoid (LiveViewNative.PluginError) error in CI even when disabled
if in_build?.(:live_view_native) do
  config :live_view_native,
    plugins: [
      LiveViewNative.SwiftUI
      # LiveViewNative.Jetpack
    ]
end

# TODO: refactor
# if Code.ensure_loaded?(Bonfire.Mixer) and Code.ensure_loaded?(Hex) and Bonfire.Mixer.compile_disabled?() do
#   for dep <-
#         Bonfire.Mixer.mess_other_flavour_dep_names(flavour)
#         |> Bonfire.Mixer.log(
#           "NOTE: these extensions are not part of the #{flavour} flavour and will be available but disabled by default"
#         ) do
#     config dep,
#       modularity: :disabled
#   end
# end
# IO.puts("Flavours prepared")

if System.get_env("WITH_API_GRAPHQL") in no? do
  config :bonfire_api_graphql,
    modularity: :disabled
else
  config :bonfire_api_graphql,
    modularity: true
end

# federation library
import_config "activity_pub.exs"

# apps in this build (empty until deps are fetched, eg. on a fresh checkout, in which case every config file is included)
build_apps =
  if Code.ensure_loaded?(Mix.Project) and Mix.Project.get() != nil and
       File.ls("deps") not in [{:ok, []}, {:error, :enoent}],
     do: Mix.Project.deps_paths() |> Map.keys() |> Enum.map(&to_string/1),
     else: nil

# include Bonfire-specific config files, except those of an extension (i.e. a dir in `extensions/` or `forks/`) that is not part of this build, to avoid warnings about configuring an app that is not available
for config <- "bonfire_*.exs" |> Path.expand(__DIR__) |> Path.wildcard() do
  app = Path.basename(config, ".exs")

  skip? =
    build_apps && app not in build_apps &&
      (File.dir?(Path.join(project_root, "extensions/#{app}")) or
         File.dir?(Path.join(project_root, "forks/#{app}")))

  # System.get_env("MIX_QUIET") || IO.inspect(include_config: config)
  if !skip?, do: import_config(config)
end

IO.puts("Extensions compile-time configs prepared")

# import config for base flavour
import_config "ember.exs"

# include configs for the current flavour (augmenting or overriding the previous ones)
flavour_config = "#{flavour}.exs" |> Path.expand(__DIR__)

if flavour != "ember" and File.exists?(flavour_config) do
  System.get_env("MIX_QUIET") ||
    IO.puts("Include flavour-specific config from `#{flavour_config}`")

  import_config("#{flavour}.exs")
else
  System.get_env("MIX_QUIET") ||
    IO.puts("You could put any flavour-specific config at `#{flavour_config}`")
end

IO.puts("Flavours compile-time configs prepared")

# here rather than in dev.exs: CI generates the changelog from the test build. versioce is only installed in dev and test, so prod never reads this.
config :versioce, :changelog,
  # Important: indicate date of last release, to generate a changelog for issues closed since then
  # closed_after: System.get_env("CHANGES_CLOSED_AFTER", "2025-06-05"),
  changelog_file: "docs/CHANGELOG-autogenerated.md",
  # datagrabber: Versioce.Changelog.DataGrabber.Git,
  datagrabber: Bonfire.Common.Changelog.Github.DataGrabber,
  # formatter: Versioce.Changelog.Formatter.Keepachangelog,
  formatter: Bonfire.Common.Changelog.Formatter,
  # sections for open issues, listed first, to check before a release; their icons must be in no anchor list
  extra_sections: ["work in progress": ["🚧"], "new issues": ["🆕"]],
  anchors: %{
    added: ["✨", "💡", "👷", "✅"],
    changed: ["🚀", "💅", "🎨", "📝", "🌏", "⚡", "🔧", "👶", "🗄️", "📦", "💜", "💛", "❤️", "📰", "🔍", "🛡️", "💬"],
    deprecated: ["♻️"],
    removed: ["⚰️"],
    fixed: ["🐛"],
    security: ["🚨", "🔒"]
  }

# finally, append/override config based on env, which will override any config set above (including from imported files)
import_config "#{env}.exs"

IO.puts("Compile-time config ready")
