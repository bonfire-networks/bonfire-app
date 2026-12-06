# `Bonfire.Common.DatesTimes`
[🔗](https://github.com/bonfire-networks/bonfire_common/blob/main/lib/dates_times.ex#L1)

Date/time helpers

# `all_day?`

Whether a span of `wall_time/2` maps is a whole day (or days): it starts at midnight, and has no end or ends at a midnight.

# `available_format_keys`

Returns a list of available format keys for the given locale.

## Examples

    > available_format_keys()
    [:short, :medium, :long, :full]  # Example output

# `available_formats`

Returns a keyword list of available date/time formats for the given locale.

## Examples

    > available_formats()
    [short: "Short", medium: "Medium", long: "Long", full: "Full"]  # Example output

# `chip_parts`

Short calendar-chip parts of a `wall_time/2` map (locale-aware): `%{weekday: "Mon", day: "8", month: "Jun"}`.

# `compare`

Compares two points in time at the resolution of the coarser one, returning `:lt`, `:eq` or `:gt`.

Takes anything `to_date_time/1` accepts (a `DateTime`, a `Date`, an object, a UID/ULID), so a stored object can be compared directly rather than being converted at the call site.

Both sides are truncated to `opts[:precision]` (`:millisecond` by default) first. That default matters: a UID's timestamp carries only MILLISECONDS, so comparing one against a microsecond `DateTime.utc_now/0` otherwise reads as `:lt` whenever the two land in the same millisecond, resulting in a coin flip rather than a real ordering. Pass `precision: :microsecond` to compare exactly.

Returns `nil` if either side can't be read as a date.

## Examples

    iex> compare(~U[2023-07-24 12:00:00.123456Z], ~U[2023-07-24 12:00:00.123999Z])
    :eq

    iex> compare(~U[2023-07-24 12:00:00.123456Z], ~U[2023-07-24 12:00:00.123999Z], precision: :microsecond)
    :lt

    iex> compare(~U[2023-07-25 12:00:00Z], ~U[2023-07-24 12:00:00Z])
    :gt

    iex> compare("not a date", ~U[2023-07-24 12:00:00Z])
    nil

# `date_from_now`

Takes a ULID ID (or an object with one) or a `DateTime` struct, and turns the date into a relative phrase, e.g. `2 days ago`.

## Examples

    > date_from_now(%{id: "01FJ6G6V9E7Y3A6HZ5F2M3K4RY"})
    "25 days ago"  # Example output

    > date_from_now("01FJ6G6V9E7Y3A6HZ5F2M3K4RY")
    "25 days ago"  # Example output

# `date_from_pointer`

Takes an object (or string with an ULID) and converts the ULID ID to a `DateTime` struct.

## Examples

    > date_from_pointer("01FJ6G6V9E7Y3A6HZ5F2M3K4RY")
    %DateTime{year: 2024, month: 7, day: 25, ...}  # Example output

# `day_heading`

A `wall_time/2` map as a day heading in two parts, `{lead, date}` (locale-aware): the lead is Today, Tomorrow or Yesterday (`relative_day/2`), else the weekday; the date leaves out the year when it is this year's. `{"Thursday", "November 19"}`, `{"Today", "Wednesday, November 25"}`, `{"Friday", "September 20, 2030"}`. Nil without a date. A shorter sibling of `format_day/1`.

# `format`

Formats a `DateTime` struct or date into a string using `Cldr.DateTime.to_string/2`.

## Examples

    > format(DateTime.now!("Etc/UTC"))
    "Jul 25, 2024, 11:08:21 AM"

# `format_date`

Formats a `Date` struct or date into a string using `Cldr.Date.to_string/2`.

## Examples

    > format_date(DateTime.now!("Etc/UTC"))
    "Jul 25, 2024"

    iex> format_date("2024-07-25")
    "Jul 25, 2024"

    iex> format_date("2024-7-25")
    "Jul 25, 2024"

    iex> format_date("2024-7")
    "Jul, 2024" # TODO

# `format_day`

The day a `wall_time/2` map falls on, as a heading for the things on that day (locale-aware): `"Friday, September 20, 2030"`.

# `format_duration`

# `format_range`

A concise, human-readable date/time range, from `wall_time/2` maps (moved from the event card, `Bonfire.UI.Social.Activity.EventActivityStreamsLive`).

Collapses redundancy: the date appears once when start and end share a day, and the offset is shown once at the end. Examples:

    "Mon, Jun 8, 2026 · 1:00 PM – 3:00 PM (GMT+2)"   # same day
    "Mon, Jun 8, 2026 · 1:00 PM → Tue, Jun 9, 2026 · 9:00 AM (GMT+2)"  # multi-day
    "Mon, Jun 8, 2026 · 1:00 PM (GMT+2)"             # no end time

# `format_time_range`

The times of a span of `wall_time/2` maps, without its day (for under a heading that gives it, see `format_day/1`): `"8:00 AM – 9:00 AM (GMT)"`, an end on a later day with its date (`"7:00 PM → Sat, Sep 21 · 2:00 AM (GMT)"`), or nil for a whole day (`all_day?/2`), which the caller says as it likes.

# `future?`

Checks if a `DateTime` is in the future relative to the current time.

## Examples

    iex> future?(%Date{year: 3020, month: 7, day: 25})
    true  # Example output

    iex> future?(%Date{year: 2023, month: 7, day: 25})
    false  # Example output

# `generate_ulid`

Generates a ULID based on a `DateTime` or a string representation of a date/time.

## Examples

    > generate_ulid(%Date{year: 2024, month: 7, day: 25})
    "01J3KJZZ00X1EXD6TZYD3PPDR6"  # Example output

    > generate_ulid("2050-01-31")
    "01J3KJZZ00X1EXD6TZYD3PPDR6"  # Example output

# `generate_ulid_if_past`

Generates a ULID based on a `DateTime` or a string representation of a date/time, but only if the date/time is in the past.

## Examples

    > generate_ulid_if_past(%Date{year: 2024, month: 7, day: 25})
    "01J3KJZZ00X1EXD6TZYD3PPDR6"  # Example output

    > generate_ulid_if_past("2024-07-25")
    "01J3KJZZ00X1EXD6TZYD3PPDR6"  # Example output

# `now`

Returns the current UTC `DateTime`.

## Examples

    > now()
    %DateTime{year: 2024, month: 7, day: 25, ...}  # Example output

# `offset_label`

The offset from UTC of a `wall_time/2` map, as `format_range/2` shows it: `"GMT+2"`.

# `past`

Returns a `DateTime` in the past, relative to the current time, by subtracting a specified amount of time.

## Examples

    > past(10, :day)
    %DateTime{year: 2024, month: 7, day: 15, ...}  # Example output

# `past?`

Checks if a `DateTime` is in the past relative to the current time.

## Examples

    iex> past?(%Date{year: 3020, month: 7, day: 25})
    false  # Example output

    iex> past?(%Date{year: 2023, month: 7, day: 24})
    true   # Example output

# `relative_date`

Converts a `DateTime` struct to a relative date string. Uses `Cldr.DateTime` or `Timex` libraries.

## Examples

    > relative_date(DateTime.now!("Etc/UTC"))
    # "now" or "1 second ago" 

# `relative_day`

Today, Tomorrow or Yesterday for a `wall_time/2` map, in its offset; else nil.

# `remove`

Removes a specified amount of time from a `DateTime`.

## Examples

    > remove(%Date{year: 2024, month: 7, day: 25}, 10, :day)
    %DateTime{year: 2024, month: 7, day: 15, ...}  # Example output

# `to_date`

Converts various formats into a `DateTime` struct.

## Examples

    iex> to_date(%Date{year: 2024, month: 7, day: 25})
    %Date{year: 2024, month: 7, day: 25} 

    iex> to_date("2024-07-25")
    %Date{year: 2024, month: 7, day: 25}

    iex> to_date("2024-7-25")
    %Date{year: 2024, month: 7, day: 25}

    iex> to_date(1656115200000)
    %Date{year: 2022, month: 6, day: 25}  

    iex> to_date(%{"day" => 25, "month" => 7, "year" => 2024})
    %Date{year: 2024, month: 7, day: 25}  

# `to_date_time`

Converts various formats into a `DateTime` struct.

## Examples

    > to_date_time(%Date{year: 2024, month: 7, day: 25})
    %DateTime{year: 2024, month: 7, day: 25, ...}  # Example output

    > to_date_time("2024-07-25")
    %DateTime{year: 2024, month: 7, day: 25, ...}  # Example output

    > to_date_time(1656115200000)
    %DateTime{year: 2024, month: 7, day: 25, ...}  # Example output

    > to_date_time(%{"day" => 25, "month" => 7, "year" => 2024})
    %DateTime{year: 2024, month: 7, day: 25, ...}  # Example output

# `to_iso8601`

Converts a date/time value to an ISO8601 string.
Accepts nil, DateTime, Date, integer, string, or struct with id.
Returns nil if conversion fails.

## Examples

    > to_iso8601(DateTime.utc_now())
    "2024-07-25T12:34:56Z"

    iex> to_iso8601(nil)
    nil

    iex> to_iso8601("2024-07-25T12:34:56Z")
    "2024-07-25T12:34:56Z"

# `wall_time`

A moment as the clock reads where it happens: `%{iso: …, local: …, offset: …}`, where `local` is the wall time (kept in a UTC-labelled `DateTime`, so formatting shows it as is) and `offset` the seconds from UTC, as `format_range/2` and `chip_parts/1` take. With no known IANA `timezone` (or no time zone database), the wall time is UTC.

    iex> wall_time(~U[2030-06-01 17:00:00Z], "Europe/Paris").local
    ~U[2030-06-01 19:00:00Z]

    iex> wall_time(~U[2030-06-01 17:00:00Z], nil).offset
    0

---

*Consult [api-reference.md](api-reference.md) for complete listing*
