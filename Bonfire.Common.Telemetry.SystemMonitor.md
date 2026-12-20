# `Bonfire.Common.Telemetry.SystemMonitor`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/telemetry/telemetry_system_monitor.ex#L1)

The handler of OTP's `:alarm_handler`, registered by `Bonfire.Common.Telemetry.setup_system_monitor/0`: each alarm set is logged as a warning and, in prod, emailed to the admins (see `send_alert/2`). Alarms come from `os_mon` (see `config :os_mon` for the thresholds; its `disk_almost_full` only for the disks `Bonfire.Common.Telemetry.DiskSpace` watches), from `Bonfire.Common.Telemetry.DiskSpace` (`disk_low`) and from `Bonfire.Common.Overload`.

# `format_percent`

Formats percent.

# `get_alarms`

The alarms set and not cleared, as `{alarm_id, description}`. Replaces `:alarm_handler.get_alarms/0`, which asks OTP's default handler, gone once this one is in its place (it returns `{:error, :bad_module}` then).

# `handle_alarm`

# `send_alert`

Emails an alert to the instance's admins (`Bonfire.Me.Users.email_admins/3`), at their accounts' addresses. When that isn't possible (no admin with an email address, `Bonfire.Me` not available, or the database failing, eg. on a full disk) it goes to the instance's sender address (`[Bonfire.Mailer, :reply_to]`, from `MAIL_FROM`) instead, which may be a mailbox nobody reads.

Sends in the calling process: `handle_alarm/2` calls it from a task. Returns the addresses emailed.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
