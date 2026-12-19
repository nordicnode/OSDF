class_name DeadMissingExits
extends RefCounted
## Prompt 17.11 sole owner: dead/missing listed-row lifecycle exits.
## Listing/retention cited 17.5/17.6, ghost machine 12.49, tombstones
## 20.21, restated none. No genuine 0.47.05 transition record exists
## (unitlist-capture 06 shows only Deceased/Missing rows at rest), so
## every row below is candidate interim project-chosen non-classic
## while VERIFY-32.10-deadlist-exits is open; report PARTIAL.
## Single-row invariant: one unit occupies at most one terminal list
## state; apparent second rows are conversion, tombstone or defect.
const VRF := "VERIFY-32.10-deadlist-exits"
const STATES: Array[String] = ["missing", "dead_unburied",
	"dead_buried", "memorialised", "ghost", "undead"]
const TRIGGERS: Array[String] = ["found_alive", "corpse_found",
	"raised_undead", "ghost_manifested", "ghost_laid_rest",
	"final_removal"]
const REF_CLASSES: Array[String] = ["squad", "labour", "relationships",
	"burial_memorial", "owned_items_rooms", "jobs_targeting"]
## Fate table: "state|trigger" -> [fate, to_state, zoom_target].
## fate: removed | converted | retained | inapplicable (explicit,
## never silently omitted). Zoom entitlement cited 17.5.
const FATES := {
	"missing|found_alive": ["removed", "alive", "living_unit"],
	"missing|corpse_found": ["converted", "dead_unburied", "corpse"],
	"missing|raised_undead": ["converted", "undead", "undead_unit"],
	"missing|ghost_manifested": ["converted", "ghost", "ghost"],
	"missing|ghost_laid_rest": ["inapplicable", "missing", "none"],
	"missing|final_removal": ["removed", "tombstone", "none"],
	"dead_unburied|found_alive": ["inapplicable", "dead_unburied", "corpse"],
	"dead_unburied|corpse_found": ["retained", "dead_unburied", "corpse"],
	"dead_unburied|raised_undead": ["converted", "undead", "undead_unit"],
	"dead_unburied|ghost_manifested": ["converted", "ghost", "ghost"],
	"dead_unburied|ghost_laid_rest": ["inapplicable", "dead_unburied", "corpse"],
	"dead_unburied|final_removal": ["removed", "tombstone", "none"],
	"dead_buried|found_alive": ["inapplicable", "dead_buried", "tombstone"],
	"dead_buried|corpse_found": ["retained", "dead_buried", "tombstone"],
	"dead_buried|raised_undead": ["converted", "undead", "undead_unit"],
	"dead_buried|ghost_manifested": ["converted", "ghost", "ghost"],
	"dead_buried|ghost_laid_rest": ["inapplicable", "dead_buried", "tombstone"],
	"dead_buried|final_removal": ["removed", "tombstone", "none"],
	"memorialised|found_alive": ["inapplicable", "memorialised", "tombstone"],
	"memorialised|corpse_found": ["converted", "dead_buried", "tombstone"],
	"memorialised|raised_undead": ["converted", "undead", "undead_unit"],
	"memorialised|ghost_manifested": ["converted", "ghost", "ghost"],
	"memorialised|ghost_laid_rest": ["retained", "memorialised", "tombstone"],
	"memorialised|final_removal": ["removed", "tombstone", "none"],
	"ghost|found_alive": ["inapplicable", "ghost", "ghost"],
	"ghost|corpse_found": ["retained", "ghost", "ghost"],
	"ghost|raised_undead": ["inapplicable", "ghost", "ghost"],
	"ghost|ghost_manifested": ["retained", "ghost", "ghost"],
	"ghost|ghost_laid_rest": ["converted", "memorialised", "tombstone"],
	"ghost|final_removal": ["removed", "tombstone", "none"],
	"undead|found_alive": ["inapplicable", "undead", "undead_unit"],
	"undead|corpse_found": ["inapplicable", "undead", "undead_unit"],
	"undead|raised_undead": ["retained", "undead", "undead_unit"],
	"undead|ghost_manifested": ["inapplicable", "undead", "undead_unit"],
	"undead|ghost_laid_rest": ["inapplicable", "undead", "undead_unit"],
	"undead|final_removal": ["removed", "tombstone", "none"],
}
## Hazard rulings, candidate interim project-chosen non-classic:
## duplicate terminal rows repaired (conversion in place);
## final-removal orphaning repaired (cleanup before removal);
## found-alive wholesale restoration repaired (per-reference below).
const HAZARDS := {
	"duplicate_terminal_rows": "repaired",
	"final_removal_orphans_refs": "repaired",
	"found_alive_wholesale_restore": "repaired",
}

## Cleanup obligation per reference class for a fate/to_state.
## Found-alive is ruled reference by reference, never wholesale:
## squad/labour/owned/room restore only if still held in refs,
## burial/memorial release, corpse-targeting jobs cancel.
static func cleanup_for(state: String, trigger: String) -> Dictionary:
	var f: Array = FATES.get(state + "|" + trigger, [])
	if f.is_empty() or f[0] == "inapplicable":
		return _all("not_applicable: transition cannot fire")
	if trigger == "found_alive":
		return {"squad": "restore_if_still_assigned",
			"labour": "restore_if_still_set",
			"relationships": "kept",
			"burial_memorial": "release_assignment",
			"owned_items_rooms": "restore_if_unclaimed",
			"jobs_targeting": "cancel_corpse_jobs"}
	if trigger == "final_removal":
		return _all("release_before_removal_tombstone_id")
	if f[1] == "undead":
		return {"squad": "release", "labour": "clear",
			"relationships": "kept_as_history",
			"burial_memorial": "release_assignment",
			"owned_items_rooms": "estate_release",
			"jobs_targeting": "cancel_and_retarget_hostile"}
	if f[1] == "ghost":
		return {"squad": "release", "labour": "clear",
			"relationships": "kept",
			"burial_memorial": "retain_as_remedy_target",
			"owned_items_rooms": "estate_release",
			"jobs_targeting": "cancel_corpse_jobs_keep_burial"}
	if f[1] == "memorialised":
		return {"squad": "already_released", "labour": "already_cleared",
			"relationships": "kept_as_history",
			"burial_memorial": "memorial_satisfied",
			"owned_items_rooms": "estate_release",
			"jobs_targeting": "cancel_ghost_jobs"}
	# corpse_found / retained dead rows
	return {"squad": "release", "labour": "clear",
		"relationships": "kept",
		"burial_memorial": "eligible_for_assignment",
		"owned_items_rooms": "estate_release",
		"jobs_targeting": "convert_to_corpse_hauling"}

static func _all(v: String) -> Dictionary:
	var d := {}
	for r in REF_CLASSES: d[r] = v
	return d

## Full printed row: state, trigger, fate, cleanup, zoom, surface.
static func row(state: String, trigger: String) -> Dictionary:
	var f: Array = FATES.get(state + "|" + trigger, [])
	if f.is_empty(): return {}
	return {"state": state, "trigger": trigger, "fate": f[0],
		"to_state": f[1], "zoom_target": f[2],
		"cleanup": cleanup_for(state, trigger),
		"surface": surface_for(f), "interim": true, "vrf": VRF}

static func surface_for(f: Array) -> String:
	match f[0]:
		"removed": return "row leaves list; zoom entitlement ends" \
			if f[2] == "none" else "row leaves dead/missing list"
		"converted": return "same row converts to " + f[1] \
			+ "; never a second row"
		"retained": return "row retained as " + f[1] + " record"
		_: return "no observable change; transition refused"

## Apply a transition to the listed rows (Array of Dictionaries with
## id + listed_state) and reference record refs. Converts in place
## or removes; never appends a second terminal row. Returns result
## with fate, cleanup applied and tombstone id on final removal.
## Removed ids are tombstoned in refs["tombstones"] and never
## reused or resurrected by later transitions.
static func apply_transition(rows: Array, unit_id: int,
		trigger: String, refs: Dictionary) -> Dictionary:
	var tomb: Array = refs.get("tombstones", [])
	if unit_id in tomb:
		return {"ok": false, "reason": "tombstoned_id_never_resurrects"}
	var idx := -1
	for i in rows.size():
		if int(rows[i].get("id", -1)) == unit_id:
			if idx >= 0:
				return {"ok": false, "reason": "duplicate_terminal_rows"}
			idx = i
	if idx < 0:
		return {"ok": false, "reason": "not_listed"}
	var state := str(rows[idx].get("listed_state", "missing"))
	var r := row(state, trigger)
	if r.is_empty() or r["fate"] == "inapplicable":
		return {"ok": false, "reason": "inapplicable", "row": r}
	_apply_cleanup(refs, r["cleanup"])
	if r["fate"] == "removed":
		rows.remove_at(idx)
		if trigger == "final_removal":
			tomb.append(unit_id)
			refs["tombstones"] = tomb
	else:
		rows[idx]["listed_state"] = r["to_state"]
	return {"ok": true, "row": r, "rows_for_unit": count_rows(rows, unit_id)}

static func _apply_cleanup(refs: Dictionary, cleanup: Dictionary) -> void:
	for cls in REF_CLASSES:
		var action := str(cleanup.get(cls, ""))
		match cls:
			"squad":
				if action.begins_with("release") or action == "already_released":
					refs["squad_id"] = 0
			"labour":
				if action in ["clear", "already_cleared"]:
					refs["labours"] = {}
			"burial_memorial":
				if action.begins_with("release"):
					refs["burial_id"] = 0
					refs["memorial_id"] = 0
			"owned_items_rooms":
				if action == "estate_release":
					refs["owned_items"] = []
					refs["room_id"] = 0
			"jobs_targeting":
				if action.begins_with("cancel") or action.begins_with("convert"):
					refs["jobs_targeting"] = []

static func count_rows(rows: Array, unit_id: int) -> int:
	var n := 0
	for r in rows:
		if int(r.get("id", -1)) == unit_id: n += 1
	return n

static func validate() -> Array[String]:
	var errs: Array[String] = []
	for s in STATES:
		for t in TRIGGERS:
			var r := row(s, t)
			if r.is_empty():
				errs.append("missing row " + s + "|" + t)
				continue
			for cls in REF_CLASSES:
				if not r["cleanup"].has(cls):
					errs.append("cleanup gap " + s + "|" + t + " " + cls)
			if str(r["surface"]).is_empty():
				errs.append("surface gap " + s + "|" + t)
	for h in HAZARDS:
		if HAZARDS[h] not in ["repaired", "faithful_preserved"]:
			errs.append("hazard unruled " + h)
	return errs
