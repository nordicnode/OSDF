class_name CoreBoundaryRecord
extends RefCounted

## Prompt 1.9 sole owner: core boundary record - inclusive/
## exclusive edges, cliff/gradient, cap/floor, saturation,
## overflow wraparound/truncation/refusal, hysteresis/dead
## band and latch forms. Host Prompt 1.8 cited, not restated;
## neighbours 1.7/1.6 cited, not re-audited. Boundary records
## use the single template owned by Prompt 70.40 (a-N36),
## cited, never redefined; not landed, so rows are labelled
## interim and report PARTIAL naming 70.40. Registers
## 140.25/444.22 cited by label only.
## VERIFY-45.15-1-9-boundary carried un-baked: no classic
## edge inclusion, cliff/gradient, cap/floor, overflow form,
## hysteresis, ownership or exact-at-threshold behaviour is
## claimed. Genuine evidence checked 2026-12-19: init/
## interface text names no hysteresis/saturation/wraparound/
## inclusive/threshold rule. Every ruling below is interim,
## project-chosen, non-classic while that row is open.
##
## Rulings (interim, hazards REPAIRED, labelled non-classic):
## inclusive edge admits the threshold value itself, exclusive
## does not, and exactly-at is asserted separately from near;
## cliff flips outcome between adjacent values, gradient
## changes it by rowed increments, never collapsed; cap stops
## travel at its value with excess retained by the source,
## floor stops downward travel likewise; saturation holds at
## the limit while ongoing excess is discarded; wraparound
## re-enters from the opposite end; truncation drops the
## excess quantity of a one-shot store, amount printed;
## refusal rejects the whole change, prior value untouched;
## hysteresis crosses upward and downward at two different
## printed values, one crossing value refused; latch holds
## until a named release condition, unnamed latch refused.
## Approach-from-below and approach-from-above are a printed
## pair even when they agree. Boundary ownership names the
## single owner of the edge value, counted once. Latched and
## saturated state and hysteresis side survive save/load/
## retire/mode transfer as saved, never re-derived from the
## current value alone. Identical boundary shapes rule
## identically: ruling is a pure function of (class, form).

const TEMPLATE_OWNER := "Prompt 70.40"
const VERIFY_ROW := "VERIFY-45.15-1-9-boundary"
const LABEL := "interim project-chosen non-classic"
const CLASSES := ["count", "level", "capacity", "rate", "coordinate", "duration"]
const FORMS := ["inclusive_edge", "exclusive_edge", "cliff", "gradient",
	"cap", "floor", "saturation", "overflow_wraparound", "truncation",
	"refusal", "hysteresis", "latch"]
const INTERIM_THRESHOLD := 10
const UNITS := {"count": "items", "level": "levels",
	"capacity": "units of capacity", "rate": "per tick",
	"coordinate": "tiles", "duration": "ticks"}
const OWNERS := {"count": "the counted stockpile/container owns the edge value",
	"level": "the levelled subject owns the edge value",
	"capacity": "the container owns the edge value, contents do not",
	"rate": "the producing system owns the edge value",
	"coordinate": "the map tile at the edge owns the edge value",
	"duration": "the timed process owns the edge value"}


static func _impossible(cls: String, form: String) -> bool:
	match cls:
		"coordinate":
			# A coordinate never re-enters from the opposite
			# map edge and is never truncated; its edge forms
			# are cap/floor/refusal.
			return form in ["overflow_wraparound", "truncation"]
		"rate":
			# A derived rate holds no latched state of its own.
			return form == "latch"
		"duration":
			# Elapsed duration never wraps to zero at a limit.
			return form == "overflow_wraparound"
	return false


static func _below(form: String) -> String:
	match form:
		"inclusive_edge", "exclusive_edge":
			return "inside the boundary"
		"cliff":
			return "below outcome holds"
		"gradient":
			return "outcome at rowed increment below threshold"
		"cap", "saturation", "truncation", "refusal":
			return "value admitted unchanged"
		"floor":
			return "raised to the floor value"
		"overflow_wraparound":
			return "value held as-is inside the range"
		"hysteresis":
			return "below side until the upward crossing value"
		"latch":
			return "unlatched"
	return ""


static func _at(form: String) -> String:
	match form:
		"inclusive_edge":
			return "inside: threshold value itself admitted"
		"exclusive_edge":
			return "outside: threshold value itself not admitted"
		"cliff":
			return "above outcome: flip has occurred at the threshold"
		"gradient":
			return "outcome at the threshold increment, no flip"
		"cap", "saturation", "truncation":
			return "held exactly at the limit, nothing discarded yet"
		"floor":
			return "held exactly at the floor"
		"overflow_wraparound":
			return "held at the top of the range, not yet wrapped"
		"refusal":
			return "admitted: refusal begins strictly above"
		"hysteresis":
			return "inside the dead band: prior side holds, history decides"
		"latch":
			return "latched: threshold reached sets the latch"
	return ""


static func _above(form: String) -> String:
	match form:
		"inclusive_edge", "exclusive_edge":
			return "outside the boundary"
		"cliff":
			return "above outcome holds"
		"gradient":
			return "outcome rises by rowed increments, no flip"
		"cap":
			return "stopped at the cap; excess retained by the source"
		"floor":
			return "value admitted unchanged above the floor"
		"saturation":
			return "held at the limit; ongoing excess discarded"
		"overflow_wraparound":
			return "re-enters from the opposite end of the range"
		"truncation":
			return "stored at the limit; excess quantity dropped, amount printed"
		"refusal":
			return "whole change refused; prior value untouched"
		"hysteresis":
			return "above side once the upward crossing value is reached"
		"latch":
			return "latched, and stays latched on return below"
	return ""


static func _overflow_fate(form: String) -> String:
	match form:
		"cap":
			return "excess retained by source, never silently discarded"
		"saturation":
			return "excess discarded while held, stated"
		"overflow_wraparound":
			return "excess re-enters from the opposite end"
		"truncation":
			return "excess quantity dropped and printed"
		"refusal":
			return "no overflow: whole change rejected"
	return "no overflow, stated"


static func census() -> Array:
	var rows := []
	for cls in CLASSES:
		for form in FORMS:
			var impossible := _impossible(cls, form)
			rows.append({
				"subject_value_class": cls, "boundary_form": form,
				"impossible": impossible,
				"impossible_proof": "combination impossible, proof in owner" if impossible else "reachable, stated",
				"threshold_value": INTERIM_THRESHOLD,
				"threshold_unit": UNITS[cls],
				"below": "none: impossible combination" if impossible else _below(form),
				"exactly_at": "none: impossible combination" if impossible else _at(form),
				"above": "none: impossible combination" if impossible else _above(form),
				"approach_from_below": "crossing upward ruled by the at/above rows",
				"approach_from_above": "returning downward ruled separately; agreement is a ruling, not assumed" if form not in ["hysteresis", "latch"] else "return crosses at the lower printed value (hysteresis) or not at all until release (latch)",
				"boundary_ownership": OWNERS[cls],
				"overflow_fate": _overflow_fate(form),
				"rounding": "ratio edges round down; crossing at first value whose floored ratio reaches threshold" if cls == "rate" else "no rounding, stated",
				"persistence": "latched/saturated state and hysteresis side preserved across save/load/retire/mode transfer, never re-derived from value alone",
				"distinction": "inclusive never merged with exclusive; cliff never merged with gradient; saturation/wraparound/truncation/refusal distinct; exactly-at never merged with near",
				"verify_row": VERIFY_ROW, "template_owner": TEMPLATE_OWNER,
				"label": LABEL,
			})
	return rows


## Probe one boundary at a staged value. opts keys: prior
## (int, for refusal), prior_side ("below"/"above", hysteresis),
## up/down (int crossing values, hysteresis), latched (bool),
## release (bool, latch release condition met),
## release_name (String, latch), overflow_fate (String, cap).
static func probe(cls: String, form: String, threshold: int,
		value: int, opts: Dictionary = {}) -> Dictionary:
	if cls not in CLASSES or form not in FORMS:
		return {"ok": false, "reason": "unrowed boundary form refused"}
	if _impossible(cls, form):
		return {"ok": false, "reason": "impossible combination refused"}
	var out := {"ok": true, "subject_value_class": cls,
		"boundary_form": form, "threshold": threshold, "value": value,
		"label": LABEL, "verify_row": VERIFY_ROW}
	match form:
		"inclusive_edge":
			out["inside"] = value <= threshold
			out["result"] = value
		"exclusive_edge":
			out["inside"] = value < threshold
			out["result"] = value
		"cliff":
			out["outcome"] = "above" if value >= threshold else "below"
			out["result"] = value
		"gradient":
			out["outcome_level"] = value - threshold
			out["result"] = value
		"cap":
			if String(opts.get("overflow_fate", "retained_by_source")) == "":
				return {"ok": false, "reason": "cap requires a named overflow fate"}
			out["result"] = mini(value, threshold)
			out["retained_by_source"] = maxi(0, value - threshold)
			out["discarded"] = 0
		"floor":
			out["result"] = maxi(value, threshold)
			out["discarded"] = 0
		"saturation":
			out["result"] = mini(value, threshold)
			out["discarded"] = maxi(0, value - threshold)
			out["held"] = value >= threshold
		"overflow_wraparound":
			out["result"] = value % (threshold + 1)
			out["wrapped"] = value > threshold
		"truncation":
			out["result"] = mini(value, threshold)
			out["dropped"] = maxi(0, value - threshold)
		"refusal":
			if value > threshold:
				out["refused"] = true
				out["result"] = int(opts.get("prior", 0))
			else:
				out["refused"] = false
				out["result"] = value
		"hysteresis":
			var up := int(opts.get("up", threshold + 2))
			var down := int(opts.get("down", threshold - 2))
			if up <= down:
				return {"ok": false, "reason": "hysteresis requires two different crossing values, up above down"}
			var side := String(opts.get("prior_side", "below"))
			if value >= up:
				side = "above"
			elif value <= down:
				side = "below"
			out["side"] = side
			out["up"] = up
			out["down"] = down
			out["result"] = value
		"latch":
			if String(opts.get("release_name", "")) == "":
				return {"ok": false, "reason": "latch requires a named release condition"}
			var latched := bool(opts.get("latched", false))
			if value >= threshold:
				latched = true
			if bool(opts.get("release", false)):
				latched = false
			out["latched"] = latched
			out["release_name"] = String(opts.get("release_name", ""))
			out["result"] = value
	return out


static func serialize(state: Dictionary) -> Dictionary:
	return state.duplicate(true)


static func deserialize(state: Dictionary) -> Dictionary:
	# History-decided state preserved as saved; forged rows
	# refused by re-running probe validation.
	var form := String(state.get("boundary_form", ""))
	var opts := {}
	for k in ["prior_side", "up", "down", "latched", "release_name"]:
		if state.has(k):
			opts[k] = state[k]
	var r := probe(String(state.get("subject_value_class", "")), form,
		int(state.get("threshold", INTERIM_THRESHOLD)),
		int(state.get("value", 0)), opts)
	if not r["ok"]:
		return r
	# Saved side/latch win over re-derivation from value alone.
	if form == "hysteresis" and state.has("side"):
		r["side"] = String(state["side"])
	if form == "latch" and state.has("latched"):
		r["latched"] = bool(state["latched"])
	return r
