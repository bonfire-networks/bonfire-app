# `Bonfire.UI.Common.Timing`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/profiling/timing.ex#L1)

Macros for instrumenting code blocks with Server-Timing metrics.

When `PAGE_PROFILER_ENABLED` is not set at compile time, the macros compile
to just the block — zero overhead in production.

When enabled, records timing to the process dict via `ServerTimingPlug`.

## Usage

    import Bonfire.UI.Common.Timing

    # Single measurement (overwrites previous value for the same key):
    time_section :my_operation do
      expensive_work()
    end

    # Accumulating measurement (adds to previous value for the same key):
    time_section_accumulate :maybe_component do
      work_called_many_times()
    end

# `time_section`
*macro* 

Instruments a block, recording wall-clock time under `key`. Overwrites any previous value for the same key.

# `time_section_accumulate`
*macro* 

Like `time_section/2`, but accumulates time across multiple calls for the same key.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
