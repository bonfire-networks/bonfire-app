# `Bonfire.UI.Common.ProcessCpuDashboardPage`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/profiling/process_cpu_dashboard_page.ex#L1)

LiveDashboard page ranking processes by CPU work done in a window, at `/admin/system/process_cpu`.

The built-in Processes page lists *cumulative* reductions, so a connection alive for hours shows millions whether it is busy now or has been idle all day. This samples twice and ranks by the difference, which is the closest the BEAM gets to a per-process CPU%: there is no such counter, but reductions are the unit of scheduled work.

Sampling happens only while the page is mounted. The window is whatever "Update every" is set to, since `live_table`'s stateful `row_fetcher` carries the previous sample between refreshes.

Message queue length is shown alongside, because reductions alone hide the opposite failure: a process blocked on IO burns almost none while still being slow.

# `annotate`

Turns share of work into a percentage of one core, and pairs it with the aggregate figure.

`percent` is a share of whatever work happened, so it sums to 100 even on an idle VM. `cpu_factor` scales it to the `top`/`htop` convention where 100% is one core fully busy: `normal_utilisation / 100 * cores`. Scaling by raw utilisation instead would divide by the whole machine and leave every row rounding to `0.0%` on a quiet node.

`nil` factor, as the first window, with no earlier scheduler sample, which leaves CPU% `nil` and renders as a dash rather than as a confident zero.

`aggregate_cpu_percents` carries the same measure taken against the sample from when the page was opened. Reading the two columns against each other is the trend: rising means the process is busier now than it has been overall.

# `describe_rows`

Fills in the details shown for each row: only for the rows actually displayed, since `Process.info/2` across every process would undo the point of the page.

# `fetch_processes`

`live_table`'s stateful row fetcher: samples, ranks against the previous sample, and carries the
new one forward.

It re-runs on sort, search and limit changes too, not only on refresh, so a fresh sample would often span milliseconds and the percentages would be noise. Within `1000ms` the last
ranking is reused unchanged.

# `format_percent`

Formats a CPU percentage, keeping small values legible.

100% is one core. On a quiet node everything is genuinely a fraction of a percent, so rounding to
one decimal would turn the whole column into `0.0%` and hide the ordering that is the point.

# `init`

# `rank_by_reductions`

Ranks two `%{key => reductions}` samples by the work done between them.

Keys are pids in practice, but nothing here calls into them, which is what makes this testable without racing real processes.

A process missing from `before` was spawned inside the window, so all of its reductions count. One missing from `now` has died and is dropped. An idle window yields zeroes rather than dividing by
zero.

# `total_cpu_percent`

All CPU in use, in the same unit as the rows: percent of one core.

Stated this way the header is a checksum rather than a second scale — the per-process figures sum
to it, since each is that total apportioned by share of work. `busy × cores`, because "0.7% of ten
cores" and "7% of one core" are the same quantity.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
