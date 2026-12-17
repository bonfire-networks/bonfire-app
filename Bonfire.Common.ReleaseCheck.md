# `Bonfire.Common.ReleaseCheck`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/release_check.ex#L1)

Finds whether a newer release is out at the stability stage the instance's operator runs, for the update notice in the footer.

Stages, least stable first: alpha, beta, rc, stable. An instance is offered releases at its own stage or a more stable one, and only versions newer than the one it runs. The same tiers decide which `latest-*` Docker tags a release gets (`just release-tags`).

Releases come from the GitHub Releases of the app's `source_url` (in mix.exs) by default. A `source_url` that is not on github.com gives no releases, so no notice. A distribution that shows its own version (`config :bonfire, :flavour_overrides, version: true`) sets `version_check_url:` there too: a plain-text file holding its latest version, compared with the distribution's own version, so its instances only see its own releases.

# `available_update`

The newest version the instance is offered, as a string, or nil when there is none.

A version is offered when it is newer than the running one and its stage is `release_stage/0` or more stable. Nil also when the check is turned off (`config :bonfire_common, Bonfire.Common.ReleaseCheck, enabled: false`, the default in tests), when the releases can't be fetched or parsed, and for a distribution that shows its own version but sets no `version_check_url` (Bonfire's releases are not its releases).

The answer is fetched with `Bonfire.Common.HTTP.get_cached_body/2` and cached for 12 hours, so a call with a cold cache waits for the fetch. GitHub allows 60 unauthenticated requests an hour per IP address, and the cache keeps an instance at about 2 a day.

# `release_stage`

The stability stage the operator runs: `:alpha`, `:beta`, `:rc` or `:stable`.

It comes from the image tag the operator follows, the `release_tag` config (from the `APP_VERSION` env var, which the Co-op Cloud recipe also uses to pick the image): `latest` gives `:stable`, and `latest-rc`, `latest-beta` or `latest-alpha` give that stage. Any other value, such as a pinned version (`1.1.2`) or `latest-unstable`, is ignored. Then the stage is inferred from the running version: a `-rc`, `-beta` or `-alpha` suffix gives that stage, no suffix gives `:stable`.

The inferred stage can be wrong. The `latest-*` tags are cumulative (a stable release is also tagged `latest-beta`), so an operator who follows `latest-beta` while it points at a stable runs a version without a suffix, and is taken to run stable until the next beta. Set `APP_VERSION` to the tag you follow to avoid that. A Docker or bare-metal install that does not set it always gets the inferred stage.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
