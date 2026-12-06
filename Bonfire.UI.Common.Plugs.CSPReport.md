# `Bonfire.UI.Common.Plugs.CSPReport`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/csp_report.ex#L1)

Receives the Content-Security-Policy violation reports that browsers POST to `path/0`, so the report-only script policy shows what enforcing it would break.

Both report formats are accepted: the older `report-uri` one (`application/csp-report`, a single `{"csp-report": {...}}` with kebab-case keys) and the Reporting API one (`application/reports+json`, an array of `{"type": "csp-violation", "body": {...}}`). Both are normalised to one shape (directive, blocked URL, source file, line, disposition, sample, document URL).

Everything in a report is attacker-controlled: any client can post anything. Strings are cut short and only ever logged (escaped), never rendered or stored.

The reports from browser extensions (`chrome-extension:`, `moz-extension:`, ...) and `about:` pages are dropped, as they say nothing about our pages. `inline` and `eval` are kept: those are the reports that matter. Each new combination of directive, blocked URL and source file is logged once (at warning level) until the dedupe entry expires, so a broken page seen by many visitors does not flood the logs.

The answer is always `204`, except `413` for a body over the cap, which is not processed. A request over the per-IP rate limit is answered `204` and dropped without being read.

This plug is in the endpoint, ahead of `Plug.Parsers` (which would otherwise read and decode a body of up to its own much larger limit before the router runs), and so also ahead of the session, CSRF and auth: a report carries no cookie or token. It reads and decodes the body itself, so the content type does not matter.

Config:
- `config :bonfire_ui_common, :csp_report_max_bytes, 16_384` the body cap
- `config :bonfire_ui_common, :csp_report_dedupe_ms, :timer.hours(1)` how long a logged combination is not logged again
- `config :bonfire, :rate_limit, csp_report: [scale_ms: 60_000, limit: 60]` the per-IP rate limit (as for the other limited routes)

Cost: a request to other paths pays one path comparison. A report pays one rate-limit counter hit, a read of at most the cap, one JSON decode, and one cache lookup per report in it (plus one cache write and one log line when new).

# `normalise`

Turns a decoded report body (either format) into a list of normalised reports, noise dropped.

# `path`

The route reports are posted to.

---

*Consult [api-reference.md](api-reference.md) for complete listing*
