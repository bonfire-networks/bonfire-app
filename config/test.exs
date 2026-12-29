import Config

yes? = ~w(true yes 1)
no? = ~w(false no 0)

test_instance? = System.get_env("TEST_INSTANCE") in yes?
federate? = test_instance? or System.get_env("FEDERATE") in yes?

## Import or set test configs for extensions

import_config "activity_pub_test.exs"

config :bonfire,
  # should match limit hardcoded in tests
  default_pagination_limit: 2,
  pagination_hard_max_limit: 20,
  skip_all_boundary_checks: false,
  # so tests still see UI whose backend isn't built yet
  show_unimplemented: true,
  ui: [infinite_scroll: false]

config :bonfire_mailer, Bonfire.Mailer.Swoosh, adapter: Swoosh.Adapters.Test

if System.get_env("DISABLE_IMAGE_CLASSIFIER") in yes? do
  config :image, :classifier, autostart: false
  config :image, :generator, autostart: false
end

config :bonfire_common, Bonfire.Common.AntiSpam, service: Bonfire.Common.AntiSpam.Mock

# Epoch-zero ID cutoffs: tests run NEW-format behaviour by default, like a fresh instance (every generated id sorts after this sentinel). Boot-time auto-recording is skipped in test env; a test covering LEGACY behaviour sets a far-future cutoff instead — see the `Bonfire.Common.Settings.IdCutoffs` moduledoc (and ulid_actor_ids_test.exs for an example).
config :bonfire_common, Bonfire.Common.Settings.IdCutoffs,
  recorded: [
    ulid_actor_ids_since: "00000000000000000000000000",
    media_stored_size_since: "00000000000000000000000000",
    remote_media_presets_since: "00000000000000000000000000"
  ]

# use DB based search in tests by default
config :bonfire_search, adapter: nil

# Tests run as a rolled-out instance: write feed-addressing ON, matching the read side 
config :bonfire_social, Bonfire.Social.Feeds, feed_addressing: true

## Other general test config

log_level = String.to_existing_atom(System.get_env("TEST_LOG_LEVEL", "info"))

truncate =
  case System.get_env("TEST_LOG_TRUNCATE", "2000") do
    "0" -> :infinity
    truncate -> String.to_integer(truncate)
  end

config :logger,
  level: log_level,
  truncate: truncate

config :surface,
  log_level: log_level

config :logger, :console, truncate: truncate

if !test_instance? and System.get_env("CAPTURE_LOG") not in no? and
     System.get_env("UNTANGLE_TO_IO") not in yes? do
  # to suppress non-captured logs in tests (eg. in setup_all)
  config :logger, backends: []
end

if !federate? do
  config :tesla,
    adapter: Tesla.Mock

  # Tests mock made-up hostnames (e.g. `mastodon.local`) that don't resolve, and the SSRF guard refuses names that don't resolve, so pretend every name resolves to a public address. Addresses written as IPs (e.g. `127.0.0.1`) aren't resolved, so they're still checked for real.
  ssrf_test_resolver = fn
    # still a loopback name in tests
    ~c"localhost" = host, family, timeout -> :inet.getaddrs(host, family, timeout)
    _host, :inet, _timeout -> {:ok, [{93, 184, 216, 34}]}
    _host, :inet6, _timeout -> {:error, :nxdomain}
  end

  config :faviconic, :ssrf, resolver: ssrf_test_resolver
  config :unfurl, :ssrf, resolver: ssrf_test_resolver
  config :bonfire_common, :ssrf, resolver: ssrf_test_resolver
  config :activity_pub, :ssrf, resolver: ssrf_test_resolver
end

# Configure Req.Test stubs
if Map.has_key?(Mix.Project.deps_paths(), :bonfire_rss) do
  config :bonfire_rss, :req_options, plug: {Req.Test, Bonfire.RSS}
end

#  enable federation in tests, since we're either using mocks or integration testing with TEST_INSTANCE 
config :activity_pub, :instance, federating: true

oban_mode = if(federate?, do: :inline, else: :manual)
config :bonfire, Oban, testing: oban_mode
config :activity_pub, Oban, testing: oban_mode

config :activity_pub, :disable_cache, test_instance?

if test_instance? do
  config :logger, :console,
    format: "[$level $metadata] $message\n",
    metadata: [:instance, :action]
else
  config :logger, :console,
    format: "[$level $metadata] $message\n",
    metadata: [:action, :pid]
end

config :phoenix_test, :endpoint, Bonfire.Web.Endpoint
# whose `ecto_repos` PhoenixTest.Playwright checks out for a browser test
config :phoenix_test, otp_app: :bonfire
# the whole Chromium, as Playwright's default for headless runs (`chromium-headless-shell`) currently crashes on our pages once signed in
config :playwright, :test, channel: "chromium"

# use Ecto Repo sandbox?
config :bonfire,
  sql_sandbox:
    System.get_env("PHX_SERVER") not in yes? and
      System.get_env("TEST_INSTANCE") not in yes?

config :pbkdf2_elixir, :rounds, 1

if Map.has_key?(Mix.Project.deps_paths(), :argon2_elixir) do
  config :argon2_elixir,
    t_cost: 1,
    m_cost: 8
end

config :mix_test_interactive,
  clear: true

if Map.has_key?(Mix.Project.deps_paths(), :exsync) do
  config :exsync,
    src_monitor: false,
    extra_extensions: [".leex", ".heex", ".js", ".css", ".sface"]
end

{chromedriver_path, _} = System.cmd("sh", ["-c", "command -v chromedriver"])

chromedriver_path =
  (chromedriver_path || "/usr/local/bin/chromedriver")
  |> String.trim()
  |> IO.inspect(label: "chromedriver_path")

config :wallaby,
  otp_app: :bonfire,
  # base_url: Bonfire.Web.Endpoint.url(),
  max_wait_time: to_timeout(second: 6),
  screenshot_on_failure: true,
  chromedriver: [
    # point to your chromedriver path
    path: chromedriver_path,
    # change to false if you want to see the browser in action
    headless: true
  ]

config :phoenix_live_view, debug_heex_annotations: true

# never ALTER SYSTEM the test database (settings would persist in postgresql.auto.conf);
# InstanceTuning unit tests swap in their own mock applier via Config.put
config :bonfire_common, Bonfire.Common.Settings.Calm.InstanceTuning,
  appliers: [
    postgres: Bonfire.Common.Settings.Calm.InstanceTuning.DisabledApplier,
    elixir: Bonfire.Common.Settings.Calm.InstanceTuning.DisabledApplier
  ]

# the app-tree Overload sampler must not tick in tests (real run-queue samples would race the
# per-test sampler instances, which use their own process name + injected samples)
config :bonfire_common, Bonfire.Common.Overload, mode: :off
