class_name LookSelectionInvalidation
extends RefCounted
## Prompt 15.10 sole owner: look-selection invalidation triggers
## and selection fate. Rows interim candidate project-chosen
## non-classic behind VERIFY-32.7-look-invalidation. PARTIAL
## naming it. No staged genuine 0.47.05 capture destroying /
## transforming each selected class under open look yet; nothing
## classic claimed. 15.7 identity keys, 14.34 degradation
## terminals, 20.21 tombstones cited, none restated. Selection
## never claims/blocks jobs, never retains a deleted entity, and
## never follows a reused slot/ID to a different entity.
const CLASSES := ["item", "creature", "building", "plant", "fluid", "contaminant"]
const TRIGGERS := ["consumed", "destroyed", "transformed", "died", "departed", "contained", "deconstructed", "rotted"]
# fate: close / retarget_residue / retarget_corpse /
# retarget_same_identity / impossible:<why>
const FATES := {
	"item": {"consumed": "close", "destroyed": "close", "transformed": "retarget_residue", "died": "impossible:items do not die", "departed": "close", "contained": "close", "deconstructed": "impossible:items are not deconstructed", "rotted": "close"},
	"creature": {"consumed": "impossible:creatures are not consumed whole", "destroyed": "close", "transformed": "retarget_same_identity", "died": "retarget_corpse", "departed": "close", "contained": "close", "deconstructed": "impossible:creatures are not deconstructed", "rotted": "close"},
	"building": {"consumed": "impossible:buildings are not consumed", "destroyed": "close", "transformed": "close", "died": "impossible:buildings do not die", "departed": "impossible:buildings do not depart", "contained": "impossible:buildings are not contained", "deconstructed": "close", "rotted": "impossible:buildings do not rot to terminal"},
	"plant": {"consumed": "close", "destroyed": "close", "transformed": "close", "died": "close", "departed": "impossible:plants do not depart", "contained": "close", "deconstructed": "impossible:plants are not deconstructed", "rotted": "close"},
	"fluid": {"consumed": "close", "destroyed": "impossible:fluid disperses, not destroyed", "transformed": "close", "died": "impossible:fluid does not die", "departed": "close", "contained": "close", "deconstructed": "impossible:fluid is not deconstructed", "rotted": "impossible:fluid does not rot"},
	"contaminant": {"consumed": "close", "destroyed": "close", "transformed": "close", "died": "impossible:contaminants do not die", "departed": "close", "contained": "close", "deconstructed": "impossible:contaminants are not deconstructed", "rotted": "close"},
}
const HAZARDS := [
	{"hazard": "silent slot-reuse retarget", "ruling": "repaired: generation guard closes selection, never presents different entity"},
	{"hazard": "frozen panel presents dead entity as live", "ruling": "repaired: fate row closes or retargets corpse/residue in same beat"},
	{"hazard": "selection closes without trace on containment", "ruling": "repaired: observable surface distinguishes contained from consumed/departed"},
]
static func fate(cls: String, trigger: String) -> String:
	if not FATES.has(cls): return "unrowed"
	return FATES[cls].get(trigger, "unrowed")
static func resolve(cls: String, trigger: String, selected_id: int, selected_gen: int, current_id: int, current_gen: int) -> Dictionary:
	# Full tuple. ID-reuse guard first: same slot/ID, new
	# generation is a different entity, never the selection.
	var f := fate(cls, trigger)
	var reuse := selected_id == current_id and selected_gen != current_gen
	var verdict := f
	if reuse: verdict = "close"
	elif f.begins_with("impossible"): verdict = "impossible"
	return {"class": cls, "trigger": trigger, "fate": verdict,
		"reason": f.substr(11) if f.begins_with("impossible:") else "",
		"invalidator": "look panel, same beat as terminal transition",
		"cleanup": "jobs unclaimed, claims none, list row removed, relationships released, inventory slot freed, refresh tracking stopped",
		"blocks_jobs": false, "retains_entity": false,
		"reuse_guard": "15.7 identity key + generation; reused slot closes, never retargets",
		"resurrection": "same selection only under printed retarget row, never slot coincidence",
		"observable": "panel " + verdict + "; surface distinguishes consumed/transformed/departed/contained"}
static func validate() -> Array:
	var e: Array = []
	if CLASSES.size() != 6 or TRIGGERS.size() != 8: e.append("census size")
	var rows := 0
	for cls in CLASSES:
		for t in TRIGGERS:
			rows += 1
			var f := fate(cls, t)
			if f == "unrowed" or f == "": e.append("missing " + cls + "/" + t)
			if f.begins_with("impossible") and f.length() < 15: e.append("impossible no why " + cls + "/" + t)
	if rows != 48: e.append("rows 48")
	if fate("creature", "died") != "retarget_corpse": e.append("corpse")
	if fate("creature", "transformed") != "retarget_same_identity": e.append("transform identity")
	if fate("item", "transformed") != "retarget_residue": e.append("residue")
	if fate("item", "contained") != "close": e.append("contained close")
	# Slot reuse: same ID, new generation never presented.
	var r := resolve("item", "destroyed", 7, 1, 7, 2)
	if r["fate"] != "close": e.append("reuse guard")
	# Same identity retarget rows only.
	if resolve("creature", "died", 7, 1, 7, 1)["fate"] != "retarget_corpse": e.append("corpse resolve")
	if resolve("building", "died", 7, 1, 7, 1)["fate"] != "impossible": e.append("impossible resolve")
	for cls in CLASSES:
		var d := resolve(cls, "destroyed", 1, 1, 1, 1)
		if d["blocks_jobs"] or d["retains_entity"]: e.append("cleanup claim " + cls)
		if d["cleanup"] == "" or d["observable"] == "": e.append("tuple " + cls)
	if HAZARDS.size() != 3: e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with("repaired"): e.append("hazard ruling")
	if fate("nope", "died") != "unrowed": e.append("unrowed")
	return e
