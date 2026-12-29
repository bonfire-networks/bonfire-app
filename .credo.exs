# SPDX-FileCopyrightText: 2025 Bonfire Networks <https://bonfirenetworks.org/contact/>
#
# SPDX-License-Identifier: CC0-1.0

%{
  configs: [
    %{
      name: "default",
      files: %{
        included: [
          "mix.exs",
          "flavours/",
          "lib/",
          "forks/*/mix.exs",
          "forks/*/lib",
          "extensions/*/lib"
        ],
        # regexes only: Credo expands a string like "**/*_test.exs" as a glob from the project root, which walks all of deps, _build and node_modules
        excluded: [~r"/_build/", ~r"/node_modules/", ~r"_test\.exs$"]
      },
      plugins: [],
      requires: [],
      strict: false,
      parse_timeout: 5000,
      color: true
      # checks: [
      #   {Credo.Check.Design.AliasUsage, priority: :low},
      #   # ... other checks omitted for readability ...
      # ]
    },
    # only checks that find likely bugs, over the extensions and their tests too: `just lint-bugs`
    %{
      name: "bugs",
      files: %{
        included: ["lib/", "extensions/*/lib", "extensions/*/test"],
        excluded: [~r"/_build/", ~r"/node_modules/", ~r"/deps/"]
      },
      plugins: [],
      requires: [],
      strict: true,
      parse_timeout: 30_000,
      color: true,
      checks: %{
        enabled: [
          # Mix needs the names of dependencies as atoms, and these two read them from our deps files
          {Credo.Check.Warning.UnsafeToAtom,
           [files: %{excluded: [~r"/mess\.exs$", ~r"/mixer\.ex$"]}]},
          # the functions that do create atoms: fine while compiling (disable the check on that line), to avoid at runtime. By full name and as aliased, as the check doesn't resolve aliases
          {Jump.CredoChecks.ForbiddenFunction,
           [
             files: %{excluded: [~r"/test/", ~r"/mix_tasks/", ~r"/mix/tasks/"]},
             functions:
               for {module, function} <- [
                     {Bonfire.Common.Types, :naughty_to_atom!},
                     {Types, :naughty_to_atom!},
                     {Bonfire.Common.Enums, :naughty_to_atoms!},
                     {Enums, :naughty_to_atoms!}
                   ] do
                 {module, function,
                  "it creates atoms, which are never freed. Use `Types.maybe_to_atom/1` at runtime."}
               end
           ]},
          # `Jump.CredoChecks.VacuousTest` is left out: it reports tests that reach our code through a protocol, a compiled string or `setup`, and the empty ones are found by the next check
          # our shared helpers that assert (the check finds the ones defined in the same file by itself)
          {Jump.CredoChecks.TestHasNoAssertions,
           [
             custom_assertion_functions: ~w(
               assert_action assert_agent assert_binary assert_boolean assert_claim assert_connection_paging assert_cursor assert_cursors assert_datetime assert_decimal assert_display_username assert_economic_event assert_economic_resource assert_email assert_epic_ok assert_eq assert_eventually assert_field assert_file assert_flash assert_flash_kind assert_flash_message assert_float assert_form_field_error assert_form_field_good assert_geolocation assert_has_count assert_has_or assert_has_or_open_browser assert_has_text assert_int assert_intent assert_intents_eq assert_invalid_credential assert_list assert_location assert_maps_eq assert_masto_entity assert_masto_response assert_measure assert_measures_eq assert_non_neg assert_not_found assert_not_logged_in assert_not_permitted assert_object assert_observable_phenomenon assert_observable_phenomenons_eq assert_observable_properties_eq assert_observable_property assert_observation assert_observations_eq assert_old_field_gone assert_optional assert_optional_field assert_page assert_page_info assert_pos assert_process assert_process_specification assert_proposal assert_proposal_full assert_proposals_eq assert_resource_specification assert_size assert_ulid assert_unit assert_units_eq assert_updated_at assert_url assert_username assert_uuid assert_value_calculation
               refute_file refute_has_or refute_has_or_open_browser refute_has_text
               test_oidc_flow test_jwks_and_userinfo_flow inbox_forwarding
             )a
           ]},
          {Jump.CredoChecks.ConditionalAssertion, []}
        ]
      }
    }
  ]
}
