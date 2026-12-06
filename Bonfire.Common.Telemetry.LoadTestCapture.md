# `Bonfire.Common.Telemetry.LoadTestCapture`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/telemetry/load_test_capture.ex#L1)

On-demand, in-memory capture of ONLY slow DB queries, slow connection checkouts (pool wait), and slow HTTP requests. 
For load testing without drowning in Bonfire's normal logs.

Nothing is logged: matching events are stored in a bounded ETS ring buffer and are queried afterwards (from a remote console / Tidewave):

    alias Bonfire.Common.Telemetry.LoadTestCapture, as: Cap
    Cap.enable(); Cap.reset()    # before the load test
    # ...run the test...
    Cap.summary()                # pool-wait vs slow-query vs request verdict
    Cap.worst_by_queue(20)       # top pool-wait events  -> pool starvation?
    Cap.worst_by_query(20)       # top slow queries (parameterised SQL + stacktrace)
    Cap.worst_requests(20)       # slowest SERVER-SIDE requests -> server vs harness
    Cap.disable()

Why three dimensions: high `queue_time` means the pool was starved (requests waiting for a connection), high `query_time` means a query itself was slow (bad plan / missing index / lock), and the server-side request duration tells us whether a client-observed stall actually happened on the server at all (vs in the load generator / network path).

It is self-starting (no supervision-tree changes) and removable: it only attaches telemetry handlers while enabled and writes to its own ETS table.

# `child_spec`

Returns a specification to start this module under a supervisor.

See `Supervisor`.

# `disable`

Detach handlers and stop capturing (already-captured data stays queryable).

# `enable`

Attach telemetry handlers and start capturing. Thresholds (ms) are overridable.

# `on_query`

# `on_request`

# `reset`

Clear all captured events.

# `start_link`

# `summary`

At-a-glance verdict: pool-wait vs slow-query vs server-side request time.

# `worst_by_query`

# `worst_by_queue`

# `worst_requests`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
