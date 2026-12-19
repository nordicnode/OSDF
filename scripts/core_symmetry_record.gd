class_name CoreSymmetryRecord
extends RefCounted

## Prompt 1.8 sole owner: core symmetry record - reciprocal,
## one-way, asymmetric cost/visibility/access, mirrored/rotated
## and sign/orientation forms. Host Prompt 1.7 cited, not
## restated; neighbours 1.6/1.5 cited, not re-audited. Symmetry
## records use the single template owned by Prompt 70.39
## (a-N36), cited, never redefined; not landed, so rows are
## labelled interim and report PARTIAL naming 70.39. Registers
## 140.24/444.21 cited by label only.
## VERIFY-44.15-1-8-symmetry carried un-baked: no classic
## direction form, reciprocity, asymmetric cost/visibility/
## access, mirrored/rotated form or sign/orientation convention
## is claimed. Genuine evidence checked 2026-12-19: init/
## interface text names no reciprocal/one-way/mirrored rule.
## Every ruling below is interim, project-chosen, non-classic
## while that row is open.
##
## Rulings (interim, hazards REPAIRED, labelled non-classic):
## reciprocal carries back-reference AND reciprocal obligation
## on both sides; one-way carries neither and its reverse is a
## rowed refusal, never rendered/behaving as mutual; asymmetric
## names the differing dimension (cost, visibility or access)
## and amount/condition per direction; an asymmetric inverse
## is NOT an exact undo - it has its own cost, residue and
## refusals, and exact-undo requires printed proof it restores
## prior state; mirrored/rotated equivalence names its
## transform and which fields flip/preserve/drop, never
## assumed from resemblance; signed/oriented quantities name
## positive direction, left side and flipped-sign consumer
## effect. Save/load/retire/mode transfer preserve direction
## form verbatim: one-way never symmetrised, signs never
## flipped. Identical symmetry shapes rule identically because
## ruling is a pure function of (surface, form).

const TEMPLATE_OWNER := "Prompt 70.39"
const VERIFY_ROW := "VERIFY-44.15-1-8-symmetry"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["relation", "path_access", "glyph", "ledger", "signed_quantity"]
const FORMS := ["reciprocal", "one_way", "asymmetric_cost", "asymmetric_visibility",
	"asymmetric_access", "mirrored_rotated", "sign_orientation"]


static func _impossible(surface: String, form: String) -> bool:
	match surface:
		"glyph":
			return form not in ["mirrored_rotated", "sign_orientation"]
		"signed_quantity":
			return form not in ["mirrored_rotated", "sign_orientation"]
		"relation", "path_access", "ledger":
			return form == "mirrored_rotated"
	return false


static func _forward(surface: String, form: String) -> String:
	if _impossible(surface, form):
		return "none: impossible combination"
	match form:
		"reciprocal":
			return "forward act applies; back-reference and reciprocal obligation created on both sides"
		"one_way":
			return "forward act applies; no back-reference, no reciprocal obligation, stated"
		"asymmetric_cost":
			return "forward act at rowed forward cost"
		"asymmetric_visibility":
			return "forward side sees rowed forward view"
		"asymmetric_access":
			return "forward side admitted under rowed forward condition"
		"mirrored_rotated":
			return "form derived by named transform; flipped/preserved/dropped fields rowed"
		"sign_orientation":
			return "positive direction and left side as rowed convention"
	return ""


static func _reverse(surface: String, form: String) -> String:
	if _impossible(surface, form):
		return "none: impossible combination"
	match form:
		"reciprocal":
			return "reverse act applies symmetrically; obligation discharged both sides"
		"one_way":
			return "refused: no reverse rule exists, stated in words"
		"asymmetric_cost":
			return "reverse act at its own rowed cost, residue and refusals; not an exact undo"
		"asymmetric_visibility":
			return "reverse side sees its own rowed view, differing as named"
		"asymmetric_access":
			return "reverse side admitted only under its own rowed condition"
		"mirrored_rotated":
			return "inverse transform named; fields it cannot restore are dropped, stated"
		"sign_orientation":
			return "flipped sign/rotated frame effect on consumers rowed, never assumed"
	return ""


static func census() -> Array:
	var rows := []
	for surface in SURFACES:
		for form in FORMS:
			var impossible := _impossible(surface, form)
			rows.append({
				"subject_surface": surface, "direction_form": form,
				"impossible": impossible,
				"parties": "both parties/sides named per record, or explicit absence stated",
				"forward_rule": _forward(surface, form),
				"reverse_rule": _reverse(surface, form),
				"back_reference": "both sides" if form == "reciprocal" else "no back-reference, stated",
				"reciprocal_obligation": "both sides" if form == "reciprocal" else "no reciprocal obligation, stated",
				"rendering_per_side": "each side renders its own rowed form; one-way never rendered mutual",
				"inverse_kind": "asymmetric inverse distinct from exact undo unless proof rowed" if form.begins_with("asymmetric") else "not applicable, stated",
				"transform": "named transform with flip/preserve/drop fields" if form == "mirrored_rotated" else "no transform, stated",
				"sign_convention": "positive direction, left side, flipped effect rowed" if form == "sign_orientation" else "no sign convention, stated",
				"persistence": "direction form preserved across save/load/retire/mode transfer; one-way never symmetrised, sign never flipped",
				"distinction": "reciprocal never merged with one-way; asymmetric inverse never merged with exact undo",
				"verify_row": VERIFY_ROW, "template_owner": TEMPLATE_OWNER,
				"label": LABEL,
			})
	return rows


## Record one symmetry form. opts keys: back_reference (bool),
## reciprocal_obligation (bool), dimension_detail (String,
## amount/condition for asymmetric), transform (String),
## sign_convention (String), inverse_kind ("none" /
## "asymmetric_inverse" / "exact_undo"), exact_undo_proof (bool).
static func record(surface: String, form: String, opts: Dictionary = {}) -> Dictionary:
	if surface not in SURFACES or form not in FORMS:
		return {"ok": false, "reason": "unrowed symmetry form refused"}
	if _impossible(surface, form):
		return {"ok": false, "reason": "impossible combination refused"}
	var backref := bool(opts.get("back_reference", form == "reciprocal"))
	var obligation := bool(opts.get("reciprocal_obligation", form == "reciprocal"))
	if form == "reciprocal" and not (backref and obligation):
		return {"ok": false, "reason": "reciprocal requires back-reference and obligation both sides"}
	if form == "one_way" and (backref or obligation):
		return {"ok": false, "reason": "one-way with back-reference/obligation is reciprocal, refused as one-way"}
	if form.begins_with("asymmetric") and String(opts.get("dimension_detail", "")) == "":
		return {"ok": false, "reason": "asymmetric requires named amount/condition per direction"}
	if form == "mirrored_rotated" and String(opts.get("transform", "")) == "":
		return {"ok": false, "reason": "mirrored equivalence requires named transform, never assumed"}
	if form == "sign_orientation" and String(opts.get("sign_convention", "")) == "":
		return {"ok": false, "reason": "sign convention must be named, never assumed"}
	var inverse := String(opts.get("inverse_kind", "none"))
	if inverse == "exact_undo" and not bool(opts.get("exact_undo_proof", false)):
		return {"ok": false, "reason": "exact undo requires proof it restores prior state; otherwise asymmetric inverse"}
	if inverse not in ["none", "asymmetric_inverse", "exact_undo"]:
		return {"ok": false, "reason": "unrowed inverse kind refused"}
	return {"ok": true, "subject_surface": surface, "direction_form": form,
		"forward_rule": _forward(surface, form), "reverse_rule": _reverse(surface, form),
		"back_reference": backref, "reciprocal_obligation": obligation,
		"dimension_detail": String(opts.get("dimension_detail", "")),
		"transform": String(opts.get("transform", "")),
		"sign_convention": String(opts.get("sign_convention", "")),
		"inverse_kind": inverse,
		"exact_undo_proof": bool(opts.get("exact_undo_proof", false)),
		"label": LABEL, "verify_row": VERIFY_ROW}


static func render(rec: Dictionary, side: String) -> String:
	if not rec.get("ok", false):
		return ""
	match rec["direction_form"]:
		"reciprocal":
			return "mutual (%s side, obligation held)" % side
		"one_way":
			return "one-way (%s side)" % side if side == "forward" else "no reverse relation"
		"asymmetric_cost", "asymmetric_visibility", "asymmetric_access":
			return "%s (%s side: %s)" % [rec["direction_form"], side, rec["dimension_detail"]]
		"mirrored_rotated":
			return "transformed by %s (%s side)" % [rec["transform"], side]
		"sign_orientation":
			return "signed per %s (%s side)" % [rec["sign_convention"], side]
	return ""


static func serialize(rec: Dictionary) -> Dictionary:
	return rec.duplicate(true)


static func deserialize(data: Dictionary) -> Dictionary:
	# Direction preserved verbatim; forged symmetrisation refused
	# by re-running record() validation on the stored fields.
	var r := record(String(data.get("subject_surface", "")), String(data.get("direction_form", "")), {
		"back_reference": bool(data.get("back_reference", false)),
		"reciprocal_obligation": bool(data.get("reciprocal_obligation", false)),
		"dimension_detail": String(data.get("dimension_detail", "")),
		"transform": String(data.get("transform", "")),
		"sign_convention": String(data.get("sign_convention", "")),
		"inverse_kind": String(data.get("inverse_kind", "none")),
		"exact_undo_proof": bool(data.get("exact_undo_proof", false)),
	})
	return r
