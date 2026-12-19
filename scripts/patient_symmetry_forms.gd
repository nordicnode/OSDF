extends RefCounted
## Prompt 19.60 sole owner: patient symmetry forms.
## Host 19.57 cited, restated none; neighbours
## 19.48/19.51/19.54/19.46/19.40 cited, not
## re-audited. Template owner 70.39 cited, never
## redefined; registers 140.24/444.21 by label only.
## Exact evidence: genuine interface.txt pins only
## A_STATUS_HEALTH, UNITVIEW_HEALTH and
## D_STATUS_OVERALL_HEALTH_RECENTER keys; the 19.4
## health surface shows patients, Undiagnosed state
## and treatment columns with no reciprocity,
## entry/exit-access, side-sign or mirrored-injury
## marker, so none is invented on screen. No staged
## genuine scene pins patient return diagnosis or
## treatment, hospital entry versus exit permission
## per class, left/right healing or rendering
## equivalence, or splint/crutch placement side, so
## every rule below is interim / project-chosen /
## non-classic, PARTIAL naming
## VERIFY-44.02-19-60-symmetry.
const TEMPLATE_OWNER := "70.39"
const VERIFY_ID := "VERIFY-44.02-19-60-symmetry"
const SURFACES: Array[String] = [
	"diagnoser_patient", "treater_patient",
	"hospital_zone_access", "body_part_side",
	"wound_placement"]
const FORMS: Array[String] = [
	"two_way_reciprocal", "one_way",
	"asymmetric_cost_visibility_access",
	"mirrored_equivalent"]
# surface -> direction forms that cannot occur.
const IMPOSSIBLE := {
	"diagnoser_patient": ["two_way_reciprocal",
		"mirrored_equivalent"],
	"treater_patient": ["two_way_reciprocal",
		"mirrored_equivalent"],
	"hospital_zone_access": [],
	"body_part_side": ["two_way_reciprocal",
		"one_way"],
	"wound_placement": ["two_way_reciprocal"],
}
const HAZARDS: Array[String] = [
	"left_right_healing_or_rendering_differently: " +
		"repaired interim; mirrored left and right " +
		"injuries heal in identical ticks and render " +
		"identically apart from the side word, any " +
		"handedness difference must be rowed, never " +
		"derived from the sign",
	"treatment_reciprocating: repaired interim; " +
		"diagnosis and treatment run diagnoser-to-" +
		"patient and treater-to-patient only, the " +
		"patient's rest, traction, staying and " +
		"presenting are obligations, never a " +
		"mirrored treatment capability",
	"hospital_entry_exit_conflated: repaired " +
		"interim; entry and exit are priced and " +
		"permitted separately per class, carried in " +
		"but walking out is rowed, and leaving " +
		"against a restriction is refused until " +
		"discharge",
	"mirrored_wound_flipping_side_wording: " +
		"repaired interim; mirroring flips the side " +
		"word and sign together in every view, " +
		"anatomical side is preserved through save, " +
		"load, retire and mode transfer, never " +
		"silently swapped",
]
const BREAK_EVENTS: Array[String] = [
	"discharge", "death", "treater_loss",
	"zone_deletion"]
const OBLIGATIONS: Array[String] = [
	"rest", "traction", "stay_in_bed_or_zone",
	"present_for_treatment"]
const ACTOR_CLASSES: Array[String] = [
	"patient", "treater", "visitor", "hauler"]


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
	return {
		"subject_host": "19.57 cited restated none",
		"surface": surface,
		"direction_form": form,
		"subject_surface_class": _class(surface),
		"diagnoser_identity": _diagnoser_id(surface),
		"treater_identity": _treater_id(surface),
		"patient_identity": "patient by stable id",
		"body_part_side": _side(surface, form),
		"sign_convention": _sign(surface, form),
		"placement_side": _placement(surface, form),
		"forward_rule": _forward(surface, form),
		"reverse_rule": _reverse(surface, form),
		"back_reference_forward": _back_ref(
			surface, form, true),
		"back_reference_reverse": _back_ref(
			surface, form, false),
		"rendering_forward_side": _render(
			surface, form, true),
		"rendering_reverse_side": _render(
			surface, form, false),
		"reciprocal_obligation": _obligation(
			surface, form),
		"entry_permission": _entry(surface, form),
		"exit_permission": _exit(surface, form),
		"persistence_save_load_retire_mode":
			"save, load, retire and mode transfer " +
			"preserve direction, anatomical side, " +
			"placement, obligations and access " +
			"direction without swapping left and " +
			"right or completing a reciprocal " +
			"treatment link",
		"feedback_surface": _feedback(surface, form),
		"impossible": impossible,
		"verify_id": VERIFY_ID,
		"interim_label": "interim candidate " +
			"project-chosen non-classic; PARTIAL " +
			"naming template owner 70.39",
	}


static func _class(surface: String) -> String:
	match surface:
		"hospital_zone_access":
			return "boundary access"
		"body_part_side", "wound_placement":
			return "mirrored anatomy"
		_:
			return "directional care relation"


static func _diagnoser_id(surface: String) -> String:
	if surface == "diagnoser_patient":
		return "diagnoser dwarf by stable id"
	return "no diagnoser identity on this surface"


static func _treater_id(surface: String) -> String:
	if surface == "treater_patient":
		return "treater dwarf by stable id"
	return "no treater identity on this surface"


static func _side(surface: String,
		form: String) -> String:
	if surface in ["body_part_side",
			"wound_placement"]:
		return "anatomical left or right, named " + \
			"in the row, never inferred from view"
	return "no body-part side on this surface"


static func _sign(surface: String,
		form: String) -> String:
	if surface in ["body_part_side",
			"wound_placement"]:
		return "anatomical sign left -1 right +1; " + \
			"treater facing view flips sign, " + \
			"patient and map views keep it; a " + \
			"mirrored equivalent is not a sign " + \
			"convention"
	return "no sign convention on this surface"


static func _placement(surface: String,
		form: String) -> String:
	if surface == "wound_placement":
		return "splint on the wounded side, " + \
			"crutch on the opposite side"
	return "no placement side on this surface"


static func _forward(surface: String,
		form: String) -> String:
	match surface:
		"diagnoser_patient":
			return "diagnoser examines patient; " + \
				"diagnosis flows diagnoser-to-patient"
		"treater_patient":
			return "treater treats patient; " + \
				"treatment flows treater-to-patient"
		"hospital_zone_access":
			return "entry permitted per class " + \
				"with its own cost and permission"
		"body_part_side":
			return "left part is the mirrored " + \
				"equivalent of the right part"
		_:
			return "wound, splint and crutch placed " + \
				"on their rowed sides"


static func _reverse(surface: String,
		form: String) -> String:
	match surface:
		"diagnoser_patient":
			return "no reverse effect; patient may " + \
				"not diagnose in return"
		"treater_patient":
			return "no reverse effect; patient may " + \
				"not treat in return, obligations " + \
				"are not a treatment capability"
		"hospital_zone_access":
			if form == "one_way":
				return "exit refused; route usable " + \
					"inward but not outward"
			if form == \
					"asymmetric_cost_visibility_access":
				return "exit priced and permitted " + \
					"separately; an asymmetric " + \
					"inverse is not an exact undo"
			return "exit permitted at entry cost"
		"body_part_side":
			return "right part is the mirrored " + \
				"equivalent of the left part; " + \
				"healing and rendering identical " + \
				"apart from the side word"
		_:
			return "mirrored placement flips wound, " + \
				"splint and crutch sides together"


static func _back_ref(surface: String,
		form: String, forward: bool) -> String:
	if surface in ["diagnoser_patient",
			"treater_patient"]:
		return "back-reference present" if forward \
			else "no back-reference"
	if form == "one_way":
		return "back-reference present" if forward \
			else "no back-reference"
	if form == "asymmetric_cost_visibility_access":
		return "back-reference present" if forward \
			else "read-only back-reference"
	return "back-reference present"


static func _render(surface: String,
		form: String, forward: bool) -> String:
	match surface:
		"diagnoser_patient", "treater_patient":
			return "carer side shows the relation" \
				if forward else \
				"patient side shows obligations " + \
				"only, no invented capability"
		"body_part_side", "wound_placement":
			return "anatomical side word shown" \
				if forward else \
				"mirrored side word shown, sign " + \
				"flipped with it"
		_:
			return "entry side shown" if forward \
				else "exit side shown separately"


static func _obligation(surface: String,
		form: String) -> String:
	if surface in ["diagnoser_patient",
			"treater_patient"]:
		return "patient obligations rest, " + \
			"traction, stay in bed or zone, " + \
			"present for treatment; no reciprocal " + \
			"diagnosis or treatment obligation"
	return "no reciprocal obligation"


static func _entry(surface: String,
		form: String) -> String:
	if surface != "hospital_zone_access":
		return "no entry permission on this surface"
	return "entry permitted per class, cost 1; " + \
		"patient may be carried in"


static func _exit(surface: String,
		form: String) -> String:
	if surface != "hospital_zone_access":
		return "no exit permission on this surface"
	match form:
		"one_way":
			return "exit refused"
		"asymmetric_cost_visibility_access":
			return "exit permitted, cost 5; " + \
				"restricted patient refused until " + \
				"discharge"
		_:
			return "exit permitted, cost 1; patient " + \
				"may walk out after being carried in"


static func _feedback(surface: String,
		form: String) -> String:
	if surface in ["diagnoser_patient",
			"treater_patient"]:
		return "forward care shown; reverse shows " + \
			"obligations, never reciprocity"
	if surface in ["body_part_side",
			"wound_placement"]:
		return "side word and sign shown together " + \
			"in patient, treater and map views"
	return "entry and exit shown separately per class"


# --- mechanical model ---

static func diagnose(diagnoser_id: int,
		patient_id: int,
		reverse: bool = false) -> Dictionary:
	if reverse:
		return {"ok": false,
			"reason": "no_reciprocal_diagnosis"}
	if diagnoser_id == patient_id:
		return {"ok": false,
			"reason": "self_diagnosis_refused"}
	return {"ok": true, "diagnoser_id": diagnoser_id,
		"patient_id": patient_id,
		"obligations": OBLIGATIONS.duplicate(),
		"patient_can_diagnose_in_return": false}


static func treat(treater_id: int, patient_id: int,
		kind: String,
		reverse: bool = false) -> Dictionary:
	if reverse:
		return {"ok": false,
			"reason": "no_reciprocal_treatment"}
	if treater_id == patient_id:
		return {"ok": false,
			"reason": "self_treatment_refused"}
	if kind == "":
		return {"ok": false, "reason": "unknown_kind"}
	return {"ok": true, "treater_id": treater_id,
		"patient_id": patient_id, "kind": kind,
		"obligations": OBLIGATIONS.duplicate(),
		"patient_can_treat_in_return": false}


static func access(actor_class: String,
		direction: String, carried: bool = false,
		discharged: bool = false,
		restricted: bool = false) -> Dictionary:
	if not ACTOR_CLASSES.has(actor_class):
		return {"ok": false,
			"reason": "unknown_actor_class"}
	if direction == "entry":
		if actor_class == "patient" and discharged:
			return {"ok": false,
				"reason": "reentry_needs_readmission"}
		return {"ok": true, "cost": 1,
			"carried": carried and \
				actor_class == "patient"}
	if direction == "exit":
		if actor_class == "patient" and restricted \
				and not discharged:
			return {"ok": false,
				"reason": "leaving_against_restriction"}
		# Carried in, walking out: exit is its own
		# permission, never the entry permission
		# read backwards.
		return {"ok": true,
			"cost": 5 if actor_class == "patient" \
				else 1,
			"carried": false}
	return {"ok": false,
		"reason": "unknown_direction"}


static func injury(side: String, part: String,
		severity: int) -> Dictionary:
	if side not in ["left", "right"]:
		return {"ok": false, "reason": "unknown_side"}
	return {"ok": true, "side": side, "part": part,
		"severity": severity,
		"sign": -1 if side == "left" else 1,
		"heal_ticks": 100 * severity,
		"splint_side": side,
		"crutch_side": "right" if side == "left" \
			else "left",
		"wording": side + " " + part}


static func mirror_injury(state: Dictionary) -> Dictionary:
	var out := state.duplicate(true)
	var side := "right" if str(state.get("side", "")) \
		== "left" else "left"
	out["side"] = side
	out["sign"] = -int(state.get("sign", 1))
	out["splint_side"] = side
	out["crutch_side"] = "right" if side == "left" \
		else "left"
	out["wording"] = side + " " + \
		str(state.get("part", ""))
	# heal_ticks and severity unchanged: mirrored
	# injuries heal identically.
	return out


static func view_sign(state: Dictionary,
		view: String) -> Dictionary:
	var sign := int(state.get("sign", 0))
	match view:
		"patient", "map":
			return {"ok": true, "sign": sign,
				"side": str(state.get("side", ""))}
		"treater":
			# Facing the patient flips the sign;
			# the anatomical side word is unchanged.
			return {"ok": true, "sign": -sign,
				"side": str(state.get("side", ""))}
		_:
			return {"ok": false,
				"reason": "unknown_view"}


static func break_relation(state: Dictionary,
		event: String) -> Dictionary:
	if not BREAK_EVENTS.has(event):
		return {"ok": false,
			"reason": "unknown_event",
			"state": state}
	var out := state.duplicate(true)
	out["forward_ref"] = false
	out["reverse_ref"] = false
	out["broken"] = event
	# Side and placement survive the break exactly.
	return {"ok": true, "state": out}


static func save_load(state: Dictionary) -> Dictionary:
	var text := JSON.stringify(state)
	var back: Variant = JSON.parse_string(text)
	if back is Dictionary:
		return back
	return {}
