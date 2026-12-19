extends RefCounted
## Prompt 19.64 sole owner: food and seed boundary
## forms. Host 19.61 cited, restated none;
## neighbours 19.58/19.55/19.52 cited, not
## re-audited. Template owner 70.40 cited, never
## redefined; registers 140.25/444.22 by label.
## Exact evidence: genuine 0.47.05 d_init.txt
## pins SPECIFIC_SEED_CAP 200 and
## FORTRESS_SEED_CAP 3000. No genuine raw,
## interface or init text pins stockpile-tile or
## container capacity, planting minimum, stack
## cap, freshness or spoilage threshold, and the
## kitchen/stocks surfaces show no capacity,
## saturation or spoilage-cliff marker, so none
## is invented on screen. Every other threshold
## is interim / project-chosen / non-classic,
## PARTIAL naming VERIFY-45.03-19-64-boundary.
const TEMPLATE_OWNER := "70.40"
const VERIFY_ID := "VERIFY-45.03-19-64-boundary"
const SPECIFIC_SEED_CAP := 200
const FORTRESS_SEED_CAP := 3000
const SEED_RESERVE := 10
const PLANTING_MINIMUM := 1
const STACK_CAP := 100
const SURFACES: Array[String] = [
	"stockpile_tile_capacity",
	"container_capacity", "seed_reserve",
	"planting_minimum", "stack_size",
	"stack_split", "stack_merge",
	"freshness_spoilage"]
const FORMS: Array[String] = [
	"inclusive_edge", "exclusive_edge", "cliff",
	"gradient", "cap", "floor", "saturation",
	"overflow_refusal", "overflow_spill",
	"overflow_wraparound"]
const IMPOSSIBLE := {
	"stockpile_tile_capacity": ["gradient",
		"overflow_spill", "overflow_wraparound"],
	"container_capacity": ["gradient",
		"overflow_spill", "overflow_wraparound"],
	"seed_reserve": ["gradient", "overflow_spill",
		"overflow_wraparound"],
	"planting_minimum": ["gradient", "cap",
		"saturation", "overflow_refusal",
		"overflow_spill", "overflow_wraparound"],
	"stack_size": ["gradient", "overflow_spill",
		"overflow_wraparound"],
	"stack_split": ["gradient", "cap",
		"saturation", "overflow_spill",
		"overflow_wraparound"],
	"stack_merge": ["gradient",
		"overflow_wraparound"],
	"freshness_spoilage": ["exclusive_edge",
		"overflow_refusal", "overflow_spill",
		"overflow_wraparound"],
}
const THRESHOLDS := {
	"stockpile_tile_capacity": ["C items per tile",
		"items; C supplied by tile/container kind"],
	"container_capacity": ["C items per container",
		"items; C supplied by container kind"],
	"seed_reserve": ["10 reserved; caps 200/3000",
		"seeds of one species / fortress seeds"],
	"planting_minimum": ["1", "seeds in hand"],
	"stack_size": ["100", "units per stack"],
	"stack_split": ["1", "units per resulting stack"],
	"stack_merge": ["100", "units per merged stack"],
	"freshness_spoilage": ["fresh >50, stale 1..50, spoiled 0",
		"freshness percent, floored"],
}
const HAZARDS: Array[String] = [
	"containers_accepting_past_capacity: repaired " + \
		"interim; exactly at capacity the last " + \
		"item is admitted and fills the stockpile " + \
		"tile or container, one past is refused " + \
		"and left carried or on the ground with " + \
		"reason full, never silently accepted, " + \
		"discarded, truncated or wrapped",
	"stacks_wrapping: repaired interim; stack " + \
		"size saturates at the rowed cap, merge " + \
		"overflow spills back as a remainder " + \
		"stack owned by the source, split below " + \
		"one unit is refused, and no count wraps " + \
		"to a small or negative value",
	"spoilage_flipping_at_unrowed_value: repaired " + \
		"interim; freshness is a gradient fresh " + \
		"above 50, stale 1..50, with a spoilage " + \
		"cliff at exactly 0, spoiled latches and " + \
		"preservation cannot unspoil, percent " + \
		"floors before comparison",
	"edge_tiles_double_counted: repaired interim; " + \
		"an edge tile, its contents and its " + \
		"capacity belong to exactly one stockpile " + \
		"by first claim, an overlapping stockpile " + \
		"owns neither that tile nor its contents, " + \
		"and deletion frees the tile unowned in " + \
		"words rather than transferring silently",
]
const LOSS_EVENTS: Array[String] = [
	"consumption", "rot", "hauling",
	"container_destruction", "stockpile_deletion"]


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			rows.append(_row(surface, form))
	return rows


static func _row(surface: String,
		form: String) -> Dictionary:
	var impossible := ""
	if IMPOSSIBLE[surface].has(form):
		impossible = "impossible: " + form + \
			" cannot occur on " + surface
	var t: Array = THRESHOLDS[surface]
	return {
		"subject_host": "19.61 cited restated none",
		"surface": surface,
		"boundary_form": form,
		"subject_value_class": _class(surface),
		"stockpile_identity": _sp_id(surface),
		"container_identity": _cont_id(surface),
		"stack_identity": _stack_id(surface),
		"seed_identity": _seed_id(surface),
		"food_identity": _food_id(surface),
		"threshold_value": str(t[0]),
		"threshold_unit": str(t[1]),
		"behaviour_below": _below(surface),
		"behaviour_exactly_at": _at(surface),
		"behaviour_above": _above(surface),
		"approach_from_below": _approach(surface, true),
		"approach_from_above": _approach(surface, false),
		"edge_ownership": _ownership(surface),
		"overflow_fate": _overflow(surface, form),
		"rounding": _rounding(surface),
		"persistence_save_load_retire_mode":
			"save, load, retire and mode transfer " + \
			"preserve counts, stack splits, " + \
			"freshness, spoiled latch and " + \
			"saturated state as-of the saved " + \
			"moment without refilling, spoiling " + \
			"or duplicating contents",
		"feedback_surface": _feedback(surface),
		"impossible": impossible,
		"verify_id": VERIFY_ID,
		"interim_label": "interim candidate " + \
			"project-chosen non-classic; PARTIAL " + \
			"naming template owner 70.40",
	}


static func _class(surface: String) -> String:
	match surface:
		"stockpile_tile_capacity", \
				"container_capacity":
			return "discrete item capacity"
		"seed_reserve", "planting_minimum":
			return "discrete seed count gate"
		"freshness_spoilage":
			return "bounded freshness percentage"
		_:
			return "discrete stack unit count"


static func _sp_id(surface: String) -> String:
	if surface == "stockpile_tile_capacity":
		return "stockpile and tile by stable id"
	return "no stockpile identity on this surface"


static func _cont_id(surface: String) -> String:
	if surface == "container_capacity":
		return "container by stable id"
	return "no container identity on this surface"


static func _stack_id(surface: String) -> String:
	if surface in ["stack_size", "stack_split",
			"stack_merge"]:
		return "stack by stable id; remainder named"
	return "no stack identity on this surface"


static func _seed_id(surface: String) -> String:
	if surface in ["seed_reserve",
			"planting_minimum"]:
		return "seed species by stable id"
	return "no seed identity on this surface"


static func _food_id(surface: String) -> String:
	if surface == "freshness_spoilage":
		return "food item by stable id"
	return "no food identity on this surface"


static func _below(surface: String) -> String:
	match surface:
		"stockpile_tile_capacity", \
				"container_capacity":
			return "below capacity: item accepted"
		"seed_reserve":
			return "below reserve: seeds protected " + \
				"from eating and brewing"
		"planting_minimum":
			return "zero seeds: planting refused, " + \
				"shortage named"
		"stack_size", "stack_merge":
			return "below cap: units join the stack"
		"stack_split":
			return "split of zero refused"
		_:
			return "below stale band: spoiled at 0"


static func _at(surface: String) -> String:
	match surface:
		"stockpile_tile_capacity", \
				"container_capacity":
			return "exactly at capacity: last item " + \
				"admitted, now full (inclusive)"
		"seed_reserve":
			return "exactly at reserve: reserve full, " + \
				"further seeds usable; at seed cap " + \
				"200/3000 retention saturates"
		"planting_minimum":
			return "exactly one seed: planting " + \
				"allowed, the last seed may be planted"
		"stack_size", "stack_merge":
			return "exactly at cap: stack full, " + \
				"inclusive edge"
		"stack_split":
			return "split of one: one-unit stack " + \
				"created, remainder stays"
		_:
			return "exactly 0: spoiled cliff, latch set"


static func _above(surface: String) -> String:
	match surface:
		"stockpile_tile_capacity", \
				"container_capacity":
			return "one past capacity: refused, left " + \
				"carried or on ground, reason full"
		"seed_reserve":
			return "above reserve: excess usable; " + \
				"past seed cap excess not retained"
		"planting_minimum":
			return "above minimum: planting allowed, " + \
				"reserve rules still apply to use"
		"stack_size":
			return "above cap: excess stays a " + \
				"separate remainder stack"
		"stack_split":
			return "split above remainder refused " + \
				"past stack size"
		"stack_merge":
			return "merge past cap: remainder spills " + \
				"back to source stack"
		_:
			return "above 0: stale 1..50, fresh >50"


static func _approach(surface: String,
		from_below: bool) -> String:
	if surface == "freshness_spoilage":
		if from_below:
			return "ageing down to 0 spoils and " + \
				"latches; preservation after " + \
				"cannot unspoil (no hysteresis " + \
				"band, one-way latch in words)"
		return "preservation up from stale raises " + \
			"freshness through the same bands; " + \
			"from spoiled it changes nothing"
	if surface in ["seed_reserve",
			"planting_minimum"]:
		return "harvest up and consumption down " + \
			"cross the same value with the same " + \
			"eligibility; no hysteresis, no dead " + \
			"band, stated in words"
	return "filling up and emptying down cross " + \
		"the same capacity value; no hysteresis, " + \
		"no dead band, stated in words"


static func _ownership(surface: String) -> String:
	match surface:
		"stockpile_tile_capacity":
			return "edge tile, contents and capacity " + \
				"owned by exactly one stockpile, " + \
				"first claim; overlap owns neither"
		"container_capacity":
			return "contents owned by the container; " + \
				"container owned by its stockpile " + \
				"or carrier, never both"
		"stack_merge", "stack_split", "stack_size":
			return "remainder owned by the source " + \
				"stack; merged units by destination"
		_:
			return "owned by the holding stockpile " + \
				"or carrier, exactly one owner"


static func _overflow(surface: String,
		form: String) -> String:
	if form == "overflow_wraparound":
		return "no wraparound in words: counts " + \
			"never wrap small or negative"
	if surface == "seed_reserve" and form in \
			["cap", "saturation"]:
		return "seed retention saturates at " + \
			"200 per species and 3000 fortress; " + \
			"excess seed not retained, discarded " + \
			"quantity named, harvest not blocked"
	if form == "overflow_spill":
		if surface == "stack_merge":
			return "overflow spills back as source " + \
				"remainder stack, quantity named"
		return "no spill in words on this surface"
	if form == "overflow_refusal":
		return "overflow refused with reason named; " + \
			"discarded quantity zero in words"
	return "no overflow past the rowed edge; " + \
		"discarded quantity zero in words"


static func _rounding(surface: String) -> String:
	if surface == "freshness_spoilage":
		return "freshness percent floored before " + \
			"band comparison; ratios exact by " + \
			"cross-multiplication, never rounded"
	return "whole items, seeds and units only; " + \
		"no rounding in words"


static func _feedback(surface: String) -> String:
	match surface:
		"stockpile_tile_capacity", \
				"container_capacity":
			return "full shown only by refusal " + \
				"reason; no invented full marker"
		"planting_minimum", "seed_reserve":
			return "planting eligibility by seed " + \
				"count; no invented warning"
		"freshness_spoilage":
			return "fresh, stale and spoiled by " + \
				"rowed band; no invented percent"
		_:
			return "stack count as rowed; no " + \
				"invented saturation marker"


# --- mechanical model ---

static func admit(current: int, adding: int,
		capacity: int) -> Dictionary:
	if capacity < 0 or current < 0 or adding < 0:
		return {"ok": false, "reason": "invalid"}
	var room := maxi(capacity - current, 0)
	var accepted := mini(adding, room)
	return {"ok": true, "accepted": accepted,
		"refused": adding - accepted,
		"count": current + accepted,
		"full": current + accepted >= capacity,
		"discarded": 0, "wrapped": false,
		"reason": ("full" if accepted < adding else "")}


static func seed_state(species_seeds: int,
		fortress_seeds: int) -> Dictionary:
	return {"ok": species_seeds >= 0 and \
			fortress_seeds >= 0,
		"reserve_met": species_seeds >= SEED_RESERVE,
		"usable_above_reserve":
			maxi(species_seeds - SEED_RESERVE, 0),
		"species_saturated":
			species_seeds >= SPECIFIC_SEED_CAP,
		"fortress_saturated":
			fortress_seeds >= FORTRESS_SEED_CAP,
		"plantable": species_seeds >= \
			PLANTING_MINIMUM}


static func seed_retain(species_seeds: int,
		fortress_seeds: int, incoming: int) \
		-> Dictionary:
	if incoming < 0 or species_seeds < 0 or \
			fortress_seeds < 0:
		return {"ok": false, "reason": "invalid"}
	var room := mini(
		maxi(SPECIFIC_SEED_CAP - species_seeds, 0),
		maxi(FORTRESS_SEED_CAP - fortress_seeds, 0))
	var kept := mini(incoming, room)
	return {"ok": true, "kept": kept,
		"discarded": incoming - kept,
		"species_seeds": species_seeds + kept,
		"fortress_seeds": fortress_seeds + kept,
		"harvest_blocked": false}


static func planting(seeds: int, use: String) \
		-> Dictionary:
	if seeds < 0:
		return {"ok": false, "reason": "invalid"}
	match use:
		"plant":
			return {"ok": true,
				"allowed": seeds >= PLANTING_MINIMUM,
				"last_seed_may_be_planted": true,
				"reason": ("" if seeds >= 1 else "no_seed")}
		"eat", "brew":
			return {"ok": true,
				"allowed": seeds > SEED_RESERVE,
				"reason": ("" if seeds > SEED_RESERVE else "seed_reserve")}
		_:
			return {"ok": false,
				"reason": "unknown_use"}


static func stack_merge(destination: int,
		source: int) -> Dictionary:
	if destination < 0 or source < 0:
		return {"ok": false, "reason": "invalid"}
	var moved := mini(source,
		maxi(STACK_CAP - destination, 0))
	return {"ok": true,
		"destination": destination + moved,
		"remainder": source - moved,
		"moved": moved, "wrapped": false,
		"full": destination + moved >= STACK_CAP}


static func stack_split(stack: int,
		take: int) -> Dictionary:
	if stack < 0 or take < 1 or take > stack:
		return {"ok": false, "reason": "invalid_split",
			"stack": stack, "split": 0}
	return {"ok": true, "stack": stack - take,
		"split": take}


static func freshness(percent: int,
		was_spoiled: bool = false) -> Dictionary:
	var p := clampi(percent, 0, 100)
	var spoiled := was_spoiled or p == 0
	var band := "spoiled"
	if not spoiled:
		band = "fresh" if p > 50 else "stale"
	return {"percent": p, "band": band,
		"spoiled": spoiled, "edible": not spoiled,
		"discarded": absi(percent - p)}


static func percent_floor(part: int,
		whole: int) -> int:
	if whole <= 0 or part <= 0:
		return 0
	return int(part * 100 / whole)


static func claim_edge_tile(claims: Array) \
		-> Dictionary:
	# claims: stockpile ids in claim order.
	if claims.is_empty():
		return {"owner": -1, "owned": false,
			"note": "unowned in words"}
	return {"owner": int(claims[0]), "owned": true,
		"others_own_nothing": claims.slice(1)}


static func loss_event(event: String,
		state: Dictionary) -> Dictionary:
	if event not in LOSS_EVENTS:
		return {"ok": false, "reason": "unknown_event"}
	var out := state.duplicate(true)
	match event:
		"consumption", "rot":
			out["count"] = maxi(
				int(out.get("count", 0)) - 1, 0)
		"container_destruction":
			out["container"] = -1
			out["contents_on_ground"] = \
				int(out.get("count", 0))
		"stockpile_deletion":
			out["stockpile"] = -1
			out["edge_tile_owner"] = -1
		"hauling":
			out["in_transit"] = true
	out["ok"] = true
	return out


static func save_state(state: Dictionary) \
		-> Dictionary:
	return {"count": int(state.get("count", 0)),
		"stack": int(state.get("stack", 0)),
		"freshness": clampi(
			int(state.get("freshness", 0)), 0, 100),
		"spoiled": bool(state.get("spoiled", false)),
		"saturated": bool(state.get("saturated", false))}


static func load_state(saved: Dictionary) \
		-> Dictionary:
	# Exact restore: no refill, spoil or duplicate.
	return save_state(saved)
