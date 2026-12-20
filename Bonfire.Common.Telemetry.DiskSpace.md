# `Bonfire.Common.Telemetry.DiskSpace`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/telemetry/disk_space.ex#L1)

Watches the free space of the disks the instance uses, and sets a `{:disk_low, mount}` alarm on OTP's `:alarm_handler` when one has less than its minimum, which `Bonfire.Common.Telemetry.SystemMonitor` reports. The alarm is cleared once the disk has enough space again.

A disk's minimum is the smaller of `min_free_gb` and `min_free_percent` of its size, so a small disk isn't flagged while it still has most of its space, and a big one isn't left to fill to its last few GB. Config (`config :bonfire_common, Bonfire.Common.Telemetry.DiskSpace`):
- `min_free_gb` (10)
- `min_free_percent` (10)
- `paths`: the folders whose disks are watched (`data/uploads` and `/` by default), each resolved to the disk that holds it.

Reads `:disksup.get_disk_info/0` (from `os_mon`), so no database: it keeps working when the database has stalled. Limits: it only sees the disks visible to the app, so a database running in another container or host is watched only if its disk is mounted here too; and it checks on a schedule (see `start/0`), so a disk filling within the interval is caught only at the next check.

# `check`

Sets a `{:disk_low, mount}` alarm for each watched disk under its minimum, and clears the ones set before for disks that have enough space again. Does nothing when `os_mon` isn't running.

# `config`

The settings in use: the config, with the defaults for any not set.

# `low_mounts`

The watched disks under their minimum, as `{mount, available_kib, total_kib}`, from `info` in the shape of `:disksup.get_disk_info/0`.

# `min_free_kib`

A disk's minimum free space in KiB: the smaller of `min_free_gb` and `min_free_percent` of its `total_kib`.

# `mount_of`

The mount point of the disk that holds `path` (expanded from the working directory): the longest one it is under.

# `start`

Checks the watched disks now (once at boot, then every `interval`, 60 minutes by default), from a `:timer` interval, which isn't supervised: started by `Bonfire.Common.Telemetry.setup_system_monitor/0`.

# `watched_mounts`

The mount points of the watched disks, eg. for `SystemMonitor` to ignore alarms about other disks.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
