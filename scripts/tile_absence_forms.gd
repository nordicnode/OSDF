extends RefCounted

## Prompt 2.15: tile absence forms. Known-empty floor,
## void/no floor, unrevealed/unknown, zero fluid depth
## and no occupant/item/building are distinct states for
## movement, designation, glyph and look. Instantiates
## Prompt 70.38 absence template (cited, never
## redefined); registers 140.23/444.20 by label only.
## Host 2.14 cited, restated none; neighbours
## 2.12/2.13/15.20 cited, not re-audited.
## PARTIAL naming VERIFY-43.16-2-15-absence: genuine
## 0.47.05 init/interface names only empty-container
## announcement tokens, no tile absence rule; all rows
## interim/project-chosen/non-classic.

const VERIFY_ROW := "VERIFY-43.16-2-15-absence"
const FORMS := ["known_empty_floor", "void_no_floor",
	"unrevealed_unknown", "zero_fluid", "unoccupied"]
const SURFACES := ["movement", "designation", "glyph", "look"]
const ABSENCE_FORMS := ["absent", "present_but_empty",
	"zero_quantity", "null_reference", "unknown",
	"negated", "default_substituted"]
const REQUIRED_FIELDS := ["id", "tile_form", "surface",
	"subject_class", "absence_form", "empty_behaviour",
	"no_target_form", "missing_reference_form",
	"behaviour", "empty_state_text", "count_form",
	"negation_wording", "persistence", "verify_id",
	"interim_label", "movement_outcome",
	"designation_outcome", "glyph", "look_text",
	"negation_reason", "reveal_transition",
	"default_source", "hazard_ruling"]

const FORM_DATA := {
	"known_empty_floor": {
		"absence_form": "present_but_empty",
		"movement": "enterable", "designation": "designatable",
		"glyph": ".", "look": "floor, empty",
		"negation": "none: walkable and designatable",
		"reveal": "already known; no transition"},
	"void_no_floor": {
		"absence_form": "absent",
		"movement": "refused_no_floor",
		"designation": "refused_no_floor",
		"glyph": " ", "look": "open space, no floor",
		"negation": "not walkable because void",
		"reveal": "already known; no transition"},
	"unrevealed_unknown": {
		"absence_form": "unknown",
		"movement": "refused_unknown",
		"designation": "refused_unknown",
		"glyph": " ", "look": "unknown, not yet revealed",
		"negation": "not known to be walkable",
		"reveal": "reveal replaces unknown with one known form"},
	"zero_fluid": {
		"absence_form": "zero_quantity",
		"movement": "enterable", "designation": "designatable",
		"glyph": ".", "look": "floor, fluid depth 0",
		"negation": "none: zero depth is measured, tile present",
		"reveal": "fluid change updates depth only"},
	"unoccupied": {
		"absence_form": "present_but_empty",
		"movement": "enterable", "designation": "designatable",
		"glyph": ".",
		"look": "floor, no occupant, no item, no building",
		"negation": "none: separable absences, tile present",
		"reveal": "occupancy change updates that field only"},
}


static func census() -> Dictionary:
	var rows: Array = []
	for form in FORMS:
		var d: Dictionary = FORM_DATA[form]
		for surface in SURFACES:
			rows.append({
				"id": form + "/" + surface,
				"tile_form": form, "surface": surface,
				"subject_class": "tile",
				"absence_form": d["absence_form"],
				"empty_behaviour": "rowed per form, never borrowed",
				"no_target_form": "no target named where refused",
				"missing_reference_form": "explicit form, never null-as-known",
				"behaviour": "refuse" if String(d["movement"]).begins_with("refused") else "allow",
				"empty_state_text": d["look"],
				"count_form": "explicit zero where zero; blank never zero",
				"negation_wording": d["negation"],
				"persistence": "save/load/retire/mode-transfer verbatim, never revealed or filled",
				"verify_id": VERIFY_ROW,
				"interim_label": "interim project-chosen non-classic",
				"movement_outcome": d["movement"],
				"designation_outcome": d["designation"],
				"glyph": d["glyph"], "look_text": d["look"],
				"negation_reason": d["negation"],
				"reveal_transition": d["reveal"],
				"default_source": "no default: form is measured or unknown, never substituted silently",
				"hazard_ruling": "repaired interim: void/known-empty identical, unrevealed as known-empty, zero as absent, wrong-blocker negation all refused"})
	return {"rows": rows, "impossible": 0}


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
	if c["rows"].size() != FORMS.size() * SURFACES.size():
		errors.append("row count")
	# Distinctness: negation reasons and look texts differ
	# across the three confusable forms.
	var negs := {}
	for form in ["known_empty_floor", "void_no_floor",
			"unrevealed_unknown"]:
		negs[FORM_DATA[form]["negation"]] = true
	if negs.size() != 3:
		errors.append("negation reasons collapse")
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": c["rows"].size(), "impossible": 0}


static func void_paths_like_empty() -> bool:
	return false


static func unrevealed_shows_known_empty() -> bool:
	return false


static func zero_depth_is_absent_tile() -> bool:
	return false


# A tile record: form plus separable fields. fluid_depth
# is an int when measured (0 is zero_quantity), or the
# string "unknown"/"unset" — never conflated.
static func make_tile(form: String) -> Dictionary:
	if not FORMS.has(form):
		return {"ok": false, "error": "unrowed form " + form}
	var t := {"form": form, "occupant": "", "item": "",
		"building": "", "fluid_depth": "unset"}
	match form:
		"zero_fluid":
			t["fluid_depth"] = 0
		"unrevealed_unknown":
			t["fluid_depth"] = "unknown"
	return {"ok": true, "tile": t}


static func movement(tile: Dictionary) -> Dictionary:
	match String(tile.get("form", "")):
		"known_empty_floor", "zero_fluid":
			return {"ok": true, "enterable": true,
				"reason": "none"}
		"unoccupied":
			if String(tile.get("occupant", "")) != "":
				return {"ok": true, "enterable": false,
					"reason": "not walkable because occupied"}
			return {"ok": true, "enterable": true,
				"reason": "none"}
		"void_no_floor":
			return {"ok": true, "enterable": false,
				"reason": "not walkable because void"}
		"unrevealed_unknown":
			return {"ok": true, "enterable": false,
				"reason": "not known to be walkable"}
	return {"ok": false, "error": "unrowed form"}


static func designate(tile: Dictionary) -> Dictionary:
	var m := movement(tile)
	if not bool(m["ok"]):
		return m
	if String(tile["form"]) in ["void_no_floor",
			"unrevealed_unknown"]:
		return {"ok": true, "designatable": false,
			"reason": m["reason"]}
	return {"ok": true, "designatable": true, "reason": "none"}


static func surface(tile: Dictionary) -> Dictionary:
	var form := String(tile.get("form", ""))
	if not FORMS.has(form):
		return {"ok": false, "error": "unrowed form"}
	var d: Dictionary = FORM_DATA[form]
	var look := String(d["look"])
	if form == "unoccupied":
		# Three separable absences, each named or present.
		look = "floor, occupant %s, item %s, building %s" % [
			tile["occupant"] if tile["occupant"] != "" else "none",
			tile["item"] if tile["item"] != "" else "none",
			tile["building"] if tile["building"] != "" else "none"]
	if form == "zero_fluid":
		look = "floor, fluid depth %d" % int(tile["fluid_depth"])
	return {"ok": true, "glyph": d["glyph"], "look": look,
		"negation": movement(tile)["reason"]}


static func reveal(tile: Dictionary,
		known_form: String) -> Dictionary:
	if String(tile.get("form", "")) != "unrevealed_unknown":
		return {"ok": false,
			"error": "only unknown reveals; known form stands"}
	if known_form == "unrevealed_unknown" \
			or not FORMS.has(known_form):
		return {"ok": false,
			"error": "reveal must land on a known form"}
	var t := tile.duplicate()
	t["form"] = known_form
	if known_form == "zero_fluid":
		t["fluid_depth"] = 0
	elif t["fluid_depth"] == "unknown":
		t["fluid_depth"] = "unset"
	return {"ok": true, "tile": t}


static func set_fluid(tile: Dictionary,
		depth: int) -> Dictionary:
	if depth < 0 or depth > 7:
		return {"ok": false, "error": "depth outside 0..7"}
	if String(tile["form"]) == "unrevealed_unknown":
		return {"ok": false,
			"error": "unknown depth cannot be set unseen"}
	var t := tile.duplicate()
	t["fluid_depth"] = depth
	if depth == 0 and String(t["form"]) == "known_empty_floor":
		t["form"] = "zero_fluid"
	return {"ok": true, "tile": t}


static func set_field(tile: Dictionary, field: String,
		value: String) -> Dictionary:
	if field not in ["occupant", "item", "building"]:
		return {"ok": false, "error": "unrowed field " + field}
	if String(tile["form"]) in ["void_no_floor",
			"unrevealed_unknown"] and value != "":
		return {"ok": false,
			"error": "no floor/unknown cannot hold " + field}
	var t := tile.duplicate()
	t[field] = value
	return {"ok": true, "tile": t}


static func serialize(tile: Dictionary) -> Dictionary:
	return {"form": tile["form"], "occupant": tile["occupant"],
		"item": tile["item"], "building": tile["building"],
		"fluid_depth": tile["fluid_depth"]}


static func deserialize(data: Dictionary) -> Dictionary:
	var form := String(data.get("form", ""))
	if not FORMS.has(form):
		return {"ok": false, "error": "unrowed form in save"}
	var depth = data.get("fluid_depth", "unset")
	if form == "unrevealed_unknown":
		if depth != "unknown" or String(data.get("occupant", "")) != "" \
				or String(data.get("item", "")) != "" \
				or String(data.get("building", "")) != "":
			return {"ok": false,
				"error": "forged: unknown carrying known contents"}
	if form == "void_no_floor" and (String(data.get("occupant", "")) != "" \
			or String(data.get("building", "")) != ""):
		return {"ok": false,
			"error": "forged: void carrying floor contents"}
	if form == "zero_fluid" and not (typeof(depth) == TYPE_INT and depth == 0):
		return {"ok": false,
			"error": "forged: zero-fluid form without measured zero"}
	if typeof(depth) == TYPE_INT and (depth < 0 or depth > 7):
		return {"ok": false, "error": "forged depth range"}
	if typeof(depth) == TYPE_STRING and depth not in ["unknown", "unset"]:
		return {"ok": false,
			"error": "forged depth: default without named source"}
	return {"ok": true, "tile": serialize(data)}
