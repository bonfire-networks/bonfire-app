# In this file, we load production configuration and secrets
# from environment variables. You can also hardcode secrets,
# although such is generally not recommended and you have to
# remember to add this file to your .gitignore.
import Config

# Allow any secret to be provided via a file (`<NAME>_FILE`, e.g. Docker secrets / systemd
# LoadCredential) instead of a plain env var. See bonfire-app#1663.
alias Bonfire.Common.EnvSecrets

IO.puts("Preparing runtime config...")

System.get_env("MIX_QUIET") || IO.puts("🔥 Welcome to Bonfire!")

yes? = ~w(true yes 1)
no? = ~w(false no none 0)

# flavour = System.get_env("FLAVOUR", "classic")
host = System.get_env("HOSTNAME", "localhost")
server_port = String.to_integer(System.get_env("SERVER_PORT", "4000"))

# the address the web server listens on, eg. 127.0.0.1 behind a reverse proxy, or :: on hosts with only IPv6. When unset, Bandit and Cowboy listen on all IPv4 addresses.
server_ip =
  case String.trim(System.get_env("SERVER_IP", "")) do
    "" ->
      nil

    ip ->
      case :inet.parse_address(String.to_charlist(ip)) do
        {:ok, address} ->
          address

        {:error, _} ->
          IO.warn("SERVER_IP=#{ip} is not an IP address, listening on all IPv4 addresses instead")
          nil
      end
  end

listen_ip_option = if server_ip, do: [ip: server_ip], else: []

public_port = String.to_integer(System.get_env("PUBLIC_PORT", "4000"))
# the scheme visitors use, so the session cookie is only sent over https when it is
public_scheme = System.get_env("PUBLIC_SCHEME", if(public_port == 443, do: "https", else: "http"))
test_instance? = System.get_env("TEST_INSTANCE") in yes?
federate? = test_instance? or System.get_env("FEDERATE") in yes?

hosts =
  "#{host},#{System.get_env("EXTRA_DOMAINS")}"
  |> String.replace(["`", " "], "")
  |> String.split(",")
  |> Enum.map(&"//#{&1}")

EnvSecrets.env_or_file("DATABASE_URL") || EnvSecrets.env_or_file("CLOUDRON_POSTGRESQL_URL") ||
  EnvSecrets.env_or_file("POSTGRES_PASSWORD") ||
  EnvSecrets.env_or_file("CLOUDRON_POSTGRESQL_PASSWORD") ||
  System.get_env("MIX_QUIET") || System.get_env("CI") ||
  raise """
  Environment variables for database are missing.
  For example: DATABASE_URL=ecto://USER:PASS@HOST/DATABASE
  You can also set POSTGRES_PASSWORD (required),
  and POSTGRES_USER (default: postgres) and POSTGRES_HOST (default: localhost)
  """

## load extensions' runtime configs (and behaviours) directly via extension-provided modules
Bonfire.Common.Config.LoadExtensionsConfig.load_configs([Bonfire.RuntimeConfig])
##

# in prod a missing secret always raises (builds only compile, which never evaluates this file); in dev and test a placeholder is accepted under CI or MIX_QUIET
secret_fallback =
  if config_env() == :prod, do: nil, else: System.get_env("MIX_QUIET") || System.get_env("CI")

# EnvSecrets.env_or_file("SECRET_KEY_BASE") || System.get_env("MIX_QUIET") ||
#   System.get_env("CI") ||
secret_key_base =
  EnvSecrets.env_or_file("SECRET_KEY_BASE") || secret_fallback ||
    raise """
    environment variable SECRET_KEY_BASE is missing.
    You can generate one by calling: mix phx.gen.secret
    """

# EnvSecrets.env_or_file("SIGNING_SALT") || System.get_env("MIX_QUIET") || System.get_env("CI") ||
signing_salt =
  EnvSecrets.env_or_file("SIGNING_SALT") || secret_fallback ||
    raise """
    environment variable SIGNING_SALT is missing.
    """

# EnvSecrets.env_or_file("ENCRYPTION_SALT") || System.get_env("MIX_QUIET") ||
#   System.get_env("CI") ||
encryption_salt =
  EnvSecrets.env_or_file("ENCRYPTION_SALT") || secret_fallback ||
    raise """
    environment variable ENCRYPTION_SALT is missing.
    """

cute_gifs_dir = System.get_env("CUTE_GIFS_DIR", "data/uploads/cute-gifs/")

config :bonfire,
  # how many nested replies to show
  thread_default_max_depth: String.to_integer(System.get_env("THREAD_DEPTH", "3")),
  feed_live_update_many_preload_mode: :async_actions,
  host: host,
  default_cache_hours: String.to_integer(System.get_env("BONFIRE_CACHE_HOURS", "3")),
  app_name: System.get_env("APP_NAME", "Bonfire"),
  # set on an image that was only re-tagged to a new stage, which cannot be rebuilt with the version compiled in
  app_version:
    (case System.get_env("BONFIRE_DISPLAY_VERSION") do
       version when version in [nil, ""] -> nil
       version -> version
     end),
  # the image tag the operator follows (eg. `latest-beta`, as set in the Co-op Cloud recipe), for the update notice: see Bonfire.Common.ReleaseCheck.release_stage/0
  release_tag:
    (case System.get_env("APP_VERSION") do
       tag when tag in [nil, ""] -> nil
       tag -> tag
     end),
  ap_base_path: System.get_env("AP_BASE_PATH", "/pub"),
  # github_app_client_id: System.get_env("GITHUB_APP_CLIENT_ID", "Iv1.8d612e6e5a2149c9"),
  github_token: EnvSecrets.env_or_file("GITHUB_TOKEN"),
  show_debug_errors_in_dev: System.get_env("SHOW_DEBUG_IN_DEV"),
  encryption_salt: encryption_salt,
  signing_salt: signing_salt,
  root_path: File.cwd!(),
  cute_gifs: [
    num: length(Path.wildcard(cute_gifs_dir <> "*.gif")),
    dir: cute_gifs_dir
  ]

if System.get_env("ENABLE_STATIC_CACHING") not in yes? do
  config :bonfire_ui_common, Bonfire.UI.Common.StaticGenerator, modularity: :disabled
end

phx_server = System.get_env("PHX_SERVER")
plug_server = System.get_env("PLUG_SERVER")

# Bandit is the default. Cowboy is only available when PLUG_SERVER was also cowboy or cowboy_socket at build time, which compiles it in and sets its options in config.exs. Any other value switches back to Bandit.
want_cowboy? = plug_server in ["cowboy", "cowboy_socket"]
cowboy_compiled? = Code.ensure_loaded?(Plug.Cowboy)

if want_cowboy? and not cowboy_compiled?,
  do: IO.warn("PLUG_SERVER=#{plug_server} but Cowboy wasn't compiled in, using Bandit instead")

use_cowboy? = want_cowboy? and cowboy_compiled?

use_socket_file? = use_cowboy? and plug_server == "cowboy_socket"
socket_file_path = System.get_env("SOCKET_FILE_PATH", "/tmp/bonfire_socket")
phx_compress? = System.get_env("PHX_COMPRESS_HTTP") not in no?

if System.get_env("DISABLE_LOG") in yes? do
  # to suppress non-captured logs in tests (eg. in setup_all)
  config :logger, backends: []
end

http_options =
  cond do
    use_socket_file? ->
      [
        ip: {:local, socket_file_path},
        port: 0,
        compress: phx_compress?,
        transport_options: [
          post_listen_callback: fn _ ->
            File.touch!(socket_file_path)
            File.chmod!(socket_file_path, 0o660)
          end,
          socket_opts: []
        ]
      ]

    use_cowboy? ->
      listen_ip_option ++
        [
          port: server_port,
          compress: phx_compress?
        ]

    true ->
      # for bandit
      listen_ip_option ++
        [
          port: server_port,
          http_options: [
            compress: phx_compress?
          ]
        ] ++
        if(config_env() == :dev,
          do: [http_1_options: [max_requests: 1]],
          else: []
        )
  end

# the Cowboy options from config.exs, which the endpoint config below deep-merges with http_options
if use_cowboy?,
  do:
    config(:bonfire, Bonfire.Web.Endpoint,
      http: Application.get_env(:bonfire, :cowboy_http_options, [])
    )

config :bonfire, Bonfire.Web.Endpoint,
  server:
    phx_server not in no? and
      (config_env() != :test or test_instance? or phx_server in yes?),
  url: [
    host: host,
    port: public_port,
    scheme: public_scheme
  ],
  check_origin: hosts,
  # check_origin: false,
  adapter:
    if(use_cowboy?,
      do: Phoenix.Endpoint.Cowboy2Adapter,
      else: Bandit.PhoenixAdapter
    ),
  http: http_options,
  thousand_island: [transport_ports: [hibernate_after: to_timeout(second: 15)]],
  secret_key_base: secret_key_base,
  live_view: [
    signing_salt: signing_salt,
    # inactivity before a LiveView compresses its memory/state; read HERE (not config.exs) so
    # the env var works in releases; also live-tunable via the instance-tuning knob
    hibernate_after: String.to_integer(System.get_env("LV_HIBERNATE_AFTER", "7000"))
  ]

test_instance_hosts =
  if test_instance? do
    test_instance_hostname = System.get_env("TEST_INSTANCE_HOSTNAME", "localhost")

    test_instance_server_port =
      String.to_integer(System.get_env("TEST_INSTANCE_SERVER_PORT", "4002"))

    # a hostname other than localhost is assumed to be behind a tunnel or proxy on PUBLIC_PORT, unless TEST_INSTANCE_URL_PORT says otherwise (e.g. for a hostsfile name pointing at this machine)
    test_instance_url_port =
      case System.get_env("TEST_INSTANCE_URL_PORT") do
        port when is_binary(port) and port != "" ->
          String.to_integer(port)

        _ ->
          if(test_instance_hostname != "localhost",
            do: public_port,
            else: test_instance_server_port
          )
      end

    config :bonfire, Bonfire.Web.FakeRemoteEndpoint,
      url: [
        host: test_instance_hostname,
        port: test_instance_url_port
      ],
      http: [
        port: test_instance_server_port
      ],
      secret_key_base: secret_key_base

    # the two local instances fetch from each other
    ["#{host}:#{public_port}", "#{test_instance_hostname}:#{test_instance_url_port}"]
  else
    []
  end

# `host:port` entries that outgoing requests may reach even though they resolve to a private or loopback address (requests to those are otherwise refused, to prevent SSRF), e.g. other instances in a local multi-instance setup. Never a whole host, so allowing one local instance doesn't open every other service on that machine.
ssrf_allow_hosts =
  test_instance_hosts ++
    (System.get_env("SSRF_ALLOW_HOSTS", "")
     |> String.split(",", trim: true)
     |> Enum.map(&String.trim/1))

config :faviconic, ssrf_allow_hosts: ssrf_allow_hosts
config :unfurl, ssrf_allow_hosts: ssrf_allow_hosts
config :bonfire_common, ssrf_allow_hosts: ssrf_allow_hosts
config :activity_pub, ssrf_allow_hosts: ssrf_allow_hosts

# HTTP client(s) configuration

finch_conn_opts = [case_sensitive_headers: true]

finch_conn_opts =
  finch_conn_opts ++
    case System.get_env("HTTP_PROXY_URL") do
      nil ->
        []

      uri ->
        uri =
          uri
          |> URI.parse()

        [proxy: {String.to_existing_atom(uri.scheme), uri.host, uri.port, []}]
    end

# Connect (TCP+TLS) timeout for outbound HTTP (federation etc.): without it, connections to dead/blackholed fediverse instances otherwise would hang for Mint's default (~30s), pinning a pool connection + Oban worker each. Healthy servers connect in well under a second, refused connections fail instantly, and deliveries retry via Oban anyway, so failing fast is cheap.
finch_connect_timeout = String.to_integer(System.get_env("FINCH_CONNECT_TIMEOUT", "5000"))

finch_pools = %{
  :default => [
    # Number of connections to maintain in each pool (HTTP1)
    size: String.to_integer(System.get_env("FINCH_POOL_SIZE", "50")),
    # Number of pools to start (increasing is only useful for HTTP2, which we don't use by default)
    count: String.to_integer(System.get_env("FINCH_POOL_COUNT", "1")),
    # 10 min by default
    pool_max_idle_time: String.to_integer(System.get_env("FINCH_POOL_MAX_IDLE_TIME", "600000")),
    conn_opts: [transport_opts: [timeout: finch_connect_timeout]] ++ finch_conn_opts
  ],
  # NOTE pool option shapes: `size:` is a top-level pool option (it was previously nested inside
  # transport_opts where it was silently ignored); Mint options like `case_sensitive_headers`/proxy
  # go in `conn_opts`; only gen_tcp/ssl options (like the connect `timeout`) go in `transport_opts`.
  "https://icons.duckduckgo.com" => [
    size: 8,
    conn_opts: [transport_opts: [timeout: to_timeout(second: 3)]] ++ finch_conn_opts
  ],
  "https://www.google.com/s2/favicons" => [
    size: 8,
    conn_opts: [transport_opts: [timeout: to_timeout(second: 3)]] ++ finch_conn_opts
  ]
}

# config :tesla, adapter: Tesla.Adapter.Hackney
config :bonfire, :finch_pools, finch_pools

if config_env() != :test or federate? do
  config :tesla, :adapter, {Tesla.Adapter.Finch, name: Bonfire.Finch, pools: finch_pools}

  # link unfurling stops reading a page at its size limit (`config :unfurl, max_body_bytes`, 10 MB by default), which `Tesla.Adapter.Finch` cannot do
  config :tesla, Unfurl.Fetcher,
    adapter: {Bonfire.Common.HTTP.CappedFinch, name: Bonfire.Finch, pools: finch_pools}
end

# the most of a response body that our HTTP clients read before giving up (fetching remote posts, link previews, media by URL), in bytes
http_max_body_bytes =
  String.to_integer(System.get_env("HTTP_MAX_BODY_BYTES", "#{10 * 1024 * 1024}"))

config :bonfire_common, :http, max_body_bytes: http_max_body_bytes
config :activity_pub, :http, max_body_bytes: http_max_body_bytes
config :unfurl, max_body_bytes: http_max_body_bytes

oban_notifier =
  case System.get_env("OBAN_NOTIFIER", "postgres") do
    "pg" -> Oban.Notifiers.PG
    "phoenix" -> Oban.Notifiers.Phoenix
    _postgres -> Oban.Notifiers.Postgres
  end

# disable insert notifications?
oban_insert_trigger = System.get_env("OBAN_INSERT_TRIGGER", "true") in ["true", "1", "yes"]

# with insert_trigger enabled, polling is just a safety net for future-scheduled jobs and missed
# notifications — 30s is sufficient and avoids constant background DB queries
oban_stage_interval = System.get_env("OBAN_STAGE_INTERVAL_MS", "30000") |> String.to_integer()

# average ms a producer waits before fetching more jobs after a trigger; jitter applies (0-2x actual)
oban_dispatch_cooldown = System.get_env("OBAN_DISPATCH_COOLDOWN_MS", "5") |> String.to_integer()

# jobs still executing after this many minutes are rescued and may run twice, so set it above your longest job
oban_rescue_after =
  to_timeout(minute: String.to_integer(System.get_env("OBAN_RESCUE_AFTER_MINUTES", "60")))

# finished jobs are kept this many hours, at least 72 (or 74 to be safe): a unique job only stays unique while its row exists, and payment gateways resend a notification for up to 3 days
oban_prune_after =
  to_timeout(hour: max(String.to_integer(System.get_env("OBAN_PRUNE_AFTER_HOURS", "74")), 74))

# Set OBAN_TESTING=inline to run jobs synchronously on insert (useful for e2e tests — makes federation between servers effectively instant so tests don't need to poll and wait).
# Set to "manual" to disable automatic job execution entirely (useful for unit tests).
oban_testing =
  case System.get_env("OBAN_TESTING") do
    "inline" -> [testing: :inline]
    "manual" -> [testing: :manual]
    _ -> []
  end

# which queues each tab of the Federation Status page lists, and which the throughput settings group as federation: a new queue joins a group here, next to its own line below
config :bonfire_common, Bonfire.Common.ObanPresets,
  queue_type_groups: [
    federation: [
      :federator_incoming_mentions,
      :federator_incoming,
      :federator_incoming_follows,
      :federator_incoming_unverified,
      :federator_outgoing,
      :remote_fetcher,
      :remote_media,
      # deleting one's profile, account or some of one's data, shown next to the deliveries it causes
      :deletion
    ],
    import: [:import, :video_transcode, :fetch_open_science]
  ]

config :bonfire, Oban,
  notifier: oban_notifier,
  repo: Bonfire.Common.Repo,
  insert_trigger: oban_insert_trigger,
  stage_interval: oban_stage_interval,
  dispatch_cooldown: oban_dispatch_cooldown,
  queues: [
    federator_incoming_mentions:
      String.to_integer(System.get_env("QUEUE_SIZE_AP_IN_MENTIONS", "3")),
    federator_incoming_follows:
      String.to_integer(System.get_env("QUEUE_SIZE_AP_IN_FOLLOWS", "2")),
    federator_incoming: String.to_integer(System.get_env("QUEUE_SIZE_AP_IN", "3")),
    federator_incoming_unverified:
      String.to_integer(System.get_env("QUEUE_SIZE_AP_IN_UNVERIFIED", "1")),
    federator_outgoing: String.to_integer(System.get_env("QUEUE_SIZE_AP_OUT", "3")),
    remote_fetcher: String.to_integer(System.get_env("QUEUE_SIZE_AP_FETCH", "1")),
    import: String.to_integer(System.get_env("QUEUE_SIZE_IMPORT", "1")),
    deletion: String.to_integer(System.get_env("QUEUE_SIZE_DELETION", "1")),
    database_prune: String.to_integer(System.get_env("QUEUE_SIZE_DB_PRUNE", "1")),
    static_generator: String.to_integer(System.get_env("QUEUE_SIZE_STATIC_GEN", "1")),
    # video_transcode: 1,
    # boost_activities: 1,
    fetch_open_science: String.to_integer(System.get_env("QUEUE_SIZE_OPEN_SCIENCE_FETCH", "1")),
    ghost_webhooks: String.to_integer(System.get_env("QUEUE_SIZE_GHOST_WEBHOOKS", "2")),
    # Stripe's events (Bonfire.Payments.Stripe.Workers.WebhookWorker)
    payments_webhooks: String.to_integer(System.get_env("QUEUE_SIZE_PAYMENTS_WEBHOOKS", "2")),
    # batched Meilisearch indexing flush (Bonfire.Search.Workers.IndexWorker);
    search_index: String.to_integer(System.get_env("QUEUE_SIZE_SEARCH_INDEX", "1")),
    # generic one-off future tasks any extension can schedule
    scheduled: String.to_integer(System.get_env("QUEUE_SIZE_SCHEDULED", "1")),
    # stores the file of a remote attachment on its row (Bonfire.Files.RemoteMediaWorker)
    remote_media: String.to_integer(System.get_env("QUEUE_SIZE_REMOTE_MEDIA", "1"))
  ],
  plugins: [
    # delete job history after `OBAN_PRUNE_AFTER_HOURS` (in seconds here)
    {Oban.Plugins.Pruner, max_age: div(oban_prune_after, 1000)},
    # rescue orphaned jobs
    {Oban.Plugins.Lifeline, rescue_after: oban_rescue_after},
    {Oban.Plugins.Cron,
     crontab:
       [
         {"@daily", ActivityPub.Pruner.PruneDatabaseWorker, max_attempts: 1}
       ] ++
         if Bonfire.Common.Extend.module_enabled?(Bonfire.UI.Common.StaticGenerator) do
           #  generate static pages for guests every X min
           interval = if config_env() == :prod, do: 10, else: 60
           IO.puts("Static pages will be generated and cached every #{interval} minutes.")

           [{"*/#{interval} * * * *", Bonfire.UI.Common.StaticGenerator, max_attempts: 3}]
         else
           IO.puts("Static pages will not be cached")
           []
         end ++
         if Bonfire.Common.Extend.extension_enabled?(:bonfire_open_science) do
           IO.puts("Open science publications will be fetched for all users once an hour.")

           [{"@hourly", Bonfire.OpenScience.APIs}]
         else
           IO.puts("Open science extension is not enabled")
           []
         end ++
         if Bonfire.Common.Extend.extension_enabled?(:bonfire_gatherings) do
           [
             # events that ended long ago leave the search index
             {"@daily", Bonfire.Gatherings.Workers.UnindexEnded, max_attempts: 1},
             # and the day's ended events leave the upcoming events embed
             {"@daily", Bonfire.Gatherings.Workers.BustUpcomingEmbed, max_attempts: 1}
           ]
         else
           []
         end ++
         if Bonfire.Common.Extend.extension_enabled?(:bonfire_social) do
           # restarts the wake-up of the links kept in sync (`Bonfire.Social.Import.SubscriptionsTick`) if its chain was lost
           [{"@daily", Bonfire.Social.Import.SubscriptionsTick, max_attempts: 1}]
         else
           []
         end ++
         if Bonfire.Common.Extend.extension_enabled?(:bonfire_wordpress) do
           # posts gone from an imported WordPress site are hidden, checked as often as `[:bonfire_wordpress, :removal_check_every]` says (a day by default)
           [{"@hourly", Bonfire.WordPress.RemovalCheck, max_attempts: 1}]
         else
           []
         end}
  ]

config :activity_pub, :oban_queues,
  retries: [federator_incoming: 2, federator_outgoing: 3, remote_fetcher: 1]

config :activity_pub, Oban,
  notifier: Oban.Notifiers.PG,
  # to avoid running it twice
  queues: false,
  repo: Bonfire.Common.Repo

if oban_testing != [] do
  config :bonfire, Oban, oban_testing
  config :activity_pub, Oban, oban_testing
end

config :activity_pub, :http,
  user_agent:
    System.get_env(
      "AP_USER_AGENT",
      "#{System.get_env("APP_NAME") || Bonfire.Application.name() || "Bonfire"} federation"
    )

config :activity_pub, ActivityPub.Federator.HTTP.RateLimit,
  scale_ms: String.to_integer(System.get_env("AP_RATELIMIT_PER_MS", "10000")),
  limit: String.to_integer(System.get_env("AP_RATELIMIT_NUM", "20"))

# TODO: delete, nothing reads `config :boltx, Bolt`: bonfire_social_graph configures the graph DB pool itself under `:boltx, Boltx` in its `runtime_config.exs`
# case System.get_env("GRAPH_DB_URL") do
#   nil ->
#     nil
#
#   url ->
#     pool_size =
#       case System.get_env("POOL_SIZE") do
#         pool when is_binary(pool) and pool not in ["", "0"] ->
#           String.to_integer(pool)
#
#         # default to twice the number of CPU cores
#         _ ->
#           System.schedulers_online() * 2
#       end
#
#     # config :bolt_sips, Bolt,
#     #   url: url,
#     #   basic_auth: [username: "memgraph", password: "memgraph"],
#     #   pool_size: pool_size
#
#     config :boltx, Bolt,
#       uri: url,
#       auth: [username: "memgraph", password: "memgraph"],
#       pool_size: pool_size
# end

if (config_env() == :prod or System.get_env("OTEL_ENABLED") in yes?) and
     (System.get_env("OTEL_EXPORTER_OTLP_ENDPOINT") ||
        EnvSecrets.env_or_file("OTEL_LIGHTSTEP_API_KEY") ||
        EnvSecrets.env_or_file("OTEL_HONEYCOMB_API_KEY")) do
  # Enable tracing only when we have a configured endpoint
  config :opentelemetry,
    span_processor: :batch,
    traces_exporter: {:opentelemetry_exporter, %{}}

  config :opentelemetry_exporter,
    otlp_protocol: :http_protobuf

  otel_endpoint = System.get_env("OTEL_EXPORTER_OTLP_ENDPOINT")

  if otel_endpoint do
    IO.puts("NOTE: OTLP (open telemetry) data will be sent to #{otel_endpoint}")

    config :opentelemetry_exporter,
      otlp_endpoint: otel_endpoint
  end

  config :opentelemetry_exporter,
    # You can configure the compression type for exporting traces.
    otlp_compression: :gzip,
    otlp_traces_compression: :gzip

  if EnvSecrets.env_or_file("OTEL_LIGHTSTEP_API_KEY") do
    IO.puts("NOTE: OTLP (open telemetry) data will be sent to lightstep / servicenow.com")

    # Example configuration, for more refer to: https://github.com/open-telemetry/opentelemetry-erlang/tree/main/apps/opentelemetry_exporter#application-environment
    config :opentelemetry_exporter,
      otlp_traces_endpoint: "https://ingest.lightstep.com:443/traces/otlp/v0.9",
      otlp_headers: [
        {"lightstep-access-token", EnvSecrets.env_or_file("OTEL_LIGHTSTEP_API_KEY")}
      ]
  end

  if EnvSecrets.env_or_file("OTEL_HONEYCOMB_API_KEY") do
    IO.puts("NOTE: OTLP (open telemetry) data will be sent to honeycomb.io")

    config :opentelemetry, :processors,
      otel_batch_processor: %{
        exporter: {
          :opentelemetry_exporter,
          %{
            endpoints: [
              {:https, ~c"api.honeycomb.io", 443,
               [
                 verify: :verify_peer,
                 cacertfile: :certifi.cacertfile(),
                 depth: 3,
                 customize_hostname_check: [
                   match_fun: :public_key.pkix_verify_hostname_match_fun(:https)
                 ]
               ]}
            ],
            headers: [
              {"x-honeycomb-team", EnvSecrets.env_or_file!("OTEL_HONEYCOMB_API_KEY")},
              {"x-honeycomb-dataset", System.get_env("OTEL_SERVICE_NAME", "bonfire")}
            ],
            protocol: :grpc
          }
        }
      }
  end
else
  # Ensure OpenTelemetry is properly disabled when no endpoints are configured
  config :opentelemetry,
    modularity: :disabled,
    span_processor: :simple,
    traces_exporter: :none
end

# Error reporting

# the `sentry` dep is only included in dev and prod
if config_env() != :test do
  case System.get_env("SENTRY_DSN", "") do
    "" ->
      config :sentry, modularity: :disabled

    dsn ->
      IO.puts("NOTE: errors will be reported to Sentry.")

      config :sentry,
        dsn: dsn,
        integrations: [
          oban: [
            capture_errors: true,
            should_report_error_callback: &Bonfire.Common.Errors.sentry_report_oban_error?/2,
            cron: [enabled: true]
          ],
          # a telemetry handler that raises is detached until a restart, and its failure log reaches Sentry without the handler's id or stacktrace: this reports it with both
          telemetry: [report_handler_failures: true]
        ]

      if System.get_env("SENTRY_NAME") do
        config :sentry, server_name: System.get_env("SENTRY_NAME")
      end
  end

  config :sentry,
    source_code_exclude_patterns: [
      ~r/\/flavours\//,
      ~r/\/extensions\//,
      ~r/\/deps\//,
      ~r/\/_build\//,
      ~r/\/priv\//,
      ~r/\/test\//
    ]
end

# the `appsignal` dep is only included when an API key is set at build time
if :code.lib_dir(:appsignal) != {:error, :bad_name} do
  case EnvSecrets.env_or_file("APPSIGNAL_PUSH_API_KEY", "") do
    "" ->
      config :appsignal, :config, active: false

    api_key ->
      IO.puts("NOTE: errors and performance metrics will be reported to AppSignal.")

      config :appsignal, :config,
        otp_app: :bonfire,
        name: System.get_env("APPSIGNAL_APP_NAME", "bonfire"),
        push_api_key: api_key,
        env: config_env(),
        active: true
  end
end

config :untangle,
  env: config_env(),
  # level: :error,
  to_io: System.get_env("UNTANGLE_TO_IO") in yes?

# start prod-only config
if config_env() == :prod do
  config :bonfire, Bonfire.Common.Repo,
    # ssl: true,
    # database: System.get_env("POSTGRES_DB", "bonfire"),
    # Note: keep this disabled if using ecto_dev_logger or EctoSparkles.Log instead #
    log: String.to_existing_atom(System.get_env("DB_QUERIES_LOG_LEVEL", "false"))

  # Runtime log level, default quiet (see the compile-time floor + rationale in prod.exs). PROD_LOG_LEVEL=info works without a rebuild; =debug can't (debug calls are compile-time purged). Same naming convention as DEV_LOG_LEVEL / TEST_LOG_LEVEL.
  config :logger, level: String.to_existing_atom(System.get_env("PROD_LOG_LEVEL", "warning"))
end

# end prod only config

# start prod and dev only config
if config_env() != :test do
  # The time in milliseconds (as an integer) to wait for a query call to finish, after which DBConnection gives up and DROPS the connection (default: 15_000)
  db_query_timeout = String.to_integer(System.get_env("DB_QUERY_TIMEOUT", "20000"))

  config :bonfire, Bonfire.Common.Repo,
    # The timeout for establishing new connections (default: 5000)
    connect_timeout: String.to_integer(System.get_env("DB_CONNECT_TIMEOUT", "10000")),
    timeout: db_query_timeout,
    # DBConnection pool tuning - CRITICAL for federation workers under load
    # queue_target: Time a connection checkout request can wait in queue before DBConnection
    # starts to reject new requests. Default is 50ms which is too aggressive for high-concurrency
    # workloads. Setting to 5000ms matches test config and allows patient waiting under load.
    queue_target: String.to_integer(System.get_env("DB_QUEUE_TARGET", "5000")),
    # queue_interval: How often to check if queue_target is being exceeded. Default is 1000ms.
    queue_interval: String.to_integer(System.get_env("DB_QUEUE_INTERVAL", "2000")),
    parameters: [
      # Abort any statement that takes more than the specified amount of time. The timeout is measured from the time a command arrives at the server until it is completed by the server. NOTE: must stay BELOW the client-side `timeout` (DB_QUERY_TIMEOUT) so the server cancels cleanly before DBConnection gives up and drops the connection (a disconnect forces an expensive reconnect exactly when the DB is already struggling). Derived default: client timeout minus a 5s cancel margin, but never below 75% of it — both branches stay strictly below the client value whatever DB_QUERY_TIMEOUT is set to (20s→15s, 60s→55s, 6s→4.5s).
      statement_timeout:
        System.get_env("DB_STATEMENT_TIMEOUT") ||
          to_string(max(db_query_timeout - 5_000, div(db_query_timeout * 3, 4))),
      # idle-in-transaction timeout: terminates any session with an open transaction that has been idle for longer than the specified amount of time. This allows any locks held by that session to be released and the connection slot to be reused. WARNING: this seems to also apply to migrations when running in a release, so needs to be high enough for DB migrations and fixtures to run.
      idle_in_transaction_session_timeout:
        System.get_env("DB_IDLE_TRANSACTION_TIMEOUT", "120000"),
      # JIT compiles query expressions via LLVM when the planner's cost ESTIMATE crosses a threshold — a win for long analytics scans, but a pure per-execution CPU tax (often 100ms+) on complex-but-fast OLTP queries like boundarised feeds/threads, whose 20-join shape inflates estimates. Off per-connection so it applies on any Postgres, including shared/managed ones.
      jit: System.get_env("DB_JIT", "off")
    ]
end

## bonfire_livebook
if Code.ensure_loaded?(Livebook) do
  Livebook.config_runtime()
end

if api_key = EnvSecrets.env_or_file("PIRATE_WEATHER_API_KEY") do
  config :forecastr,
    backend: Forecastr.PirateWeather,
    appid: api_key,
    # minutes to cache
    ttl: to_timeout(minute: 14)
end

if api_key = EnvSecrets.env_or_file("OPEN_WEATHER_MAP_API_KEY") do
  config :forecastr,
    backend: Forecastr.OWM,
    appid: api_key,
    # minutes to cache
    ttl: to_timeout(minute: 14)
end

IO.puts("Runtime config ready")
