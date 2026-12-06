# `Bonfire.Common.Testing`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/mix/testing.ex#L1)

# `configure_start_test`

# `count_queries`

Runs a function and counts the database queries it made, returning `{result, count}`.

For a test that has to pin work as batched: assert the count stays the same as the number of
records grows, and an N+1 reintroduced later fails the test rather than only showing up as
slowness in production.

Counts the queries made in the calling process and in the processes it started with `Task` (those whose `$callers` include the calling process), since work the function hands to a `Task.async` is still work it caused. Queries from any other process, such as a LiveView or another test running alongside, are not counted, since telemetry handlers are global. Pass `include_tasks: false` to count the calling process only.

    {targets, queries} = count_queries(fn -> FanOut.targets(recipients, activity) end)
    assert queries == 2

    {_, own_queries} = count_queries(fn -> run() end, include_tasks: false)

# `with_extension_disabled`

Runs a function with an extension (OTP app) disabled at instance level, as `Process.put([otp_app, :modularity], :disabled)` does in the calling process, and restores it afterwards, also if the function raises.

The process's cached modularity value for that extension is cleared before and after: it is cached per process, so a value computed earlier in the test would win over the `Process.put`, and the disabled value would outlive the call.

Only the calling process sees the extension as disabled, but whatever the function triggers in shared caches (the behaviour registry, the module maps) is built while it is disabled. That is the point: a test for a lookup that must not stay stale after the extension is enabled again.

    with_extension_disabled(:bonfire_poll, fn -> Extend.module_enabled?(Bonfire.Poll.Questions) end)
    # => false

---

*Consult [api-reference.md](api-reference.md) for complete listing*
