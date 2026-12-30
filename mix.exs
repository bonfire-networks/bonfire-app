Code.eval_file("lib/mix/mess.exs")
Code.eval_file("lib/mix/mixer.ex")

defmodule Bonfire.Umbrella.MixProject do
  use Mix.Project
  alias Bonfire.Mixer

  base_flavour = "ember"
  base_flavour_atom = String.to_atom(base_flavour)
  default_flavour = "social"
  flavour = System.get_env("FLAVOUR") || default_flavour
  flavour_atom = String.to_atom(flavour)

  yes? = ~w(true yes 1)
  no? = ~w(false no none 0)

  # we only optionally behave as an umbrella im dev/test env
  use_local_clones? = System.get_env("WITH_CLONES", "1") in yes?
  include_git_deps? = System.get_env("WITH_GIT_DEPS", "1") in yes?
  ext_forks_path = Mixer.forks_path()

  base_flavour_local? = File.exists?("#{ext_forks_path}/#{base_flavour}")
  flavour_local? = File.exists?("#{ext_forks_path}/#{flavour}")

  use_umbrella? =
    Mix.env() == :dev and use_local_clones? and System.get_env("AS_UMBRELLA") == "1"

  @umbrella_path if use_umbrella?, do: ext_forks_path, else: nil

  if use_umbrella?, do: IO.puts("NOTE: Running as umbrella...")

  # including it by default breaks Dockerfile.release but not including it like this breaks CI...
  main_deps =
    if include_git_deps? do
      [
        if(base_flavour_local? and use_local_clones?,
          do:
            {base_flavour_atom,
             path: Path.join(ext_forks_path, base_flavour),
             from_umbrella: use_umbrella?,
             override: true},
          else:
            {base_flavour_atom,
             git: "https://github.com/bonfire-networks/#{base_flavour}", override: true}
        )
      ] ++
        if flavour != base_flavour do
          [
            if(flavour_local? and use_local_clones?,
              do:
                {flavour_atom,
                 path: Path.join(ext_forks_path, flavour),
                 from_umbrella: use_umbrella?,
                 override: true},
              else:
                {flavour_atom,
                 git: "https://github.com/bonfire-networks/#{flavour}", override: true}
            )
          ]
        else
          []
        end
    else
      []
    end

  # |> Mixer.log(label: "main_deps")

  maybe_api_deps =
    if(System.get_env("WITH_API_GRAPHQL") not in no?,
      do: [
        {:absinthe, "~> 1.12"},
        {:absinthe_graphql_ws, "~> 0.3"},
        {:bonfire_api_graphql, git: "https://github.com/bonfire-networks/bonfire_api_graphql"},
        {:absinthe_client, git: "https://github.com/bonfire-networks/absinthe_client"}
        # {:apical, git: "https://github.com/bonfire-networks/apical"}
      ],
      else: []
    )

  # TODO: move to bonfire_files?
  with_vix = System.get_env("WITH_IMAGE_VIX")

  maybe_image_vix =
    if(with_vix && with_vix not in no?,
      do: [
        {:image, "~> 0.62", runtime: true, override: true}
        # {:evision, "~> 0.2", runtime: true, override: true}
      ],
      else: []
    )

  # Bypass needs Ranch 1 and Plug.Cowboy, so its tests only run with TEST_WITH_BYPASS
  # TODO: replace Bypass in tests with Bonfire.Common.TestServer (which runs on Bandit)
  with_bypass? = System.get_env("TEST_WITH_BYPASS") && Mix.env() == :test

  # Bandit is the default web server, Cowboy is only compiled in when PLUG_SERVER is cowboy or cowboy_socket at compile time (see config/config.exs and config/runtime.exs)
  # TODO: move to ember?
  maybe_cowboy =
    if(System.get_env("PLUG_SERVER") in ["cowboy", "cowboy_socket"] or with_bypass?,
      do: [
        {:plug_cowboy, "~> 2.7", override: true},
        {:cowboy, "~> 2.14", override: true}
      ],
      else: []
    ) ++
      if(with_bypass?, do: [{:bypass, "~> 2.1", only: :test}], else: [])

  # TODO: move to ember?
  with_ai? = System.get_env("WITH_AI") not in no?

  maybe_ai_deps =
    if(with_ai?,
      do: [
        {:bumblebee, "~> 0.8"},
        {:axon, "~> 0.9", override: true},
        {:table_rex, "~> 4.1", override: true},
        {:nx, "~> 1.0"},
        {:exla, "~> 1.0"}
        # temp workaround: https://github.com/elixir-nx/nx/issues/1599
        # {:exla, github: "elixir-nx/nx", sparse: "exla", override: true},
        # {:nx, github: "elixir-nx/nx", sparse: "nx", override: true}
      ],
      else: [
        {:axon, "~> 0.9", override: true},
        {:nx, "~> 1.0", override: true},
        {:table_rex, "~> 4.1", override: true}
      ]
      # because used by other deps ^
    )

  with_xmpp = System.get_env("WITH_XMPP")

  maybe_xmpp_deps =
    if(with_xmpp && with_xmpp not in no?,
      do: [
        {:xmpp, "~> 1.11"},
        {:ejabberd, "~> 25.8"},
        {
          :bonfire_xmpp,
          path: "extensions/bonfire_xmpp"
          # git: "https://github.com/bonfire-networks/jungle"
        }
      ],
      else: []
    )

  maybe_appsignal_deps =
    if(System.get_env("APPSIGNAL_PUSH_API_KEY"), do: [{:appsignal_phoenix, "~> 2.7"}], else: [])

  # NOTE: exqlite not working in CI
  maybe_non_ci_deps =
    if(System.get_env("CI") not in yes?,
      do: [
        {
          :archeometer,
          "~> 0.5.0",
          # git: "https://gitlab.com/mayel/archeometer",
          only: [:dev], runtime: false
        },
        {:ex_unit_notifier, "~> 1.0", only: :test}
      ],
      else: []
    )

  # :rustler is needed at compile time to build Rust NIFs from source (rather than using precompiled binaries).
  # It's always available in dev/test, plus in prod when a local NIF build is forced — either all NIFs (RUSTLER_BUILD_ALL, e.g. arm builds) or a subset like `decent` (DECENT_BUILD, the forked PGP NIF) or `svg_sanitizer` (SVG_SANITIZER_BUILD, no precompiled musl binary).
  rustler_force_build? =
    System.get_env("RUSTLER_BUILD_ALL") in yes? or System.get_env("DECENT_BUILD") in yes? or
      System.get_env("SVG_SANITIZER_BUILD") in yes?

  rustler_envs = if(rustler_force_build?, do: [:prod, :dev, :test], else: [:dev, :test])

  ranch_req =
    if with_bypass? do
      # must be compatible with Bypass
      "~> 1.8"
    else
      "~> 2.2"
    end

  extra_deps =
    main_deps ++
      maybe_api_deps ++
      maybe_image_vix ++
      maybe_cowboy ++
      maybe_ai_deps ++
      maybe_xmpp_deps ++
      maybe_non_ci_deps ++
      maybe_appsignal_deps ++
      [
        # TODO: move most of these deps to ember or elsewhere?
        {
          :mess,
          # path: "forks/mess",
          git: "https://github.com/bonfire-networks/mess", only: [:dev, :test], override: true
        },
        {:jungle,
         git: "https://github.com/bonfire-networks/jungle", only: [:dev, :test], override: true},
        # {:ex_aws, git: "https://github.com/bonfire-networks/ex_aws", override: true},

        {:ranch, ranch_req, override: true},
        #  to override boruta
        {:nebulex, "~> 3.1", override: true},
        # Nebulex.Adapters.Replicated for boruta
        {:nebulex_distributed, "~> 3.0", override: true},

        # compilation
        # {:tria, github: "hissssst/tria"},

        ## password hashing - builtin vs nif
        {:pbkdf2_elixir, "~> 2.0", only: [:dev, :test]},

        # stateful Stripe server inside the BEAM, for bonfire_payments_stripe's tests
        {:paper_tiger, "~> 1.6", only: :test},
        {:argon2_elixir, "~> 4.0", only: [:prod]},

        ## SVG sanitising (a precompiled Linux NIF around Cloudflare's svg-hush): prod only, so dev machines (macOS) never build it. Without it SVG uploads are stored as they are in dev and refused in test and prod (see `Bonfire.Files.MediaEdit.sanitize_svg/0`). To also have it in test, change `only: [:prod]` to `only: [:test, :prod]`.
        {:svg_sanitizer, "~> 0.2", only: [:prod]},

        ## dev conveniences
        {
          :tidewave,
          "~> 0.9",
          # git: "https://github.com/tidewave-ai/tidewave_phoenix/",
          only: :dev
        },
        {:live_debugger, "~> 1.0", only: :dev},
        # component catalogue at /storybook, see `Bonfire.Web.Storybook`
        {:phoenix_storybook, "~> 1.5.0", only: :dev},
        {:phoenix_live_reload, "~> 1.3", only: :dev, targets: [:host], override: true},
        # needed for building forked NIFs locally (e.g. decent with keychain support)
        {:rustler, ">= 0.0.0", only: rustler_envs},
        # {:exsync, git: "https://github.com/falood/exsync", only: :dev},
        # {:mix_unused, "~> 0.4", only: :dev}, # find unused public functions
        {:ex_doc, "~> 0.40.1", runtime: false},
        {:ecto_erd, "~> 0.4", only: :dev},
        {:excellent_migrations, "~> 0.1", only: [:dev, :test], runtime: false},
        # {:ecto_dev_logger, "~> 0.7", only: :dev},
        # flame graphs in live_dashboard
        {
          :flame_on,
          "~> 1.0",
          # git: "https://github.com/DockYard/flame_on",
          only: :dev
        },
        {:pseudo_gettext, git: "https://github.com/tmbb/pseudo_gettext", only: :dev},
        {:periscope, "~> 0.4", only: :dev},
        # {:changelog, "~> 0.1", only: [:dev, :test], runtime: false}, # retrieve changelogs of dependencies
        # changelog generation
        {:versioce, "~> 2.0.0", only: [:dev, :test]},
        # needed for changelog generation
        {:git_cli, "~> 0.3.0", only: :dev},
        # {:recode, "~> 0.4", only: :dev},
        # API client needed for changelog generation
        {:neuron, "~> 5.0", only: [:dev, :test], override: true},
        # note: cannot use only: dev
        # {:phoenix_profiler, "~> 0.2.0"},
        # "~> 0.1.0", path: "forks/one_plus_n_detector",
        # {:one_plus_n_detector, git: "https://github.com/bonfire-networks/one_plus_n_detector", only: :dev},
        {:observer_cli, "~> 2.0", only: [:dev, :test]},
        {:map_diff, "~> 1.3", only: [:dev, :test]},
        {:sbom, "~> 0.8", only: :dev, runtime: false},

        # for extension install + mix tasks that do patching
        {
          :igniter,
          "~> 0.8",
          # path: "forks/igniter",
          # git: "https://github.com/ash-project/igniter",
          # only: [:dev, :test],
          override: true
        },

        # tests
        # {:floki, "~> 0.37.1", only: [:dev, :test]},
        # {:pages, "~> 0.12", only: :test}, # extends Floki for testing
        {
          :phoenix_test,
          "~> 0.7",
          # git: "https://github.com/germsvel/phoenix_test",
          only: :test, runtime: false
        },
        # runs PhoenixTest in a real browser, with a browser and driver of its own (see `just test-ui-browser-install`)
        {:phoenix_test_playwright, "0.20.0-rc.3", only: :test, runtime: false},
        # {:lazy_html, ">= 0.1.0", only: :test},
        {:patch, "~> 0.16.0"},
        {:mock, "~> 0.3", only: :test},
        {:meck, "~> 1.2", only: [:dev, :test], override: true},
        {:mox, "~> 1.0", only: [:dev, :test]},
        # JSON Schema validator, for checking Mastodon API responses against the vendored Mastodon OpenAPI spec in bonfire_api_graphql's `Testing.MastoSchema`
        {:jsv, "~> 0.27", only: [:dev, :test]},
        # a Mastodon API client, for bonfire_federate_activitypub's `Nomad.MastoAPI`, which only tests use so far
        {:hunter, "~> 0.8", only: [:dev, :test]},
        # {:bypass, "~> 2.1", only: :test}, # moved to maybe_cowboy, only with TEST_WITH_BYPASS
        {:ex_machina, "~> 2.7", only: [:dev, :test]},
        {:zest, "~> 0.1.0"},
        {:grumble, "~> 0.1.3", only: [:test], override: true},
        {:mix_test_watch, "~> 1.1", only: :test, runtime: false, override: true},
        {:mix_test_interactive, "~> 6.0", only: :test, runtime: false},
        {:ex_unit_summary, "~> 0.2.0", only: :test},
        {:wallaby, "~> 0.30", runtime: false, only: :test},
        #  for phoenix_live_reload/credo compat with archeometer
        {:file_system, "~> 1.0", override: true},
        {:credo, "~> 1.7.10", only: [:dev, :test], override: true},
        # checks for tests that can't fail, used by `just lint-bugs`
        {:jump_credo_checks, "~> 0.7", only: [:dev, :test], runtime: false},
        # NOTE: not compatible with the credo needed for archeometer
        {:mneme, ">= 0.10.0", only: [:dev, :test]},
        # used in unfurl
        # {:bypass, "~> 2.1", only: :test},
        {:assert_value, ">= 0.0.0", only: [:dev, :test]},
        {:repatch, "~> 1.5", only: :test},

        # Benchmarking utilities
        {:benchee, "~> 1.1", override: true},
        {:benchee_html, "~> 1.0", only: [:dev, :test]},
        # for Telemetry store — in all envs so metrics history can be switched on in prod too,
        # though it stays off there by default (see Bonfire.Common.Telemetry.Storage)
        {:circular_buffer, "~> 1.1"},
        # {:chaperon, "~> 0.3.1", only: [:dev, :test]},

        # logging
        {
          :sentry,
          "~> 14.0",
          # git: "https://github.com/getsentry/sentry-elixir",
          only: [:dev, :prod], override: true
        },

        # list dependencies & licenses
        # {
        #   :licensir,
        #   only: :dev,
        #   runtime: false,
        #   git: "https://github.com/bonfire-networks/licensir",
        #   # path: "./forks/licensir"
        # },

        # security auditing
        # {:mix_audit, "~> 0.1", only: [:dev], runtime: false}
        {:sobelow, "~> 0.15", only: :dev}
      ]

  @mess_opts [
    flavour: flavour_atom,
    config_dir: "config/",
    base_flavour: base_flavour_atom,
    use_local_clones?: use_local_clones?,
    use_umbrella?: use_umbrella?,
    umbrella_root?: use_umbrella?,
    umbrella_path: @umbrella_path
  ]

  deps =
    Mixer.mess_sources(flavour)
    # |> Mixer.log(label: "mess sources", limit: :infinity)
    |> Mess.deps(
      extra_deps,
      @mess_opts
    )

  # |> Mixer.log(label: "top level deps", limit: :infinity)

  extra_release_apps =
    deps
    |> Enum.filter(fn
      {_dep, opts} when is_list(opts) ->
        opts[:runtime] == false and
          (is_nil(opts[:only]) or :prod in List.wrap(opts[:only]))

      {_dep, _, opts} ->
        opts[:runtime] == false and
          (is_nil(opts[:only]) or :prod in List.wrap(opts[:only]))

      _ ->
        false
    end)
    # Mixer.other_flavour_sources()
    |> Mixer.deps_names_list()
    |> Enum.reject(&(&1 in [:bonfire, :ex_doc]))
    # ++ [:phoenix_live_head, :phoenix_live_favicon] # to avoid error with ex_doc being set to :load
    |> Enum.map(&{&1, :load})

  # |> Mixer.log("disabled extensions to still include in release")

  test_federation = [
    "activity_pub",
    "bonfire_federate_"
  ]

  test_backend = [
    "bonfire_",
    "needle",
    # "paginator",
    "ecto_shorts",
    "ecto_sparkles",
    "arrows",
    "linkify",
    "faviconic"
    # NOTE: paper_trail's standalone tests can't run in the umbrella battery
    # "paper_trail"
  ]

  # Which deps' test suites the `ui` leg loads. An extension whose tests are `@moduletag :ui` and
  # whose name is not here runs in neither leg: the backend leg excludes `:ui`, and this list is
  # what the ui leg looks at. That is how `bonfire_community_rules` sat red for four months
  # without anyone hearing about it.
  test_ui = [
    "ember",
    "bonfire_ui_",
    "bonfire_boundaries",
    "bonfire_search",
    "bonfire_geolocate",
    "bonfire_files",
    "bonfire_invite_links",
    "bonfire_notify",
    "bonfire_classify",
    "bonfire_community_rules",
    "bonfire_ghost",
    "bonfire_poll",
    "bonfire_divlab",
    "bonfire_translation"
  ]

  # TODO: put these in ENV or an external writeable config file similar to deps.*
  @config [
    # note that the flavour will automatically be added where the dash appears
    version: "1.2.0-beta.7",
    elixir: ">= #{System.get_env("ELIXIR_VERSION", "1.13.4")}",
    flavour: flavour,
    default_flavour: default_flavour,
    # relative to the bonfire_ui_common dep, see `docs/0`
    logo: "assets/static/images/bonfire-icon.png",
    guides:
      [
        # "docs/introduction.md",
        "README.md",
        "FEDERATION.md"
        # "docs/HACKING.md",
        # "docs/DEPLOY.md",
        # "docs/CHANGELOG.md"
        # "docs/CHANGELOG-autogenerated.md",
      ] ++
        Path.wildcard("docs/*.md") ++
        Path.wildcard("LICENSES/*.md") ++
        Path.wildcard("docs/api/*.md") ++
        Path.wildcard("docs/user_guides/*.md") ++
        Path.wildcard("docs/topics/*.md") ++
        Path.wildcard("docs/building/*.md"),
    deps_prefixes: [
      docs: [
        "bonfire",
        "needle",
        "pride",
        "paginator",
        "ecto_shorts",
        "ecto_sparkles",
        "absinthe_client",
        "activity_pub",
        "http_signatures",
        "arrows",
        "ecto_materialized_path",
        "exto",
        "untangle",
        # "grumble",
        "linkify",
        "verbs",
        "voodoo",
        "entrepot",
        # "waffle",
        "unfurl",
        # "zest",
        "iconify",
        "faviconic",
        "paper_trail",
        "forecastr",
        "libre_translate_ex",
        "emote"
      ],
      test_federation: test_federation,
      test_backend: test_backend,
      test_ui: test_ui,
      test: test_backend ++ test_federation ++ test_ui,
      data: [
        "bonfire_data_",
        "bonfire_data_edges",
        "needle",
        "bonfire_boundaries",
        "bonfire_tag",
        "bonfire_classify",
        "bonfire_geolocate",
        "bonfire_quantify",
        "bonfire_valueflows",
        "bonfire_notify",
        "article_"
      ],
      api: [
        "bonfire_api_graphql",
        "bonfire_me",
        "bonfire_social",
        "bonfire_tag",
        "bonfire_classify",
        "bonfire_geolocate",
        "bonfire_quantify",
        "bonfire_valueflows"
      ],
      required: [
        "bonfire_boundaries",
        "bonfire_social",
        "bonfire_me",
        "bonfire_ecto",
        "bonfire_epics",
        "bonfire_common",
        "bonfire_fail",
        "bonfire_ui_common",
        "bonfire_ui_me",
        "bonfire_ui_social",
        "bonfire_ui_boundaries"
      ],
      localise: ["bonfire"],
      localise_self: [
        # FIXME: should extract to root app, not activity_pub like it's doing (for whatever reason)
        "activity_pub"
      ],
      # only the names in no other group: `Mixer.deps_prefixes(:update)` adds all the others
      update: [
        "ember",
        "social",
        "community",
        "jacobin",
        "coordination",
        "cooperation",
        "upcycle",
        "open_science",
        "federated_archives",
        "boruta",
        "phoenix_gon",
        "ex_confusables"
      ]
    ],
    deps: deps,
    disabled_extensions: extra_release_apps
    # |> Mixer.log(limit: :infinity)
  ]

  @umbrella_apps if use_umbrella?, do: Mess.read_umbrella_names(@mess_opts)

  def config, do: @config

  def deps, do: config()[:deps]

  def project_info do
    [
      name: "Bonfire",
      app: :bonfire,
      version: Mixer.version(config()),
      apps: @umbrella_apps,
      apps_path: @umbrella_path,
      elixir: config()[:elixir],
      elixirc_options: [debug_info: true, docs: true],
      elixirc_paths: Mixer.elixirc_paths(config(), Mix.env()),
      test_paths: Mixer.test_paths(config()),
      # test_deps: Mixer.deps(config(), :test) |> Mixer.log(),
      required_deps: config()[:deps_prefixes][:required],
      # Aggregate of every name across the `deps_prefixes` groups, threaded to runtime (release-safe via `Bonfire.Application.project`, like `required_deps` above) so that `Bonfire.Common.Extend.maybe_extension_loaded!/1` can still recognise an extension by its app name when it isn't compiled into this flavour (an absent extension leaves no other trace). NOT exhaustive: only names that appear in some `deps_prefixes` group are covered.
      known_extension_names: Mixer.deps_prefixes(:update, config()),
      # consolidate_protocols: false, # for Tria
      compilers: Mixer.compilers(Mix.env()),
      listeners: [Phoenix.CodeReloader],
      start_permanent: Mix.env() == :prod,
      aliases: aliases(),
      deps: deps(),
      multirepo_deps: Mixer.deps(config(), :bonfire),
      in_multirepo_fn: &Mixer.in_multirepo?/1,
      multirepo_recompile_fn: &Mixer.deps_recompile/0,
      config_path: "config/config.exs",
      releases: [
        bonfire: [
          runtime_config_path: Mixer.config_path("runtime.exs"),
          # should BEAM files should have their debug information, documentation chunks, and other non-essential metadata?
          strip_beams: false,
          applications:
            [
              bonfire: :permanent
              # if observability fails it shouldn’t take your app down with it - FIXME: getting this in CI: Could not find application :opentelemetry
              # opentelemetry: :temporary
              # opentelemetry_exporter: :temporary,
            ] ++ config()[:disabled_extensions]
        ]
      ],
      sources_url: "https://github.com/bonfire-networks",
      source_url: "https://github.com/bonfire-networks/bonfire-app",
      homepage_url: "https://bonfirenetworks.org",
      preferred_cli_env: ["mneme.test": :test, "mneme.watch": :test]
    ]
  end

  def docs do
    [
      # The first page to display from the docs
      main: "readme",
      output: "docs/exdoc",
      # through the dep rather than the app's `assets` symlink, which a build restored in CI does not have
      logo: Path.join(Mixer.dep_path("bonfire_ui_common"), config()[:logo]),
      source_url_pattern: &Mixer.source_url_pattern/2,
      extras: Mixer.extra_guide_paths(config()),
      source_beam: Mixer.docs_beam_paths(config()),
      # in test env the app and its deps' `test/support` modules compile into the `bonfire` app, which `source_beam` includes, so leave them out (CI builds the docs from the test build)
      filter_modules: fn mod, _metadata ->
        not String.contains?(to_string(mod.module_info(:compile)[:source]), "/test/support/")
      end,
      deps: Mixer.doc_dep_urls(config()),
      assets: %{
        "docs/assets" => "assets",
        "docs/building/assets" => "assets",
        "docs/user_guide/assets" => "assets",
        "docs/topics/assets" => "assets"
      },
      before_closing_body_tag: &docs_before_closing_body_tag/1,
      # Note: first match wins
      groups_for_extras: [
        "Getting Started": [
          "docs/HACKING.md",
          "docs/SETUP.md",
          "docs/DEPLOY.md"
        ],
        "API Reference": Path.wildcard("docs/api/*.md"),
        "Building on Bonfire": Path.wildcard("docs/building/*.md"),
        "User guides": Path.wildcard("docs/user_guides/*.md"),
        Licenses:
          Path.wildcard("LICENSES/*") ++
            Path.wildcard("{extensions,deps,forks}/*/LICENSES/*") ++
            Path.wildcard("{extensions,deps,forks}/*/LICENSE"),
        Concepts:
          Path.wildcard("FEDERATION.md") ++
            Path.wildcard("docs/topics/*.md") ++
            Path.wildcard("{extensions,deps,forks}/*/docs/*.md") ++
            Path.wildcard(
              "{deps,forks,extensions}/{needle,bonfire_boundaries,bonfire_api_graphql,bonfire_mailer}/*.md"
              # "{forks,extensions}/{needle,bonfire_boundaries,bonfire_api_graphql,bonfire_mailer}/*.md"
            ),
        "Data schemas": Path.wildcard("{extensions,deps,forks}/bonfire_data_*/*.md"),
        "UI extensions": Path.wildcard("{extensions,deps,forks}/bonfire_ui_*/*.md"),
        "Bonfire utilities":
          [
            "bonfire_api_graphql",
            "bonfire_boundaries",
            "bonfire_common",
            "bonfire_ecto",
            "bonfire_epics",
            "bonfire_fail",
            "bonfire_files",
            "bonfire_mailer"
          ]
          |> Enum.flat_map(&Path.wildcard("{extensions,deps,forks}/#{&1}/*.md")),
        "Feature extensions": Path.wildcard("{extensions,deps,forks}/bonfire_*/*.md"),
        "Other utilities": Path.wildcard("{extensions,deps,forks}/*/*.md"),
        Dependencies: Path.wildcard("docs/DEPENDENCIES/*.md")
      ],
      groups_for_modules: [
        # "Concepts": Bonfire.Boundaries,
        "Data schemas": ~r/^Bonfire.Data.?/,
        "UI extensions": ~r/^Bonfire.UI.?/,
        "Bonfire utilities": [
          ~r/^Bonfire.API?/,
          ~r/^Bonfire.GraphQL?/,
          ~r/^Bonfire.Web?/,
          ~r/^Bonfire.Boundaries?/,
          ~r/^Bonfire.Common?/,
          ~r/^Bonfire.Ecto?/,
          ~r/^Bonfire.Epics?/,
          ~r/^Bonfire.Fail?/,
          ~r/^Bonfire.Files?/,
          ~r/^Bonfire.Mailer?/,
          ~r/^Needle?/,
          ~r/^Exto?/,
          ~r/^Arrows?/,
          ~r/^AnimalAvatarGenerator?/,
          ~r/^EctoSparkles?/,
          ~r/^Releaser?/,
          ~r/^Voodoo?/,
          ~r/^Untangle?/
        ],
        "Feature extensions": [~r/^Bonfire.?/, ~r/^ValueFlows.?/],
        Federation: [
          ~r/^ActivityPub.?/,
          ~r/^ActivityPub.?/,
          ~r/^Nodeinfo.?/,
          ~r/^NodeinfoWeb.?/
        ],
        Icons: ~r/^Iconify.?/,
        Utilities: ~r/.?/
      ],
      nest_modules_by_prefix: [
        Bonfire.Data,
        # Bonfire.UI,
        Bonfire,
        ActivityPub,
        ActivityPub.Web,
        # ValueFlows,
        Iconify
      ]
    ]
  end

  # ExDoc turns the headings between `tabs-open` and `tabs-close` into tabs, which removes their anchors, so they can't be linked to. This opens the tab named in `?tab=`, eg. `deploy.html?tab=docker-prebuilt-image` (used by bonfirenetworks.org/self-hosting). ExDoc builds the tabs on the same `exdoc:loaded` event, so wait for it to finish.
  defp docs_before_closing_body_tag(:html) do
    """
    <script>
      window.addEventListener("exdoc:loaded", () => setTimeout(() => {
        const wanted = new URLSearchParams(location.search).get("tab");
        if (!wanted) return;
        const slug = (text) => text.trim().toLowerCase().replace(/[^a-z0-9]+/g, "-");
        const tab = [...document.querySelectorAll(".tabset-tab")].find((el) => slug(el.textContent) === wanted);
        if (tab) tab.click();
      }));
    </script>
    """
  end

  defp docs_before_closing_body_tag(_), do: ""

  def project do
    project_info() ++
      [
        docs: docs()
      ]
  end

  def application do
    # Bonfire.MixProject.application()
    [
      mod: {Bonfire.Application, []},
      extra_applications: [:logger, :runtime_tools]
    ]
  end

  def cli do
    [
      default_task: "phx.server"
      # preferred_envs: [docs: :docs]
    ]
  end

  defp aliases do
    [
      # ExDoc's own `docs` task ignores `source_beam:` since ExDoc 0.40, so extensions would get no module pages
      docs: ["bonfire.docs"],
      "hex.setup": ["local.hex --force"],
      "rebar.setup": ["local.rebar --force"],
      hex_setup: [
        "hex.setup",
        "rebar.setup"
      ],
      "bonfire.seeds": [
        # "phil_columns.seed",
      ],
      # functions rather than strings, so the deps are listed once Mix has loaded them (transitive ones included)
      "bonfire.deps.update": [&Bonfire.Mixer.deps_update_task/1],
      "bonfire.deps.clean": [
        "deps.clean " <> Mixer.deps_to_clean(config(), :localise) <> " --build"
      ],
      "bonfire.deps.clean.data": [
        "deps.clean " <> Mixer.deps_to_clean(config(), :data) <> " --build"
      ],
      "bonfire.deps.clean.api": [
        "deps.clean " <> Mixer.deps_to_clean(config(), :api) <> " --build"
      ],
      "bonfire.deps.compile": [&Bonfire.Mixer.deps_compile_task/1],
      # a function, so it runs before anything compiles: the Gettext backend compiles what this gathers
      "bonfire.localise.sync": [&Bonfire.Mixer.sync_localisation_task/1],
      "ecto.seeds": [
        "run priv/repo/seeds.exs"
      ],
      updates: ["deps.get", "bonfire.deps.update"],
      upgrade: ["updates", "ecto.migrate"],
      "ecto.setup": ["ecto.create", "ecto.migrate"],
      # "ecto.migrate": ["bonfire.seeds"],
      "ecto.reset": ["ecto.drop --force", "ecto.setup"],
      "test.with-db": ["ecto.create --quiet", "ecto.migrate --quiet", "test"],
      "format.assets": [
        "format",
        "cmd --cd assets/ yarn format.js",
        "cmd --cd assets/ yarn format.css"
      ],
      "format.all": [
        "format",
        "format.assets"
      ],
      sobelow: ["cmd mix sobelow"]
    ]
  end
end
