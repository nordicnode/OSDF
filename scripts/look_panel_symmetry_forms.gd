class_name LookPanelSymmetryForms
extends RefCounted
## Prompt 15.22 sole owner: look-panel symmetry forms.
## Host Prompt 15.21 cited, none restated. Symmetry
## template Prompt 70.39 (a-N36) cited (subject/surface
## class, direction form, forward rule/effect, reverse
## rule/effect, back-reference and rendering per side,
## reciprocal obligation, persistence and
## save/load/retire/mode-transfer survival, VERIFY ID,
## interim label), never redefined; registers
## 140.24/444.21 by label only. Built before 70.39 lands,
## rows are interim and report PARTIAL naming 70.39.
## PARTIAL naming VERIFY-44.21-15-22-symmetry: no staged
## genuine 0.47.05 look capture pins a viewer/target
## direction label, its reciprocal flip, above/below
## description forms, mirrored rendering or the
## sign/orientation convention, and no remembered classic
## behaviour is baked in. Interim rows are project-chosen,
## non-classic: looking is a one-way act creating no
## back-reference, obligation or reciprocal visibility on
## the target; direction labels form a reciprocal pair
## flipping exactly with perspective (north/south,
## east/west, above/below, diagonals included, "here" the
## one rowed fixed point); sign convention east = +x,
## north = -y, above = +z; overhead, underfoot and level
## descriptions are asymmetric (underside, top and side
## forms, never mirror images of one another); mirrored
## rendering flips only the east/west component and
## east-west ordering, while north/south, above/below and
## panel text stay world-fixed and readable. Reciprocal
## never merges with one-way, and the asymmetric
## above/below inverse never merges with an exact undo.
const SURFACES := ["viewer_to_target_label",
	"target_to_viewer_label", "above_below_description",
	"mirrored_screen_rendering"]
const FORMS := ["one_way_look", "reciprocal_label_pair",
	"asymmetric_visibility", "mirrored_equivalent",
	"orientation_convention"]
# Rowed crossings; every other crossing is impossible
# because it would collapse a distinction the census
# exists to keep (e.g. a one-way target-to-viewer look
# would invent reciprocal state on the target).
const ROWED := {
	"viewer_to_target_label": ["one_way_look",
		"reciprocal_label_pair", "orientation_convention"],
	"target_to_viewer_label": ["reciprocal_label_pair",
		"orientation_convention"],
	"above_below_description": ["asymmetric_visibility",
		"orientation_convention"],
	"mirrored_screen_rendering": ["mirrored_equivalent",
		"orientation_convention"],
}
const HAZARDS := [
	{"hazard": "direction labels failing to flip with perspective", "ruling": "repaired interim project-chosen non-classic: labels are a reciprocal pair flipping exactly for every heading including diagonals and vertical offsets, 'here' the one rowed fixed point; VERIFY-44.21-15-22-symmetry"},
	{"hazard": "above and below rendering symmetrically contrary to rows", "ruling": "repaired interim project-chosen non-classic: overhead shows the underside form, underfoot the top form and level the side form, three distinct renderings that never mirror one another; VERIFY-44.21-15-22-symmetry"},
	{"hazard": "a look creating reciprocal state on the target", "ruling": "repaired interim project-chosen non-classic: looking is one-way, creating no back-reference, reciprocal obligation or reciprocal visibility, stated in words; VERIFY-44.21-15-22-symmetry"},
	{"hazard": "mirrored view silently reversing a world-fixed direction label", "ruling": "repaired interim project-chosen non-classic: mirroring flips only the east/west component and east-west ordering, north/south, above/below and panel text stay world-fixed; VERIFY-44.21-15-22-symmetry"},
]
# Interim direction label for an offset under the rowed
# sign convention east = +x, north = -y, above = +z.
static func direction_label(dx: int, dy: int, dz: int) -> String:
	var horiz := ""
	if dy < 0:
		horiz = "north"
	elif dy > 0:
		horiz = "south"
	if dx > 0:
		horiz += "east"
	elif dx < 0:
		horiz += "west"
	var vert := ""
	if dz > 0:
		vert = "above"
	elif dz < 0:
		vert = "below"
	if horiz == "" and vert == "":
		return "here"
	if horiz == "":
		return vert
	if vert == "":
		return horiz
	return vert + " and " + horiz
# Full 70.39 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed else "impossible",
		"reason": "%s is a rowed direction form for %s" % [form, surface] if rowed else "%s for %s is impossible: it would collapse the rowed direction forms of this surface into another form" % [form, surface],
		"subject_surface_class": "look panel, surface %s" % surface,
		"direction_form": form,
		"parties_or_sides": "viewer side and target side both named; no party is absent on this surface, and neither side inherits the other's rendering",
		"forward_rule_effect": "viewer-to-target: looking is one-way and the forward label names the target's direction from the viewer under east = +x, north = -y, above = +z",
		"reverse_rule_effect": "target-to-viewer: the reverse label flips exactly (north/south, east/west, above/below, diagonals included, 'here' fixed); no reverse look effect exists and that refusal is stated, never silent",
		"back_reference_rendering_per_side": "no back-reference is created on the target's side, stated in words; viewer side renders the forward label, target side renders nothing for being looked at",
		"reciprocal_obligation": "no reciprocal obligation and no reciprocal visibility arise from being looked at, stated in words; any surface reacting to being looked at must name that reaction as its own row",
		"asymmetry": "overhead underside, underfoot top and level side forms are asymmetric and never mirror one another; the asymmetric inverse never merges with an exact undo",
		"mirrored_rotated_sign_convention": "mirroring flips only the east/west component and east-west ordering; north/south, above/below and panel text stay world-fixed; sign convention east = +x, north = -y, above = +z rowed, never assumed",
		"persistence_save_load_retire_mode": "save, load, retire and mode transfer preserve direction forms and label conventions as of the saved moment without inventing reciprocal look state; no persistence of a back-reference, stated in words",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under direction form %s exactly as rowed per side; identical symmetry rows present identical surfaces from the same side; interim never presented as classic" % [surface, form],
		"verify": "VERIFY-44.21-15-22-symmetry",
		"interim_label": "interim project-chosen non-classic; Prompt 70.39 not yet landed"}
# One-way look act: the target gains nothing.
static func examine(viewer: String, target: String,
		dx: int, dy: int, dz: int) -> Dictionary:
	return {"verdict": "examined", "viewer": viewer,
		"target": target,
		"label": direction_label(dx, dy, dz),
		"reverse_label": direction_label(-dx, -dy, -dz),
		"back_reference": "none",
		"reciprocal_obligation": "none",
		"reciprocal_visibility": "none",
		"target_state_changed": false,
		"label_kind": "interim project-chosen non-classic"}
# Asymmetric vertical description forms.
static func vertical_form(dz: int) -> Dictionary:
	if dz > 0:
		return {"form": "overhead", "rendering": "underside",
			"text": "Above (underside shown)."}
	if dz < 0:
		return {"form": "underfoot", "rendering": "top",
			"text": "Below (top shown)."}
	return {"form": "level", "rendering": "side",
		"text": "On your level (side shown)."}
# Mirrored rendering: east/west flips, the rest is fixed.
static func mirrored_label(dx: int, dy: int, dz: int) -> String:
	return direction_label(-dx, dy, dz)
static func save_load(state: Dictionary) -> Dictionary:
	return {"verdict": "preserved", "state": state.duplicate(),
		"invents_reciprocal_state": false}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			var r := resolve(s, f)
			if r["verdict"] == "rowed":
				rowed += 1
			elif r["verdict"] == "impossible":
				impossible += 1
			else:
				e.append("row " + s + f); continue
			for k in ["reason", "subject_surface_class",
					"direction_form", "parties_or_sides",
					"forward_rule_effect",
					"reverse_rule_effect",
					"back_reference_rendering_per_side",
					"reciprocal_obligation", "asymmetry",
					"mirrored_rotated_sign_convention",
					"persistence_save_load_retire_mode",
					"surface", "feedback_surface",
					"verify", "interim_label"]:
				if String(r.get(k, "")).is_empty():
					e.append("tuple " + k)
	if rowed != 9 or impossible != 11:
		e.append("census 9/11 got %d/%d" % [rowed, impossible])
	if resolve("bogus", "one_way_look")["verdict"] != "unrowed" \
			or resolve("viewer_to_target_label", "bogus")["verdict"] \
			!= "unrowed":
		e.append("unrowed")
	# Every direction form rowed at least once; reciprocal
	# never merged with one-way.
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	if resolve("target_to_viewer_label", "one_way_look")["verdict"] \
			!= "impossible":
		e.append("reciprocal look invented")
	# Reciprocal flip for every heading incl. diagonals
	# and vertical; only "here" keeps its label.
	for dx in [-1, 0, 1]:
		for dy in [-1, 0, 1]:
			for dz in [-1, 0, 1]:
				var fwd := direction_label(dx, dy, dz)
				var rev := direction_label(-dx, -dy, -dz)
				if dx == 0 and dy == 0 and dz == 0:
					if fwd != "here" or rev != "here":
						e.append("here fixed point")
				elif fwd == rev:
					e.append("label failed to flip %d %d %d" % [dx, dy, dz])
	if direction_label(1, -1, 0) != "northeast" \
			or direction_label(-1, 1, 0) != "southwest" \
			or direction_label(0, 0, 1) != "above" \
			or direction_label(0, 0, -1) != "below" \
			or direction_label(1, 0, 1) != "above and east":
		e.append("label spellings")
	# One-way act: no back-reference/obligation/visibility.
	var ex := examine("viewer", "target", 1, -1, 1)
	if ex["back_reference"] != "none" \
			or ex["reciprocal_obligation"] != "none" \
			or ex["reciprocal_visibility"] != "none" \
			or ex["target_state_changed"]:
		e.append("one-way look")
	if ex["label"] != "above and northeast" \
			or ex["reverse_label"] != "below and southwest":
		e.append("examine labels")
	# Above/below/level asymmetric, pairwise distinct.
	var forms: Array = []
	for dz in [1, -1, 0]:
		var v := vertical_form(dz)
		if forms.has(v["rendering"]):
			e.append("vertical form repeated")
		forms.append(v["rendering"])
	if vertical_form(1)["text"] == vertical_form(-1)["text"]:
		e.append("above/below mirrored")
	# Mirror flips east/west only; north/south and
	# above/below stay world-fixed.
	if mirrored_label(1, 0, 0) != "west" \
			or mirrored_label(-1, 0, 0) != "east" \
			or mirrored_label(0, -1, 0) != "north" \
			or mirrored_label(0, 1, 0) != "south" \
			or mirrored_label(0, 0, 1) != "above" \
			or mirrored_label(1, -1, -1) != "below and northwest":
		e.append("mirrored rendering")
	# Determinism and save/load invent nothing reciprocal.
	if str(examine("v", "t", 1, 1, 0)) \
			!= str(examine("v", "t", 1, 1, 0)):
		e.append("determinism")
	var sl := save_load(ex)
	if sl["invents_reciprocal_state"] \
			or sl["state"]["back_reference"] != "none":
		e.append("save/load")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
