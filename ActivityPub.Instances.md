# `ActivityPub.Instances`
[🔗](https://github.com/bonfire-networks/activity_pub/blob/main/lib/instances/instances.ex#L1)

Instances context.

# `backoff_sec`

How long to leave a failing host alone, given how many seconds it has been failing.

Proportional rather than counted, because `set_unreachable/2` keeps the OLDEST timestamp: elapsed IS the length of the outage, so no separate failure counter is needed to make the wait grow. Capped, since the whole point of still probing is to notice a host coming back.

Answers only "how long between attempts". Whether to give up on a host entirely stays with `reachability_datetime_threshold/0`.

Tuned by `:federation_backoff_grace_sec` (below which a host is not paced at all, so a single failure throttles nothing and the success that normally follows clears the flag first), `:federation_backoff_fraction` (what share of the outage so far to wait) and `:federation_backoff_cap_sec`.

# `dead_probe_cap_sec`

# `dead_probe_due?`

Whether a host we have given up on is due a probe, from when it started failing and when we last tried it.

# `dead_probe_fraction`

# `dead_probe_sec`

How long to leave a host we have given up on before probing it again, given how many seconds it has been failing.

Giving up stops deliveries and fetches, which are the only things that would notice a host coming back, so without a probe a host that failed long enough once stays blocked forever. The probe is the next real delivery or fetch for the host, never a scheduled request. The wait grows with the outage, since the longer a host has been down the more likely it is gone for good.

Tuned by `:federation_dead_probe_fraction` (what share of the outage so far to wait) and `:federation_dead_probe_cap_sec` (the longest wait, which is also the longest a recovered host can go unnoticed).

# `delete_host_cache`

Forgets what we learned about a remote host under `key` (see `get_host_cache/2`). Does nothing when the cache isn't running.

# `failure_snooze_sec`

How long to wait after a delivery to this host just failed, or nil if the host is not known to be failing.

Separate from `pacing_snooze_sec/1` because the two answer different questions. Pacing decides whether to try at all, and stays silent during the grace so that one blip does not throttle a healthy host. This decides how a failure is REPORTED: with a number the caller returns `{:snooze, n}`, which does not spend one of the job's three attempts, and without one it returns an error, which does.

That distinction is what makes the backoff curve reachable. Erroring three times takes about three minutes of Oban's default backoff, so a delivery queued when a host goes down would otherwise die long before the hours-long part of the curve, while one queued an hour later would ride it for days.

Never less than the grace period, since there is no snoozing for zero seconds.

# `filter_reachable`

# `get_host_cache`

What we learned about a remote host under `key` (eg. `:signature_format`, `:discovery`, `:tls_compat`), or nil. Kept in a cache rather than the database, so it is learned again once it expires.

# `get_or_discover_signature_format`

Returns the signature format for a host, running discovery first if needed.

Checks cache first, then runs discovery (WebFinger, nodeinfo, FEP-844e) if the format is unknown and discovery hasn't been attempted recently.
Always returns `:rfc9421` or `:cavage`.

# `handle_successful_contact`

Called after successful contact with a remote host.
Marks the host as reachable.

# `host`

# `pacing_snooze_sec`

Seconds to wait before trying this host again, or nil to try it now.

Without this, Oban's per-job backoff means every queued delivery discovers the same outage for itself, so a host with hundreds of them waiting gets the same herd it just failed under. Here the host's own record decides: `unreachable_since` says how long it has been failing, `updated_at` says when we last tried, and everything else queued for it is put back to sleep.

# `put_host_cache`

Remembers `value` about a remote host under `key` (see `get_host_cache/2`), for the cache's default lifetime unless `opts` set one (`expire:`, in milliseconds, as `Cachex.put/4` takes it). Does nothing when the cache isn't running.

# `reachability_datetime_threshold`

# `reachable?`

# `scrape_nodeinfo`

# `set_consistently_unreachable`

# `set_reachable`

# `set_unreachable`

# `software`

What software a remote host runs, as `%{name:, version:}` with the name lowercased (eg. `%{name: "mbin", version: "1.8.0"}`), or `nil` when its nodeinfo doesn't say or can't be read.

Answered from what any earlier nodeinfo fetch learned (`scrape_nodeinfo/2` remembers it, whatever it was fetched for), else fetched once. A host whose nodeinfo gave nothing is remembered as such for a shorter time (`config :activity_pub, :nodeinfo_unknown_expiry`), so it isn't asked on every call, and one that was briefly down is asked again later.

# `version_supported?`

Whether a server's software, as `software/2` answers it, is in a map of software name to the minimum version, or `:any` for all versions (such as `config :activity_pub, :rfc9421_software`). As in semver, a pre-release comes before its release: a minimum of "1.2.0" leaves out "1.2.0-rc.1", and one of "1.2.0-rc.2" takes that, later ones and "1.2.0". When either isn't semver, they are compared by their numbers, however many ("26.12", "v1.2.3", "1.2.0.4"), then by the pre-release named after them ("4.3.0beta1", "1.2.0_rc1"). One with no version number in it ("develop", a commit) counts only for `:any`.

# `written_off_reason`

Why requests to a host we have given up on are refused: which host, since when, and when it will next be probed.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
