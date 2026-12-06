# `Bonfire.UI.Common.OverloadShedPlug`
[🔗](https://github.com/bonfire-networks/bonfire_ui_common/blob/main/lib/plugs/overload_shed_plug.ex#L1)

Sheds traffic when `Bonfire.Common.Overload` reports overload, the class×level shed matrix in one plug.

Plugged in the endpoint right AFTER `mark_process_context` (whose `caller_class` Logger-metadata classification it reuses via a local read) and therefore BEFORE the router, so federation requests are shed before HTTP-signature crypto, which is the point: saving CPU.

Matrix (default traffic ranking hardcoded; the Calm-editable ordering comes with the priority-list knob): at `:hard`, `:ap` requests get `429` + adaptive `Retry-After` (well-behaved fediverse servers re-deliver later, so load gets shaped and activities delayed, not lost, unlike 500s which trigger aggressive retries or permanent drops). Browser/`:api` shedding (fail-whale redirect) is the next cell to fill in.

Every shed is recorded via `Overload.shed/2` (telemetry + log), false positives must be visible. Zero cost when calm: one persistent_term read.

# `call`

# `init`

---

*Consult [api-reference.md](api-reference.md) for complete listing*
