class_name DeterminismGate
extends RefCounted

## Prompt 14.20 sole owner: long-span determinism gate + hash inventory.
## Stream assignment 42.6, iteration/tie-break 14.5, seed conversion 32.1,
## fixture staging 6.14, performance scenes 14.13, seeded harness 32.3:
## cited, never restated. Earlier hash legs (Prompt 1: 1000 ticks,
## 14.5: 100800, Prompt 32 worldgen) are early legs, NOT sufficient;
## long-span citations must cite this gate beside them.
##
## EXACT-DF EVIDENCE (standing rule, checked 2026-12-18): no genuine
## 0.47.05 file/capture exposes hash inventories, stream positions or
## determinism internals. Span/caps/inventory are project-chosen,
## non-classic, behind VRF-14.20-hash-inventory (verify-decision,
## deadline before 14.5 implemented -- missed, 14.5 landed first;
## carried, PARTIAL, never pass while open).

const SPAN_TICKS := 403200  # exactly one fortress year, never shortened
const SEASON_TICKS := 100800
const SEED := 14200
const MANIFEST := {"seed": SEED, "mode": "fortress", "span_ticks": SPAN_TICKS,
	"save_load_boundaries": [100800, 201600, 302400, 403200],
	"harness": "Prompt 32.3 seeded harness (cited, not yet implemented)",
	"fixture_route": "Prompt 6.14 fixture contract"}
# Project-chosen test parameters, not classic claims. Never collapsed to one.
const CAP_COMBOS: Array = [
	{"gfx_cap": 50, "fps_cap": 100}, {"gfx_cap": 50, "fps_cap": 50},
	{"gfx_cap": 20, "fps_cap": 100}, {"gfx_cap": 20, "fps_cap": 50}]
const OPEN_IDS: Array[String] = ["VRF-14.20-hash-inventory"]
const PARTIAL_UNTIL: Array = [
	{"leg": "full-year 403200-tick run x4 cap combos", "owner": "32.3",
	 "reason": "seeded harness not yet implemented; tick cost makes 4x year infeasible in gate time"},
	{"leg": "deferral queue live producer order", "owner": "14.6 consumers",
	 "reason": "BudgetDeferral owner exists, live sim wiring pending; order hashed from supplied state"}]

## Single long-span inventory. Other ranges cite it, add range rows only.
const HASH_INVENTORY: Array[String] = [
	"tick/seed/mode/start_year", "tiles (world shape/material/flora/temperature RLE)",
	"designations + priorities (world dg)", "fluids (world ft/fd + fluid/temp queues)",
	"entities (creatures/deceased/items/buildings)", "jobs + work_orders + mandates/petitions",
	"history reachable (legends_entries/visited, justice_knowledge)",
	"RNG stream positions rng_world/creatures/events/names (state+calls)",
	"deferral queues order+aging (supplied BudgetDeferral serialize state)",
	"ID counters (all next_*_id + allocator_counters)", "input_queue + input_history",
	"resources/weather/season/siege/calendar_boundary_state", "zones/burrows/locations/squads/notes/routes"]
## Every exclusion named, reason + negative control. Silent exclusion = defect.
const HASH_EXCLUDED: Array = [
	{"field": "announcements/bottom_announcement_lines/announcement_queue_state/total_announcements_added/announcement_seq",
	 "reason": "retained log exclusion ruled Prompt 12.18, cited not restated",
	 "control": "different retained counts -> identical world hash"},
	{"field": "reports/report flags/degradation counters",
	 "reason": "retained report log, same 12.18 ruling; next_report_id counter stays IN",
	 "control": "appended report -> identical world hash"},
	{"field": "time_controls_state (gfx/fps caps, pause)",
	 "reason": "presentation/cap, non-simulation stream rule 14.5/14.16",
	 "control": "cap change -> identical hash; 4-combo run must agree"},
	{"field": "camera", "reason": "presentation only", "control": "camera move -> identical hash"},
	{"field": "varied_ground_tiles/job_cancel_filter/announcement_routing_overrides/adventure_combat_feed",
	 "reason": "display/filter/feed presentation, no sim outcome",
	 "control": "toggle -> identical hash"}]
const EXCLUDED_KEYS: Array[String] = [
	"announcements", "bottom_announcement_lines", "announcement_queue_state",
	"total_announcements_added", "announcement_seq", "reports",
	"pending_report_flags", "active_report_flags", "last_report_degradation_tick",
	"report_degradation_eval_count", "report_mode_transition_discharged",
	"time_controls_state", "camera", "varied_ground_tiles", "job_cancel_filter",
	"announcement_routing_overrides", "adventure_combat_feed"]

static func _fnv(text: String, h: int) -> int:
	for i in text.length():
		h = ((h ^ text.unicode_at(i)) * 16777619) & 0xFFFFFFFF
	return h

## Canonical form: dict keys sorted, array order preserved (queue order
## matters), floats fixed-format. Deterministic across save/load.
static func canonical(v: Variant) -> String:
	match typeof(v):
		TYPE_DICTIONARY:
			var keys: Array = (v as Dictionary).keys()
			keys.sort_custom(func(a, b): return str(a) < str(b))
			var parts: Array[String] = []
			for k in keys:
				# deserialize adds empty-string defaults (nickname etc):
				# absent == "" semantically, never a divergence.
				if typeof(v[k]) == TYPE_STRING and v[k] == "":
					continue
				parts.append(str(k) + "=" + canonical(v[k]))
			return "{" + ",".join(parts) + "}"
		TYPE_ARRAY:
			var parts: Array[String] = []
			for e in v:
				parts.append(canonical(e))
			return "[" + ",".join(parts) + "]"
		TYPE_FLOAT:
			return "%.6f" % v
		TYPE_PACKED_BYTE_ARRAY, TYPE_PACKED_INT32_ARRAY, TYPE_PACKED_INT64_ARRAY:
			return canonical(Array(v))
		_:
			return str(v)

## World hash over HASH_INVENTORY: compact serialize minus EXCLUDED_KEYS,
## plus explicit RNG positions and supplied deferral state (order+aging).
static func world_hash(sim: Object, deferral_state: Dictionary = {}) -> int:
	var data: Dictionary = sim.call("serialize", true)
	for k in EXCLUDED_KEYS:
		data.erase(k)
	var h: int = 2166136261
	h = _fnv(canonical(data), h)
	for s in ["rng_world", "rng_creatures", "rng_events", "rng_names"]:
		var rng: Object = sim.get(s)
		h = _fnv("%s=%d,%d,%d,%d,%d;" % [s, int(rng.get("s0")), int(rng.get("s1")),
			int(rng.get("s2")), int(rng.get("s3")), int(rng.get("calls"))], h)
	h = _fnv("deferral=" + canonical(deferral_state), h)
	return h

static func gate_record() -> Dictionary:
	return {"manifest": MANIFEST.duplicate(true), "cap_combos": CAP_COMBOS.duplicate(true),
		"inventory": HASH_INVENTORY.duplicate(), "excluded": HASH_EXCLUDED.duplicate(true),
		"partial_until": PARTIAL_UNTIL.duplicate(true), "open_ids": OPEN_IDS.duplicate()}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if SPAN_TICKS != 403200 or SEASON_TICKS * 4 != SPAN_TICKS:
		errs.append("span/season")
	if CAP_COMBOS.size() != 4:
		errs.append("cap combos != 4")
	for row in HASH_EXCLUDED:
		if str(row.get("reason", "")) == "" or str(row.get("control", "")) == "":
			errs.append("exclusion without reason/control: " + str(row.get("field", "")))
	for need in ["RNG stream positions", "deferral queues", "ID counters", "tiles", "jobs", "fluids", "designations"]:
		var found := false
		for row in HASH_INVENTORY:
			if row.contains(need):
				found = true
		if not found:
			errs.append("inventory missing " + need)
	return errs
