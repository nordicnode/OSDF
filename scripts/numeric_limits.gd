class_name NumericLimits
extends RefCounted
## Prompt 14.10 sole owner: long-run numeric limits and counter overflow.
## Exact-DF check (standing rule): genuine 0.47.05 install files checked
## 2026-12-18 (data/init/*.txt) expose no counter widths, saturation
## behaviour or overflow quirks; those are internal/unobservable. Printed
## spec table ships verbatim as project contract, classic widths remain
## VERIFY behind VRF-14.10-*; nothing claimed classic, PARTIAL while open.
## GDScript int is signed 64-bit; JSON numbers are doubles, so int64
## values beyond 2^53 serialise as strings (encode_i64) exactly.

const FORTRESS_TICKS_PER_YEAR := 403200
const ADVENTURE_TICKS_PER_YEAR := 58060800
const INT32_MAX := 2147483647
const INT64_MAX := 9223372036854775807
const UINT32_MAX := 4294967295
# Arithmetic shown: 2^31/403200 = 5326.10 fortress years (32-bit would NOT
# overflow in reachable fortress play; stated honestly, not the rationale);
# 2^31/58060800 = 36.99 adventure years (reachable) => 64-bit tick required.
const INT32_FORTRESS_YEARS := 5326 # floor(2147483647/403200)
const INT32_ADVENTURE_YEARS := 36 # floor(2147483647/58060800), ~37 by 2^31
const TICK_WIDTH_BITS := 64
const ID_WIDTH_BITS := 32 # allocation space cited 14.16 MAX_ID, fail-closed
const MAX_ID := 2147483647 # cited RngInputIdContract.MAX_ID, never wrap/reuse
const IMMORTAL_RULE := "explicit no-old-age-death flag; never a wrapping timer"
const OPEN_IDS: Array[String] = ["VRF-14.10-classic-tick-width", "VRF-14.10-classic-id-widths", "VRF-14.10-classic-quantity-types", "VRF-14.10-classic-timer-widths", "VRF-14.10-display-cap-vs-true-value", "VRF-14.10-overflow-quirks"]
# Printed type/saturation table (a-C20), one row per named quantity.
# [quantity, type, min, max, limit_behaviour, below_zero, errorlog]
const TYPE_TABLE: Array = [
	["fortress_wealth", "s64", 0, INT64_MAX, "saturate_hold", "floor_0", true],
	["fortress_value", "s64", 0, INT64_MAX, "saturate_hold", "floor_0", true],
	["trade_balance", "s64", -INT64_MAX, INT64_MAX, "saturate_hold", "signed_never_sign_flip", true],
	["coin_stack_count", "u32", 0, UINT32_MAX, "saturate_refuse_addition", "floor_0", true],
	["item_stack_count", "u32", 0, UINT32_MAX, "saturate_refuse_addition", "floor_0", true],
	["experience", "s64", 0, INT64_MAX, "saturate_hold", "floor_0", true],
	["skill_rust_timer", "s32_ticks", 0, INT32_MAX, "saturate_hold", "floor_0_fire_once", false],
	["attributes", "s32", 0, INT32_MAX, "clamp_attribute_cap", "floor_0_unless_signed_row", false],
	["temperature_accumulator", "s32_degrees_u", -INT32_MAX, INT32_MAX, "saturate_hold", "signed_never_invert", true],
	["fluid_amount", "s32_sevenths", 0, INT32_MAX, "saturate_hold", "floor_0", true],
	["growth_accumulator", "s64_ticks", 0, INT64_MAX, "saturate_hold", "floor_0", true],
	["syndrome_severity", "s32", 0, INT32_MAX, "saturate_hold", "floor_0", false],
	["stress", "s64", -INT64_MAX, INT64_MAX, "saturate_hold", "signed_never_sign_flip", true],
	["needs_counter", "s32_ticks", 0, INT32_MAX, "saturate_hold", "floor_0_fire_once", false],
]
# Timers: [name, storage, width_bits]; absolute tick survives mode switch,
# remaining count is mode-independent by construction.
const TIMER_TABLE: Array = [
	["pregnancy", "absolute_tick", 64], ["syndrome_start_peak_end", "absolute_tick", 64],
	["mood", "absolute_tick", 64], ["mandate_deadline", "absolute_tick", 64],
	["caravan_window", "absolute_tick", 64], ["migrant_window", "absolute_tick", 64],
	["memory_decay", "remaining_ticks", 32], ["thought_decay", "remaining_ticks", 32],
	["report_degradation", "absolute_tick", 64], ["culling", "remaining_ticks", 32],
	["autosave", "remaining_ticks", 32],
]
var errorlog_rows: Array[String] = []
var timers: Dictionary = {} # name -> {fire_tick, fired}
static func row_for(q: String) -> Array:
	for r in TYPE_TABLE:
		if str(r[0]) == q: return r
	return []
## Saturating add with pre-checks (no intermediate overflow): returns
## {value, saturated, refused, errorlog}. Unknown quantity refused.
func add(q: String, current: int, delta: int, attribute_cap: int = -1) -> Dictionary:
	var r := row_for(q)
	if r.is_empty():
		errorlog_rows.append("numeric_limits: unknown quantity %s refused (row by correction first)" % q)
		return {"value": current, "saturated": false, "refused": true, "errorlog": true}
	var lo := int(r[2]); var hi := int(r[3])
	if q == "attributes" and attribute_cap >= 0: hi = mini(attribute_cap, INT32_MAX)
	var saturated := false; var refused := false; var value := current
	if delta > 0 and current > hi - delta:
		value = hi; saturated = true
		refused = str(r[4]) == "saturate_refuse_addition"
	elif delta < 0 and current < lo - delta:
		value = lo; saturated = true
	else:
		value = current + delta
	if value < lo: value = lo; saturated = true
	if value > hi: value = hi; saturated = true
	var logged := false
	if saturated and bool(r[6]):
		errorlog_rows.append("numeric_limits: %s saturated at %d (delta %d refused=%s)" % [q, value, delta, str(refused)])
		logged = true
	return {"value": value, "saturated": saturated, "refused": refused, "errorlog": logged}
## Tick advance: monotonic, saturates at INT64_MAX with errorlog, never wraps.
func advance_tick(tick: int, delta: int = 1) -> int:
	if delta <= 0: return tick
	if tick > INT64_MAX - delta:
		errorlog_rows.append("numeric_limits: tick counter saturated at %d" % INT64_MAX)
		return INT64_MAX
	return tick + delta
## ID allocation: fresh or fail-closed -1 + errorlog; deletion frees
## storage never the number (counter only moves forward, cited 14.16).
func next_id(counter: int) -> Dictionary:
	if counter < 1 or counter > MAX_ID:
		errorlog_rows.append("numeric_limits: identifier space exhausted at %d; allocation stopped, never wrapped" % counter)
		return {"id": -1, "next_counter": counter, "errorlog": true}
	return {"id": counter, "next_counter": counter + 1, "errorlog": false}
static func encode_i64(v: int) -> String: return str(v)
static func decode_i64(s: String) -> int: return int(s)
static func format_year(year: int) -> String: return str(year) # no truncation
## Signed wide age; birth before year 1 / older than world displays honestly.
static func age_years(birth_tick: int, now_tick: int, ticks_per_year: int) -> int:
	if ticks_per_year <= 0: return 0
	var diff := now_tick - birth_tick
	return diff / ticks_per_year if diff >= 0 else -((-diff) / ticks_per_year)
func set_timer(name: String, fire_tick: int) -> void:
	timers[name] = {"fire_tick": fire_tick, "fired": false}
## Fire due timers exactly once, in name order; returns fired names.
func advance_timers(now_tick: int) -> Array:
	var out: Array = []
	var names: Array = timers.keys(); names.sort()
	for n in names:
		var t: Dictionary = timers[n]
		if not bool(t["fired"]) and now_tick >= int(t["fire_tick"]):
			t["fired"] = true; timers[n] = t; out.append(n)
	return out
## Synthetic aged world, fixture-forced (Prompt 6.14): counters staged near
## limits, labelled, isolation only, never reachable-play evidence.
static func aged_fixture() -> Dictionary:
	return {"fixture_forced": true, "forcing_route": "Prompt 6.14 fixture isolation",
		"tick": encode_i64(INT64_MAX - 2), "wealth": encode_i64(INT64_MAX - 1),
		"id_counter": MAX_ID, "coin_stack": UINT32_MAX - 1,
		"timers": {"pregnancy": encode_i64(INT64_MAX - 1), "mood": encode_i64(INT64_MAX)}}
func serialize() -> Dictionary:
	var ts := {}
	for n in timers: ts[n] = {"fire_tick": encode_i64(int(timers[n]["fire_tick"])), "fired": bool(timers[n]["fired"])}
	return {"timers": ts, "errorlog_rows": errorlog_rows.duplicate()}
static func deserialize(d: Dictionary):
	var o = load("res://scripts/numeric_limits.gd").new()
	for n in d.get("timers", {}):
		o.timers[n] = {"fire_tick": decode_i64(str(d["timers"][n]["fire_tick"])), "fired": bool(d["timers"][n]["fired"])}
	for e in d.get("errorlog_rows", []): o.errorlog_rows.append(str(e))
	return o
