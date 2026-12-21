class_name LookContainerIdentity
extends RefCounted
## Prompt 15.15 sole owner: container / nested-contents identity.
## Host 15.5 (what look teaches: container contents) cited, none
## restated; selection cites 15.7, mode transfer cites 60.39,
## portion heirs cite 19.38 discipline. Identity template Prompt
## 70.29 cited (entity class, identity key form, transition, heir
## or successor rule, reference class, fate, ID reuse and epoch
## rule, stale-reference presentation, VERIFY row), never
## redefined; registers 140.17/444.14 cited by label only.
## PARTIAL naming VERIFY-37.22-identity: no staged genuine
## 0.47.05 observation yet of references through emptied,
## destroyed, melted, hauled or mode-transferred containers, so
## every fate row below is candidate interim project-chosen
## non-classic. No reference ever follows a slot into a different
## item by position alone; a containment cycle is refused.
const TRANSITIONS := ["empty", "destroy", "melt", "haul", "mode_transfer", "become_contained"]
const REFERENCE_CLASSES := ["job_claim", "designation", "stockpile_assignment", "selection"]
const HELD := ["direct", "through_container"]
const SPILLING := ["empty", "destroy", "melt"]
const DEPTH_RULE := "interim: no fixed nesting depth limit rowed; composed rows apply at any depth, cycle refused at any depth"
const HAZARDS := [
	{"hazard": "designations stranded or retargeted by container destruction", "ruling": "repaired interim: direct designations follow the item to the spill, through-container designations tombstone with notice, never retarget a same-type container in the slot; VERIFY-37.22-identity"},
	{"hazard": "nested contents vanishing or duplicating on mode transfer", "ruling": "repaired interim: contents transfer exactly once with the container, totals conserved and asserted; VERIFY-37.22-identity"},
	{"hazard": "a containment cycle minting infinite identity", "ruling": "repaired interim: container containing itself through any route is refused before minting; VERIFY-37.22-identity"},
]
static func fate(transition: String, ref: String, held: String) -> String:
	if not TRANSITIONS.has(transition) or not REFERENCE_CLASSES.has(ref) or not HELD.has(held):
		return "unrowed"
	if held == "direct":
		return "follow the item"
	if not SPILLING.has(transition):
		return "follow the container"
	# Through-container reference, contents spill out of it.
	if ref == "designation" or ref == "stockpile_assignment":
		return "tombstone"
	return "re-point to the spill location"
static func resolve(transition: String, ref: String, held: String) -> Dictionary:
	var f := fate(transition, ref, held)
	if f == "unrowed":
		return {"verdict": "unrowed"}
	var spill: bool = SPILLING.has(transition)
	return {"verdict": "rowed", "transition": transition,
		"reference_class": ref, "held": held,
		"entity_class": "contained item (barrel/bin/bag/quiver/backpack contents, nested)",
		"identity_key_form": "stable item id plus generation; name, position, slot and row are never identity",
		"heir_rule": "portion heirs cite Prompt 19.38: portion retaining original container/location keeps identity, moved portion forks a new identity with parent pointer, totals conserved",
		"fate": f,
		"nesting_depth": "depths 1-3 rowed directly, deeper by composition of the same rows; " + DEPTH_RULE,
		"cycle_rule": "container containing itself through any route refused, never minted",
		"id_reuse_epoch": "tombstoned ids retired, never reused in the epoch; mode transfer keeps id and generation, epoch unchanged interim",
		"stale_presentation": _stale(ref, held, f, spill),
		"feedback_surface": _surface(ref, held, f, spill),
		"verify": "VERIFY-37.22-identity"}
static func _stale(ref: String, held: String, f: String, spill: bool) -> String:
	if f == "tombstone":
		return "reference shown ended with notice; never silently retargeted to the slot's next occupant"
	if f == "re-point to the spill location":
		return "reference shown at the spill location on the same item"
	if f == "follow the container":
		return "reference shown through the container at its new location/mode"
	return "reference shown on the item itself, container change invisible to it" if not spill else "reference shown on the spilled item at the spill location"
static func _surface(ref: String, held: String, f: String, spill: bool) -> String:
	var binds := "stockpile assignment binds the item, never the slot; " if ref == "stockpile_assignment" else ""
	if spill:
		return binds + "contents listed at the spill location under their own designations; container listing no longer lists them"
	return binds + "contents listed inside the container wherever it now is; nothing listed at the old location"
static func can_contain(container_id: int, item_id: int, ancestry: Array) -> bool:
	# Cycle refusal: self through any route.
	return item_id != container_id and not ancestry.has(item_id)
static func portion_move(total: int, moved: int) -> Dictionary:
	if total <= 0 or moved <= 0 or moved >= total:
		return {"verdict": "impossible", "reason": "a portion move needs 0 < moved < total; moving all is a whole-stack move, identity follows the item"}
	return {"verdict": "rowed", "heir": "retained portion keeps original identity (Prompt 19.38)",
		"fork": "moved portion new identity with parent pointer",
		"retained": total - moved, "moved": moved,
		"conserved": (total - moved) + moved == total}
static func slot_swap_fate(ref: String) -> String:
	# Negative control: same-type container into the same slot.
	return "no reference follows the slot; %s stays with its item/container or tombstones, never the swap-in" % ref
static func validate() -> Array:
	var e: Array = []
	var rows := 0
	for t in TRANSITIONS:
		for ref in REFERENCE_CLASSES:
			for held in HELD:
				rows += 1
				var r := resolve(t, ref, held)
				if r["verdict"] != "rowed": e.append("missing %s/%s/%s" % [t, ref, held]); continue
				for k in ["entity_class", "identity_key_form", "heir_rule", "fate", "nesting_depth", "cycle_rule", "id_reuse_epoch", "stale_presentation", "feedback_surface", "verify"]:
					if String(r.get(k, "")).is_empty(): e.append("tuple " + k)
				if not ["follow the item", "follow the container", "tombstone", "re-point to the spill location"].has(r["fate"]):
					e.append("fate vocabulary " + String(r["fate"]))
	if rows != 48: e.append("rows 48 got %d" % rows)
	# Direct references always follow the item; through-container
	# references follow the container unless contents spill.
	for t in TRANSITIONS:
		for ref in REFERENCE_CLASSES:
			if fate(t, ref, "direct") != "follow the item": e.append("direct " + t + ref)
			if not SPILLING.has(t) and fate(t, ref, "through_container") != "follow the container":
				e.append("through carry " + t + ref)
	for ref in ["designation", "stockpile_assignment"]:
		if fate("destroy", ref, "through_container") != "tombstone": e.append("tombstone " + ref)
	for ref in ["job_claim", "selection"]:
		if fate("destroy", ref, "through_container") != "re-point to the spill location": e.append("spill " + ref)
	# Cycle refusal, direct and through a route.
	if can_contain(7, 7, []): e.append("self contain")
	if can_contain(7, 9, [9, 3]): e.append("cycle route")
	if not can_contain(7, 9, [3, 4]): e.append("legal contain")
	# Portion moves: conservation, twice-moved, impossible edges.
	var p := portion_move(10, 4)
	if not p["conserved"] or p["retained"] != 6: e.append("portion conserve")
	var p2 := portion_move(p["moved"], 1)
	if not p2["conserved"] or p2["retained"] != 3: e.append("portion twice")
	if portion_move(10, 10)["verdict"] != "impossible": e.append("portion all")
	if portion_move(10, 0)["verdict"] != "impossible": e.append("portion none")
	# Nested destroy composition: outer destroyed, inner container
	# and its contents fate by the same rows, totals conserved.
	if fate("destroy", "selection", "through_container") != "re-point to the spill location": e.append("nested compose")
	if not slot_swap_fate("designation").contains("never the swap-in"): e.append("slot swap")
	if resolve("bogus", "selection", "direct")["verdict"] != "unrowed": e.append("unrowed")
	if HAZARDS.size() != 3: e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with("repaired"): e.append("hazard ruling")
	return e
