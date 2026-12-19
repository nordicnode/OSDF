extends RefCounted
## Prompt 2.30: tile identity forms. Sole owner
## of tile bearer identity through dig/build/
## collapse, rebuilt-tile duplicates and
## designation mistakes. Host Prompt 2.29 cited,
## restated none. Template Prompt 70.53 cited,
## never redefined; Prompt 70.29 by label only;
## registers 140.38/444.35 by label only; bearer
## round 57 reversibility/lifecycle, marks
## provenance/equivalence, continuity lifecycle/
## persistence/causality, duplicates provenance/
## equivalence/round 56 capacity/round 55 cost,
## mistaken causality/round 54 risk/round 52
## authority, recognition round 52 authority/
## round 53 obligation, loss/transfer
## persistence/round 52/53, recording provenance/
## persistence cited. All rows interim,
## project-chosen, non-classic, PARTIAL naming
## VERIFY-58-01-F16-2-30-identity.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only A_ASSUME_IDENTITY_*
## adventure binds and DESIGNATE_* binds; no
## tile identity bearer, marks, continuity,
## duplicate/copy, mistaken-identity,
## recognition, loss/transfer or recording rule
## is claimed, tokens not generalised.

const VERIFY_ID := "VERIFY-58-01-F16-2-30-identity"
const SURFACES := ["digging", "channeling",
	"smoothing_engraving",
	"construction_deconstruction",
	"designation_placement_cancellation",
	"tile_fluid_material_change"]
const FORMS := ["identity_bearer",
	"identifying_marks",
	"continuity_through_change",
	"duplicates_copies", "mistaken_identity",
	"recognition", "identity_loss_transfer",
	"identity_recording"]
const VARIANTS := ["same", "duplicate", "copy",
	"mistaken", "recognised", "unrecognised",
	"transferred", "lost", "no_identity"]
const REQUIRED_FIELDS := ["id", "surface",
	"form", "variant", "impossible", "reason",
	"identity_bearer", "identifying_marks",
	"continuity_through_change",
	"duplicates_copies", "mistaken_identity",
	"recognition", "identity_loss_transfer",
	"identity_recording", "identities",
	"decided_by", "decided_when",
	"audit_record", "persistence",
	"unknown_representation",
	"feedback_surface", "verify_id",
	"interim_label"]


static func _impossible(surface: String,
		form: String, variant: String) -> String:
	if variant == "no_identity" and form in [
			"identity_bearer",
			"identifying_marks", "recognition",
			"identity_loss_transfer"]:
		return "no identity rowed, so no bearer, " \
			+ "marks, recognition or transfer " \
			+ "is invented; no-identity " \
			+ "distinct from lost"
	if variant == "lost" and form == "recognition":
		return "a lost identity denotes no live " \
			+ "bearer to recognise; record " \
			+ "recognition rowed separately"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var reason := _impossible(surface,
					form, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + form
						+ "/" + variant,
					"surface": surface,
					"form": form,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"identity_bearer":
						"named tile bearer "
						+ "through dig/build/"
						+ "collapse/fluid/"
						+ "smoothing/engraving, "
						+ "or no bearer in "
						+ "words; coordinates "
						+ "alone never the "
						+ "bearer",
					"identifying_marks":
						"coordinates/material/"
						+ "construction/"
						+ "engraving marks "
						+ "distinguishing a "
						+ "rebuilt tile from "
						+ "its predecessor, or "
						+ "no marks in words",
					"continuity_through_change":
						"bearer continued, "
						+ "replaced, overlaid "
						+ "or ended per change "
						+ "event, or no "
						+ "continuity in words; "
						+ "rebuilt/refilled "
						+ "never same unrowed",
					"duplicates_copies":
						"duplicate/copy "
						+ "counted distinct "
						+ "from same; identical "
						+ "tiles never one "
						+ "bearer, or no "
						+ "duplicate ruling in "
						+ "words",
					"mistaken_identity":
						"mistaken marking "
						+ "named, never "
						+ "silently rebound; "
						+ "designation on an "
						+ "identical neighbour "
						+ "refused, or no "
						+ "mistaken marking in "
						+ "words",
					"recognition":
						"recogniser and marks "
						+ "recognising the "
						+ "designated/engraved/"
						+ "owned bearer, or no "
						+ "recognition in "
						+ "words; mistaken "
						+ "never recognised",
					"identity_loss_transfer":
						"loss on destruction "
						+ "or transfer to a "
						+ "construction/item "
						+ "rowed, prior bearer "
						+ "unbound, or no loss "
						+ "ruling in words; "
						+ "lost distinct "
						+ "transferred",
					"identity_recording":
						"bearer/marks/"
						+ "predecessor/"
						+ "successor/event/tick "
						+ "record kept, or no "
						+ "record in words",
					"identities": "tile/coordinates/"
						+ "material/construction/"
						+ "engraving/designation/"
						+ "fluid-occupation/"
						+ "predecessor identities",
					"decided_by": "named actor/"
						+ "recogniser at event "
						+ "time, before the "
						+ "change is recognised",
					"decided_when": "at minting, "
						+ "digging, channeling, "
						+ "smoothing, engraving, "
						+ "building, "
						+ "deconstructing, "
						+ "rebuilding, "
						+ "designating, flooding, "
						+ "mistaking, recognising, "
						+ "losing or transferring",
					"audit_record": "bearer/marks/"
						+ "event/actor/"
						+ "predecessor/successor/"
						+ "tick/reporter/"
						+ "observers kept",
					"persistence": "tuple verbatim "
						+ "across save/load/retire/"
						+ "transform/transfer, or "
						+ "printed recomputation",
					"unknown_representation":
						"unmapped identity "
						+ "never shown same, "
						+ "recognised or freely "
						+ "transferable",
					"feedback_surface": "tile/"
						+ "coordinates/material/"
						+ "construction/engraving "
						+ "marks/designation "
						+ "binding/predecessor-"
						+ "successor/state where "
						+ "rowed; interim never "
						+ "classic, duplicate/"
						+ "copy never same, "
						+ "mistaken never "
						+ "recognised",
					"verify_id": VERIFY_ID,
					"interim_label": "interim "
						+ "project-chosen "
						+ "non-classic",
				})
	return {"rows": rows, "impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field) \
					or str(row[field]) == "":
				if field == "reason" \
						and not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"rows": c["rows"].size(),
		"impossible": c["impossible"],
		"errors": errors}


# Registry: {records:{id:rec}, designations:{},
# audit:[], seq}
# rec: surface, bearer, coords, material,
# construction, engraving, marks[], state,
# predecessor, successor, bound_to,
# inherited_engraving, inherited_designation,
# live
static func new_state() -> Dictionary:
	return {"records": {}, "designations": {},
		"audit": [], "seq": 0}


static func _audit(state: Dictionary,
		entry: Dictionary) -> void:
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["audit"].append(entry)


static func _rec(state: Dictionary,
		id: String) -> Dictionary:
	if not state["records"].has(id):
		return {}
	return state["records"][id]


static func define(state: Dictionary, id: String,
		surface: String, bearer: String,
		coords: String, material: String,
		marks: Array, variant: String,
		tick: int) -> Dictionary:
	if not surface in SURFACES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed surface"}
	if not variant in VARIANTS:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed variant"}
	if state["records"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "duplicate record id"}
	if variant == "no_identity":
		if bearer != "" or not marks.is_empty():
			return {"ok": false,
				"outcome": "refused",
				"reason": "no-identity carrying "
					+ "bearer/marks refused"}
	elif bearer == "" or bearer == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "unnamed bearer refused; "
				+ "coordinates alone never "
				+ "the bearer"}
	var rec := {"id": id, "surface": surface,
		"bearer": bearer, "coords": coords,
		"material": material, "construction": "",
		"engraving": "", "marks": marks.duplicate(),
		"state": variant, "predecessor": "",
		"successor": "", "bound_to": bearer,
		"inherited_engraving": false,
		"inherited_designation": false,
		"fluid": "",
		"live": variant != "lost"
			and variant != "no_identity",
		"created_tick": tick}
	state["records"][id] = rec
	_audit(state, {"act": "define", "id": id,
		"bearer": bearer, "tick": tick,
		"outcome": variant})
	return {"ok": true, "outcome": variant}


static func transform(state: Dictionary,
		id: String, event: String, actor: String,
		tick: int) -> Dictionary:
	# Digging/channeling/smoothing/engraving/
	# fluid occupation continue the same bearer;
	# engraving adds a mark. Fluid occupation
	# never mints a duplicate tile bearer.
	var r := _rec(state, id)
	if r.is_empty() or actor == "" \
			or actor == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "no record or unnamed actor"}
	if r["state"] in ["lost", "no_identity",
			"transferred", "mistaken"]:
		return {"ok": false,
			"outcome": r["state"],
			"reason": "no live bearer to continue"}
	if event not in ["dig", "channel", "smooth",
			"engrave", "flood", "drain",
			"material_change"]:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed change event"}
	if event == "engrave":
		r["engraving"] = "engraving:" + id
		if not "engraved" in r["marks"]:
			r["marks"].append("engraved")
	if event == "smooth" \
			and not "smoothed" in r["marks"]:
		r["marks"].append("smoothed")
	if event == "flood":
		r["fluid"] = "water"
	if event == "drain":
		r["fluid"] = ""
	r["state"] = "same"
	_audit(state, {"act": event, "id": id,
		"actor": actor, "tick": tick,
		"outcome": "same",
		"bearer": r["bearer"]})
	return {"ok": true, "outcome": "same",
		"bearer": r["bearer"],
		"marks": r["marks"].duplicate()}


static func rebuild(state: Dictionary,
		old_id: String, new_id: String,
		actor: String,
		claim_inherit_engraving: bool,
		claim_inherit_designation: bool,
		tick: int) -> Dictionary:
	# Hazard repaired: rebuilt/refilled tile on
	# one square is a copy with a new bearer,
	# never its predecessor; engraving/designation
	# never inherited by coordinates alone.
	var old := _rec(state, old_id)
	if old.is_empty() or actor == "" \
			or actor == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "no record or unnamed actor"}
	if claim_inherit_engraving \
			or claim_inherit_designation:
		return {"ok": false, "outcome": "refused",
			"reason": "rebuilt tile inheriting "
				+ "predecessor engraving or "
				+ "designation by coordinates "
				+ "alone refused"}
	if state["records"].has(new_id):
		return {"ok": false, "outcome": "refused",
			"reason": "duplicate record id"}
	var rec := {"id": new_id,
		"surface": old["surface"],
		"bearer": "tile:" + new_id,
		"coords": old["coords"],
		"material": old["material"],
		"construction": "", "engraving": "",
		"marks": [], "state": "copy",
		"predecessor": old_id, "successor": "",
		"bound_to": "tile:" + new_id,
		"inherited_engraving": false,
		"inherited_designation": false,
		"fluid": "", "live": true,
		"created_tick": tick}
	state["records"][new_id] = rec
	old["successor"] = new_id
	if old["state"] != "lost":
		old["state"] = "lost"
		old["live"] = false
	_audit(state, {"act": "rebuild", "id": new_id,
		"predecessor": old_id, "actor": actor,
		"tick": tick, "outcome": "copy"})
	return {"ok": true, "outcome": "copy",
		"bearer": rec["bearer"],
		"predecessor": old_id}


static func make_duplicate(state: Dictionary,
		old_id: String, new_id: String,
		kind: String, tick: int) -> Dictionary:
	var old := _rec(state, old_id)
	if old.is_empty() or kind not in [
			"duplicate", "copy"]:
		return {"ok": false, "outcome": "refused",
			"reason": "no record or unrowed kind"}
	if state["records"].has(new_id):
		return {"ok": false, "outcome": "refused",
			"reason": "duplicate record id"}
	var rec := old.duplicate(true)
	rec["id"] = new_id
	rec["bearer"] = "tile:" + new_id
	rec["bound_to"] = rec["bearer"]
	rec["state"] = kind
	rec["predecessor"] = old_id
	rec["successor"] = ""
	rec["created_tick"] = tick
	state["records"][new_id] = rec
	_audit(state, {"act": kind, "id": new_id,
		"predecessor": old_id, "tick": tick,
		"outcome": kind})
	return {"ok": true, "outcome": kind,
		"bearer": rec["bearer"]}


static func claim_same(state: Dictionary,
		a_id: String, b_id: String) -> Dictionary:
	var a := _rec(state, a_id)
	var b := _rec(state, b_id)
	if a.is_empty() or b.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no such record"}
	# Duplicate/copy/rebuilt never same, however
	# identical the marks or coordinates.
	if a["bearer"] != b["bearer"]:
		return {"ok": false,
			"outcome": b["state"],
			"reason": "distinct bearers; "
				+ "duplicate/copy/rebuilt "
				+ "never the same bearer"}
	return {"ok": true, "outcome": "same"}


static func bind_designation(state: Dictionary,
		desig_id: String, tile_id: String,
		tick: int) -> Dictionary:
	# Designation binds to the tile bearer, not
	# merely its coordinates.
	var r := _rec(state, tile_id)
	if r.is_empty() or not bool(r["live"]):
		return {"ok": false, "outcome": "refused",
			"reason": "no live bearer to bind"}
	state["designations"][desig_id] = {
		"bearer": r["bearer"], "tile": tile_id,
		"coords": r["coords"],
		"bound_by_coords_only": false,
		"mistaken": false}
	_audit(state, {"act": "bind_designation",
		"id": desig_id, "bearer": r["bearer"],
		"tick": tick, "outcome": "bound"})
	return {"ok": true, "outcome": "bound",
		"bearer": r["bearer"]}


static func act_on_designation(state: Dictionary,
		desig_id: String, present_tile_id: String,
		tick: int) -> Dictionary:
	# Hazard repaired: designation never follows
	# a square onto a replacement tile, and
	# identical adjacent tiles are never swapped
	# in references; mismatch is marked mistaken,
	# never silently rebound.
	if not state["designations"].has(desig_id):
		return {"ok": false, "outcome": "refused",
			"reason": "no such designation"}
	var d: Dictionary = state["designations"][
		desig_id]
	var present := _rec(state, present_tile_id)
	if present.is_empty() \
			or present["bearer"] != d["bearer"] \
			or not bool(present["live"]):
		d["mistaken"] = true
		_audit(state, {"act": "mistaken",
			"id": desig_id, "tick": tick,
			"outcome": "mistaken"})
		return {"ok": false,
			"outcome": "mistaken",
			"reason": "present tile is not the "
				+ "designated bearer; marked "
				+ "mistaken, never rebound "
				+ "by coordinates"}
	_audit(state, {"act": "designation_act",
		"id": desig_id, "tick": tick,
		"outcome": "recognised"})
	return {"ok": true, "outcome": "recognised",
		"bearer": d["bearer"]}


static func recognise(state: Dictionary,
		id: String, recogniser: String,
		marks_seen: Array, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or recogniser == "" \
			or recogniser == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "no record or unnamed "
				+ "recogniser"}
	if r["state"] == "mistaken":
		return {"ok": false,
			"outcome": "mistaken",
			"reason": "mistaken never recognised"}
	if r["state"] in ["lost", "no_identity",
			"transferred"]:
		return {"ok": false,
			"outcome": r["state"],
			"reason": "no live bearer here to "
				+ "recognise"}
	for mark in r["marks"]:
		if not mark in marks_seen:
			r["state"] = "unrecognised"
			_audit(state, {"act": "unrecognised",
				"id": id,
				"recogniser": recogniser,
				"tick": tick,
				"outcome": "unrecognised"})
			return {"ok": false,
				"outcome": "unrecognised",
				"reason": "identifying marks "
					+ "not seen"}
	r["state"] = "recognised"
	_audit(state, {"act": "recognise", "id": id,
		"recogniser": recogniser, "tick": tick,
		"outcome": "recognised"})
	return {"ok": true, "outcome": "recognised",
		"bearer": r["bearer"]}


static func transfer(state: Dictionary,
		id: String, to_kind: String,
		to_id: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or to_kind not in [
			"construction", "item"] \
			or to_id == "" or to_id == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "no record or unrowed "
				+ "transfer target"}
	if r["state"] in ["lost", "no_identity",
			"transferred", "mistaken"]:
		return {"ok": false,
			"outcome": r["state"],
			"reason": "identity not freely "
				+ "transferable from this state"}
	r["state"] = "transferred"
	r["bound_to"] = to_kind + ":" + to_id
	r["live"] = false
	_audit(state, {"act": "transfer", "id": id,
		"to": r["bound_to"], "tick": tick,
		"outcome": "transferred"})
	return {"ok": true, "outcome": "transferred",
		"bound_to": r["bound_to"]}


static func lose(state: Dictionary, id: String,
		cause: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or cause == "":
		return {"ok": false, "outcome": "refused",
			"reason": "no record or unnamed cause"}
	if r["state"] in ["lost", "no_identity"]:
		return {"ok": false,
			"outcome": r["state"],
			"reason": "already no live bearer"}
	r["state"] = "lost"
	r["live"] = false
	r["bound_to"] = ""
	_audit(state, {"act": "lose", "id": id,
		"cause": cause, "tick": tick,
		"outcome": "lost"})
	return {"ok": true, "outcome": "lost"}


static func export_state(state: Dictionary) \
		-> Dictionary:
	return {"records": state["records"]
			.duplicate(true),
		"designations": state["designations"]
			.duplicate(true),
		"audit": state["audit"].duplicate(true),
		"seq": state["seq"]}


static func import_state(data: Dictionary) \
		-> Dictionary:
	if not data.has("records"):
		return {"ok": false,
			"reason": "no records"}
	for id in data["records"]:
		var r: Dictionary = data["records"][id]
		if not r["surface"] in SURFACES \
				or not r["state"] in VARIANTS:
			return {"ok": false,
				"reason": "forged surface/state"}
		if r["state"] == "no_identity" \
				and (str(r["bearer"]) != "" \
					or not r["marks"].is_empty() \
					or str(r["bound_to"]) != ""):
			return {"ok": false,
				"reason": "no-identity carrying "
					+ "bearer/marks/transfer"}
		if r["state"] in ["duplicate", "copy"] \
				and str(r["predecessor"]) != "" \
				and data["records"].has(
					r["predecessor"]) \
				and r["bearer"] == data["records"][
					r["predecessor"]]["bearer"]:
			return {"ok": false,
				"reason": "duplicate/copy as "
					+ "same bearer"}
		if bool(r["inherited_engraving"]) \
				or bool(r["inherited_designation"]):
			return {"ok": false,
				"reason": "rebuilt inheriting "
					+ "engraving/designation"}
		if r["state"] == "transferred" \
				and r["bound_to"] == r["bearer"]:
			return {"ok": false,
				"reason": "transferred still "
					+ "bound to prior bearer"}
		if r["state"] == "lost" and bool(r["live"]):
			return {"ok": false,
				"reason": "lost denoting live "
					+ "bearer"}
		if r["state"] == "mistaken" \
				and bool(r.get("recognised", false)):
			return {"ok": false,
				"reason": "mistaken as recognised"}
	for desig_id in data.get("designations", {}):
		var d: Dictionary = data["designations"][
			desig_id]
		if bool(d.get("bound_by_coords_only",
				false)):
			return {"ok": false,
				"reason": "designation bound by "
					+ "coordinates only"}
		if bool(d.get("mistaken", false)) \
				and bool(d.get("recognised",
					false)):
			return {"ok": false,
				"reason": "mistaken designation "
					+ "as recognised"}
	return {"ok": true, "state": {
		"records": data["records"].duplicate(true),
		"designations": data.get("designations",
			{}).duplicate(true),
		"audit": data.get("audit", [])
			.duplicate(true),
		"seq": data.get("seq", 0)}}
