extends RefCounted

## Prompt 2.17: tile boundary forms. Fluid-depth and
## temperature edges, path-cost saturation and
## boundary-tile ownership. Instantiates Prompt 70.40
## boundary template (cited, never redefined);
## registers 140.25/444.22 by label only. Host 2.16
## cited, restated none; neighbours 2.7/2.8/2.15
## cited, not re-audited.
## PARTIAL naming VERIFY-45.16-2-17-boundary: genuine
## 0.47.05 init/interface names only [PATH_COST:
## 1:2:5:25], [TEMPERATURE:YES], world_gen
## TEMPERATURE ranges and swim/temperature binds, no
## fluid-depth flip, freezing/burning threshold,
## cost-cap, overflow, hysteresis or boundary-tile
## ownership rule; all rows interim/project-chosen/
## non-classic, thresholds printed so threshold-1,
## threshold and threshold+1 stage concretely.

const VERIFY_ROW := "VERIFY-45.16-2-17-boundary"
const SURFACES := ["fluid_depth", "temperature",
	"path_cost", "zone_membership"]
const FORMS := ["inclusive_exclusive_flip", "cap",
	"floor", "saturation", "wraparound_exclusion",
	"cliff", "gradient", "boundary_tile_ownership"]
# Interim thresholds, units printed.
const FLUID_MAX := 7 # depth units 0..7
const FLUID_SWIM := 4 # >=4 swimming, inclusive upper
const FLUID_DROWN := 7 # >=7 drowning, inclusive upper
const TEMP_FREEZE := 10000 # degU, cooling latch
const TEMP_THAW := 10050 # degU, heating release
const TEMP_BURN := 11500 # degU, >= burning inclusive
const COST_CAP := 10000 # cost units, at cap traversable
const COST_FLOOR := 1
const REQUIRED_FIELDS := ["id", "surface", "form",
	"subject_class", "applicability", "threshold",
	"unit", "below", "exactly_at", "above",
	"approach_from_below", "approach_from_above",
	"ownership", "overflow_fate", "rounding",
	"persistence", "verify_id", "interim_label",
	"hazard_ruling"]

const APPLICABILITY := {
	"fluid_depth": {
		"inclusive_exclusive_flip": "applicable: swim at 4 and drown at 7 belong to upper behaviour",
		"cap": "applicable: maximum depth 7",
		"floor": "applicable: minimum depth 0, dry",
		"saturation": "applicable: inflow past 7 saturates, excess spills named",
		"wraparound_exclusion": "applicable: depth never wraps to dry",
		"cliff": "applicable: wading to swimming is a cliff at 4",
		"gradient": "impossible: integer depth steps, no fractional gradient rowed",
		"boundary_tile_ownership": "applicable: fluid tile owned by its region row"},
	"temperature": {
		"inclusive_exclusive_flip": "applicable: burning at 11500 degU belongs to upper behaviour",
		"cap": "impossible: no temperature cap rowed",
		"floor": "impossible: no temperature floor rowed",
		"saturation": "impossible: no cap to saturate at",
		"wraparound_exclusion": "applicable: temperature never wraps hot to cold",
		"cliff": "applicable: freezing latch is a cliff, hysteresis pair printed",
		"gradient": "applicable: heating toward burning is a gradient below the cliff",
		"boundary_tile_ownership": "impossible: temperature owns no tile"},
	"path_cost": {
		"inclusive_exclusive_flip": "applicable: cost exactly at cap remains traversable",
		"cap": "applicable: cap 10000 cost units",
		"floor": "applicable: minimum entered-tile cost 1",
		"saturation": "applicable: excess cost saturates at cap, discarded quantity named",
		"wraparound_exclusion": "applicable: cost never wraps cheap or negative",
		"cliff": "impossible: cost changes stepwise by modifier, no cliff rowed",
		"gradient": "applicable: percentage modifiers scale cost, rounding printed",
		"boundary_tile_ownership": "impossible: cost owns no tile"},
	"zone_membership": {
		"inclusive_exclusive_flip": "impossible: membership is not a threshold flip",
		"cap": "impossible: no membership cap rowed",
		"floor": "impossible: no membership floor rowed",
		"saturation": "impossible: nothing saturates",
		"wraparound_exclusion": "impossible: no numeric overflow surface",
		"cliff": "impossible: membership is binary, no cliff value",
		"gradient": "impossible: no partial membership rowed",
		"boundary_tile_ownership": "applicable: exactly one owner or explicit none"},
}

const THRESHOLDS := {
	"fluid_depth": [7, "depth units 0..7"],
	"temperature": [10000, "degU freeze latch, thaw 10050, burn 11500"],
	"path_cost": [10000, "cost units, floor 1"],
	"zone_membership": [0, "zone id, lowest wins"],
}


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for form in FORMS:
			var app := String(APPLICABILITY[surface][form])
			var is_imp := app.begins_with("impossible")
			if is_imp:
				impossible += 1
			rows.append({
				"id": surface + "/" + form,
				"surface": surface, "form": form,
				"subject_class": "tile value",
				"applicability": app,
				"threshold": str(THRESHOLDS[surface][0]),
				"unit": String(THRESHOLDS[surface][1]),
				"below": "refused: " + app if is_imp else "behaviour below threshold as rowed per surface",
				"exactly_at": "refused: " + app if is_imp else "exact-at-threshold state rowed, never merged with near",
				"above": "refused: " + app if is_imp else "behaviour above threshold as rowed per surface",
				"approach_from_below": "filling/heating/rising approach state rowed",
				"approach_from_above": "draining/cooling/falling approach state rowed; hysteresis pair printed where latched",
				"ownership": "single owner: region for fluid, lowest zone id for membership, none stated where no owner",
				"overflow_fate": "saturate with excess named; no wraparound, no silent truncation" if form in ["cap", "saturation", "wraparound_exclusion"] and not is_imp else "no overflow on this row",
				"rounding": "percentage cost modifiers truncate toward zero before cap" if surface == "path_cost" else "no rounding on this row",
				"persistence": "save/load/retire/mode-transfer preserve value and latch verbatim, no re-flip on load",
				"verify_id": VERIFY_ROW,
				"interim_label": "interim project-chosen non-classic",
				"hazard_ruling": "repaired interim: flips at unrowed values, cost wraparound past cap, boundary tile owned by both or neither all refused"})
	return {"rows": rows, "impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		for f in REQUIRED_FIELDS:
			if not row.has(f) or String(row[f]) == "":
				errors.append("missing " + f + " " + row["id"])
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		if row["verify_id"] != VERIFY_ROW:
			errors.append("verify " + row["id"])
	if c["rows"].size() != SURFACES.size() * FORMS.size():
		errors.append("row count")
	var forms_ok := {}
	for row in c["rows"]:
		if not String(row["applicability"]).begins_with("impossible"):
			forms_ok[row["form"]] = true
	for form in FORMS:
		if not forms_ok.has(form):
			errors.append("form never applicable " + form)
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": c["rows"].size(),
		"impossible": c["impossible"]}


# Fluid: 0 dry, 1..3 wading, 4..6 swimming, 7
# drowning. Threshold depth belongs to upper
# behaviour; filling and draining to the same depth
# give the same state, no hysteresis.
static func fluid_state(depth: int) -> Dictionary:
	if depth < 0 or depth > FLUID_MAX:
		return {"ok": false,
			"error": "depth outside 0..7 refused, never wrapped"}
	var state := "dry"
	if depth >= FLUID_DROWN:
		state = "drowning"
	elif depth >= FLUID_SWIM:
		state = "swimming"
	elif depth >= 1:
		state = "wading"
	return {"ok": true, "depth": depth, "state": state,
		"hysteresis": "none"}


# Inflow saturates at 7; excess spills, named, never
# wraps to dry. Drainage floors at 0, deficit named.
static func add_fluid(depth: int,
		delta: int) -> Dictionary:
	if depth < 0 or depth > FLUID_MAX:
		return {"ok": false, "error": "unrowed depth"}
	var raw := depth + delta
	var clamped := clampi(raw, 0, FLUID_MAX)
	return {"ok": true, "depth": clamped,
		"spilled": maxi(raw - FLUID_MAX, 0),
		"deficit": maxi(-raw, 0),
		"saturated": raw != clamped}


# Temperature: freezing is a latch with printed
# hysteresis pair. Cooling to <=10000 freezes;
# heating releases only at >=10050. Inside the dead
# band the latched state stands, so exact-at states
# differ by approach and the latch is persisted.
# Burning is a cliff at >=11500, approach-independent.
static func temp_state(temp: int, approach: String,
		latched_frozen: bool) -> Dictionary:
	if approach not in ["heating", "cooling", "held"]:
		return {"ok": false, "error": "unrowed approach"}
	var frozen := latched_frozen
	if approach == "cooling" and temp <= TEMP_FREEZE:
		frozen = true
	elif approach == "heating" and temp >= TEMP_THAW:
		frozen = false
	elif approach == "held" and temp <= TEMP_FREEZE:
		frozen = true
	return {"ok": true, "temp": temp, "frozen": frozen,
		"burning": temp >= TEMP_BURN,
		"dead_band": [TEMP_FREEZE + 1, TEMP_THAW - 1]}


# Path cost: percentage modifier truncates toward
# zero, then saturates at cap with discarded excess
# named; floor 1; never wraps cheap or negative.
# Cost exactly at cap remains traversable.
static func apply_cost(base: int,
		percent: int) -> Dictionary:
	if base < 0 or percent < 0:
		return {"ok": false,
			"error": "negative cost input refused, never wrapped"}
	var scaled := int(base * percent / 100)
	var capped := mini(scaled, COST_CAP)
	return {"ok": true,
		"cost": maxi(capped, COST_FLOOR),
		"discarded": maxi(scaled - COST_CAP, 0),
		"saturated": scaled > COST_CAP,
		"traversable": true}


static func route_traversable(cost: int) -> Dictionary:
	if cost < 0:
		return {"ok": false,
			"error": "negative cost refused, wraparound excluded"}
	return {"ok": true, "traversable": cost <= COST_CAP,
		"at_cap": cost == COST_CAP}


# Boundary tile: exactly one owner, lowest zone id
# among claimants, counted once; no claimant is
# explicit none, never both-by-default or neither
# silently.
static func zone_owner(claimants: Array) -> Dictionary:
	var seen := {}
	for z in claimants:
		if int(z) <= 0:
			return {"ok": false, "error": "unrowed zone id"}
		seen[int(z)] = true
	if seen.is_empty():
		return {"ok": true, "owner": 0,
			"owner_text": "none", "counted": 0}
	var ids := seen.keys()
	ids.sort()
	return {"ok": true, "owner": int(ids[0]),
		"owner_text": "zone " + str(ids[0]),
		"counted": 1, "claimants": ids}


static func surface_text(kind: String,
		value: int) -> Dictionary:
	match kind:
		"fluid":
			var f := fluid_state(value)
			if not bool(f["ok"]):
				return f
			return {"ok": true,
				"look": "fluid depth %d: %s" % [value, f["state"]]}
		"cost":
			var r := route_traversable(value)
			if not bool(r["ok"]):
				return r
			return {"ok": true, "look": "path cost %d: %s" % [
				value, "traversable" if r["traversable"]
					else "refused over cap"]}
	return {"ok": false, "error": "unrowed surface"}


static func serialize(state: Dictionary) -> Dictionary:
	return {"depth": state["depth"], "temp": state["temp"],
		"frozen": state["frozen"], "cost": state["cost"],
		"owner": state["owner"]}


static func deserialize(data: Dictionary) -> Dictionary:
	var depth := int(data.get("depth", -1))
	var temp := int(data.get("temp", -1))
	var cost := int(data.get("cost", -1))
	var owner := int(data.get("owner", -1))
	if depth < 0 or depth > FLUID_MAX:
		return {"ok": false,
			"error": "forged depth outside 0..7, wraparound refused"}
	if cost < COST_FLOOR or cost > COST_CAP:
		return {"ok": false,
			"error": "forged cost outside floor..cap"}
	if owner < 0:
		return {"ok": false, "error": "forged owner"}
	# Latch verbatim: a frozen tile inside the dead
	# band stays frozen on load, never re-flipped.
	return {"ok": true, "state": {"depth": depth,
		"temp": temp, "frozen": bool(data.get("frozen", false)),
		"cost": cost, "owner": owner}}
