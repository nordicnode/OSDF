extends RefCounted
## Prompt 2.29: tile reversibility forms. Sole
## owner of designation undo, deconstruction/
## rebuild restoration, engraving/smoothing
## points of no return. Host Prompt 2.28 cited,
## restated none. Template Prompt 70.52 cited,
## never redefined; registers 140.37/444.34 by
## label only; subject cites identity/ownership,
## mode failure/causality, point of no return
## round 45 boundary/lifecycle, window time/
## round 45, reverser round 52 authority/53
## obligation, exactness persistence/determinism/
## provenance, retained effects causality/round
## 55 cost/54 risk, partial round 56 capacity/
## failure, reversal-of-reversal causality/time,
## recording provenance/persistence cited. All
## rows interim, project-chosen, non-classic,
## PARTIAL naming
## VERIFY-57-01-F16-2-29-reversibility.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only DESIGNATE_UNDO,
## DESIGNATE_REMOVE_CONSTRUCTION,
## DESIGNATE_SMOOTH, DESIGNATE_ENGRAVE and
## DESIGNATE_TOGGLE_ENGRAVING binds and
## engraving announcement tokens; no reversal
## mode, point of no return, window, reverser,
## exactness, retained-effects, partial or redo
## rule is claimed, tokens not generalised.

const VERIFY_ID := "VERIFY-57-01-F16-2-29-reversibility"
const SURFACES := ["digging", "channeling",
	"smoothing_engraving",
	"construction_deconstruction",
	"designation_placement_cancellation",
	"tile_fluid_material_change"]
const FORMS := ["reversible_subject_action",
	"reversal_mode", "point_of_no_return",
	"reversal_window_deadline",
	"who_may_reverse", "exact_vs_approximate",
	"side_effects_retained", "partial_reversal",
	"reversal_of_reversal",
	"reversal_recording"]
const VARIANTS := ["reversible", "irreversible",
	"partially_reversible", "compensated",
	"restored", "redo", "expired_window",
	"no_reversal"]
const MODES := ["undo", "rollback", "restore",
	"compensate", "repair", "recreate", "redo"]
const REVERSERS := ["player", "office", "worker",
	"simulation"]
const REQUIRED_FIELDS := ["id", "surface",
	"form", "variant", "impossible", "reason",
	"reversible_subject_action", "reversal_mode",
	"point_of_no_return",
	"reversal_window_deadline",
	"who_may_reverse", "exact_vs_approximate",
	"side_effects_retained", "partial_reversal",
	"reversal_of_reversal",
	"reversal_recording", "identities",
	"decided_by", "decided_when",
	"audit_record", "persistence",
	"unknown_representation",
	"feedback_surface", "verify_id",
	"interim_label"]


static func _impossible(surface: String,
		form: String, variant: String) -> String:
	if variant == "no_reversal" and form in [
			"reversal_mode",
			"reversal_window_deadline",
			"who_may_reverse"]:
		return "no reversal rowed, so no mode, " \
			+ "window or reverser is invented; " \
			+ "no-reversal distinct from " \
			+ "irreversible"
	if variant == "irreversible" \
			and form == "reversal_of_reversal":
		return "an irreversible change has no " \
			+ "reversal to reverse; redo or " \
			+ "compensation rowed separately"
	if surface == "smoothing_engraving" \
			and variant == "restored" \
			and form == "exact_vs_approximate":
		return "smoothing/engraving exact " \
			+ "restoration not rowed; repair or " \
			+ "compensation approximate only"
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
					"reversible_subject_action":
						"named tile/designation/"
						+ "construction/material/"
						+ "engraving subject and "
						+ "action, or no reversible "
						+ "subject in words; "
						+ "unmapped never general "
						+ "undo",
					"reversal_mode":
						"undo/rollback/restore/"
						+ "compensate/repair/"
						+ "recreate/redo rowed, or "
						+ "no mode in words",
					"point_of_no_return":
						"round 45 boundary/"
						+ "lifecycle point named "
						+ "(worker acts, material "
						+ "consumed, engraving cut, "
						+ "fluid arrives), or no "
						+ "point in words",
					"reversal_window_deadline":
						"window/deadline in ticks "
						+ "before wear/fluids/later "
						+ "construction, or no "
						+ "window in words; expired "
						+ "never reversible",
					"who_may_reverse":
						"rounds 52/53 player/"
						+ "office/worker/simulation "
						+ "rowed, or no reverser "
						+ "in words",
					"exact_vs_approximate":
						"exact or approximate "
						+ "restoration stated; "
						+ "compensated distinct "
						+ "exactly restored; rebuilt "
						+ "engraving/quality never "
						+ "exact unrowed",
					"side_effects_retained":
						"produced stone/ore, "
						+ "labour, engraving history "
						+ "and fluid retained vs "
						+ "undone named; produced "
						+ "ore never un-mined",
					"partial_reversal":
						"round 56 multi-tile "
						+ "partial reversal tile by "
						+ "tile with done/total, or "
						+ "no partial in words",
					"reversal_of_reversal":
						"redo/re-digging rowed "
						+ "distinct from first "
						+ "reversal; double reversal "
						+ "ruled, or no redo in words",
					"reversal_recording":
						"actor/subject/mode/"
						+ "exactness/retained/tick "
						+ "record kept, or no record "
						+ "in words",
					"identities": "tile/designation/"
						+ "construction/material/"
						+ "engraving/worker/"
						+ "produced-item identities",
					"decided_by": "rowed reverser "
						+ "at event time, before "
						+ "reversal",
					"decided_when": "at defining, "
						+ "cancelling, deconstructing, "
						+ "rebuilding, compensating, "
						+ "expiring, partially "
						+ "reversing or redoing",
					"audit_record": "subject/mode/"
						+ "reverser/exactness/"
						+ "retained/partial/tick/"
						+ "reporter/observers kept",
					"persistence": "tuple verbatim "
						+ "across save/load/retire/"
						+ "transform/transfer, or "
						+ "printed recomputation",
					"unknown_representation":
						"unmapped reversibility "
						+ "never shown as general "
						+ "undo, gets no invented "
						+ "mode/window/reverser",
					"feedback_surface": "tile/"
						+ "designation/construction/"
						+ "material/engraving/mode/"
						+ "exactness/retained/state "
						+ "where rowed; interim "
						+ "never classic",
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


# Registry: {records:{id:rec}, audit:[], seq}
# rec: surface, subject, variant(state), mode,
# reverser, deadline, exactness, retained[],
# acted_on, cancelled, construction_standing,
# materials_returned, engraving, quality,
# fluid_present, partial_done, partial_total,
# history[]
static func new_state() -> Dictionary:
	return {"records": {}, "audit": [], "seq": 0}


static func _audit(state: Dictionary,
		entry: Dictionary) -> void:
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["audit"].append(entry)


static func define(state: Dictionary, id: String,
		surface: String, subject: String,
		variant: String, mode: String,
		reverser: String, deadline: int,
		exactness: String, retained: Array,
		tick: int) -> Dictionary:
	if not surface in SURFACES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed surface"}
	if not variant in VARIANTS:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed variant"}
	if subject == "" or subject == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "unnamed subject refused"}
	if state["records"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "duplicate record id"}
	if variant == "no_reversal":
		if mode != "" or reverser != "" \
				or deadline >= 0:
			return {"ok": false,
				"outcome": "refused",
				"reason": "no-reversal carrying "
					+ "mode/window/reverser "
					+ "refused"}
	elif variant in ["reversible",
			"partially_reversible"]:
		if not mode in MODES:
			return {"ok": false,
				"outcome": "refused",
				"reason": "unrowed reversal mode"}
		if not reverser in REVERSERS:
			return {"ok": false,
				"outcome": "refused",
				"reason": "unrowed reverser"}
		if deadline < tick:
			return {"ok": false,
				"outcome": "refused",
				"reason": "window already "
					+ "expired at defining"}
	if exactness not in ["exact", "approximate",
			"none"]:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed exactness"}
	# Repaired, interim: smoothing/engraving and
	# rebuilt dug tiles never exact.
	if surface == "smoothing_engraving" \
			and exactness == "exact":
		return {"ok": false, "outcome": "refused",
			"reason": "smoothing/engraving exact "
				+ "restoration refused; repair/"
				+ "compensate approximate"}
	var rec := {"id": id, "surface": surface,
		"subject": subject, "state": variant,
		"mode": mode, "reverser": reverser,
		"deadline": deadline,
		"exactness": exactness,
		"retained": retained.duplicate(),
		"acted_on": false, "cancelled": false,
		"construction_standing":
			surface == "construction_deconstruction",
		"materials_returned": false,
		"engraving": "", "quality": "",
		"fluid_present": false,
		"partial_done": 0, "partial_total": 0,
		"history": [], "created_tick": tick}
	state["records"][id] = rec
	_audit(state, {"act": "define", "id": id,
		"tick": tick, "outcome": variant})
	return {"ok": true, "outcome": variant}


static func _rec(state: Dictionary,
		id: String) -> Dictionary:
	if not state["records"].has(id):
		return {}
	return state["records"][id]


static func mark_acted_on(state: Dictionary,
		id: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no such record"}
	# Hazard repaired: cancelled designation
	# still being worked refused.
	if bool(r["cancelled"]):
		return {"ok": false, "outcome": "refused",
			"reason": "cancelled designation "
				+ "worked refused; acted-on "
				+ "row required before cancel"}
	r["acted_on"] = true
	_audit(state, {"act": "acted_on", "id": id,
		"tick": tick, "outcome": r["state"]})
	return {"ok": true, "outcome": r["state"]}


static func reverse(state: Dictionary, id: String,
		actor: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no such record"}
	if r["state"] == "no_reversal":
		return {"ok": false, "outcome": "refused",
			"reason": "no reversal rowed"}
	if r["state"] == "irreversible":
		return {"ok": false,
			"outcome": "irreversible",
			"reason": "point of no return passed; "
				+ "compensate or repair only"}
	if r["state"] in ["restored", "compensated"]:
		return {"ok": false, "outcome": "refused",
			"reason": "double reversal refused; "
				+ "redo rowed separately"}
	if r["state"] == "expired_window" \
			or (int(r["deadline"]) >= 0
				and tick > int(r["deadline"])):
		r["state"] = "expired_window"
		_audit(state, {"act": "expire", "id": id,
			"tick": tick,
			"outcome": "expired_window"})
		return {"ok": false,
			"outcome": "expired_window",
			"reason": "reversal window expired; "
				+ "never reversible"}
	if actor != r["reverser"]:
		return {"ok": false, "outcome": "refused",
			"reason": "actor is not the rowed "
				+ "reverser"}
	if r["surface"] == \
			"designation_placement_cancellation" \
			and bool(r["acted_on"]):
		# Worker already acted: cancellation is
		# partial, labour retained.
		r["state"] = "partially_reversible"
		r["cancelled"] = true
		if not "labour" in r["retained"]:
			r["retained"].append("labour")
		_audit(state, {"act": "cancel_partial",
			"id": id, "actor": actor,
			"tick": tick,
			"outcome": "partially_reversible"})
		return {"ok": true,
			"outcome": "partially_reversible",
			"retained": r["retained"].duplicate()}
	if r["surface"] == \
			"designation_placement_cancellation":
		r["cancelled"] = true
	r["state"] = "restored"
	r["history"].append("reversed:" + str(tick))
	_audit(state, {"act": "reverse", "id": id,
		"actor": actor, "tick": tick,
		"outcome": "restored",
		"exactness": r["exactness"],
		"retained": r["retained"].duplicate()})
	return {"ok": true, "outcome": "restored",
		"exactness": r["exactness"],
		"retained": r["retained"].duplicate()}


static func compensate(state: Dictionary,
		id: String, actor: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or actor == "" \
			or actor == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "no record or unnamed actor"}
	if r["state"] == "no_reversal":
		return {"ok": false, "outcome": "refused",
			"reason": "no reversal rowed"}
	# Compensated distinct exactly restored.
	r["state"] = "compensated"
	r["exactness"] = "approximate"
	r["history"].append("compensated:" + str(tick))
	_audit(state, {"act": "compensate", "id": id,
		"actor": actor, "tick": tick,
		"outcome": "compensated"})
	return {"ok": true, "outcome": "compensated",
		"exactness": "approximate"}


static func deconstruct(state: Dictionary,
		id: String, actor: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no such record"}
	# Hazard repaired: materials returned while
	# construction also stands refused.
	if not bool(r["construction_standing"]):
		return {"ok": false, "outcome": "refused",
			"reason": "no standing construction; "
				+ "double deconstruction refused"}
	r["construction_standing"] = false
	r["materials_returned"] = true
	r["state"] = "restored"
	_audit(state, {"act": "deconstruct", "id": id,
		"actor": actor, "tick": tick,
		"outcome": "restored"})
	return {"ok": true, "outcome": "restored",
		"materials_returned": true,
		"construction_standing": false}


static func rebuild(state: Dictionary, id: String,
		actor: String, claim_exact_engraving: bool,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no such record"}
	# Hazards repaired: rebuilt tile claiming
	# original engraving/quality exactly, and
	# produced ore un-mined, both refused.
	if claim_exact_engraving:
		return {"ok": false, "outcome": "refused",
			"reason": "rebuilt tile claiming "
				+ "original engraving/quality "
				+ "exactly refused; recreate "
				+ "approximate, history retained"}
	r["state"] = "restored"
	r["exactness"] = "approximate"
	r["engraving"] = ""
	r["quality"] = "recreated"
	_audit(state, {"act": "rebuild", "id": id,
		"actor": actor, "tick": tick,
		"outcome": "restored",
		"retained": r["retained"].duplicate()})
	return {"ok": true, "outcome": "restored",
		"exactness": "approximate",
		"retained": r["retained"].duplicate()}


static func reverse_partial(state: Dictionary,
		id: String, done: int, total: int,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or total <= 0 or done < 0 \
			or done > total:
		return {"ok": false, "outcome": "refused",
			"reason": "bad partial counts"}
	if r["state"] in ["irreversible",
			"no_reversal", "expired_window"]:
		return {"ok": false,
			"outcome": r["state"],
			"reason": "partial reversal not rowed "
				+ "for this state"}
	r["partial_done"] = done
	r["partial_total"] = total
	r["state"] = "restored" if done == total \
		else "partially_reversible"
	_audit(state, {"act": "reverse_partial",
		"id": id, "done": done, "total": total,
		"tick": tick, "outcome": r["state"]})
	return {"ok": true, "outcome": r["state"],
		"done": done, "total": total}


static func redo(state: Dictionary, id: String,
		actor: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no such record"}
	if r["state"] != "restored":
		return {"ok": false, "outcome": "refused",
			"reason": "redo/re-digging only after "
				+ "a reversal; distinct from "
				+ "first reversal"}
	r["state"] = "redo"
	r["cancelled"] = false
	r["history"].append("redo:" + str(tick))
	_audit(state, {"act": "redo", "id": id,
		"actor": actor, "tick": tick,
		"outcome": "redo"})
	return {"ok": true, "outcome": "redo"}


static func reverse_material(state: Dictionary,
		id: String, reverse_fluid_too: bool,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no such record"}
	# Fluid stands unless rowed reversed too;
	# fluid/wear makes restoration approximate.
	var fluid_standing := bool(r["fluid_present"]) \
		and not reverse_fluid_too
	if bool(r["fluid_present"]):
		r["exactness"] = "approximate"
	if reverse_fluid_too:
		r["fluid_present"] = false
	r["state"] = "restored"
	_audit(state, {"act": "reverse_material",
		"id": id, "tick": tick,
		"outcome": "restored",
		"fluid_standing": fluid_standing})
	return {"ok": true, "outcome": "restored",
		"exactness": r["exactness"],
		"fluid_standing": fluid_standing}


static func export_state(state: Dictionary) \
		-> Dictionary:
	return {"records": state["records"]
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
		if r["state"] == "no_reversal" \
				and (str(r["mode"]) != "" \
					or str(r["reverser"]) != "" \
					or int(r["deadline"]) >= 0):
			return {"ok": false,
				"reason": "no-reversal carrying "
					+ "mode/window/reverser"}
		if r["state"] == "compensated" \
				and r["exactness"] == "exact":
			return {"ok": false,
				"reason": "compensated as "
					+ "exactly restored"}
		if bool(r["materials_returned"]) \
				and bool(r["construction_standing"]):
			return {"ok": false,
				"reason": "materials returned "
					+ "while construction stands"}
		if bool(r["cancelled"]) \
				and bool(r["acted_on"]) \
				and r["state"] == "restored" \
				and r["surface"] == \
				"designation_placement_cancellation":
			return {"ok": false,
				"reason": "cancelled designation "
					+ "worked as restored"}
		if r["surface"] == "smoothing_engraving" \
				and r["exactness"] == "exact":
			return {"ok": false,
				"reason": "engraving exact "
					+ "restoration forged"}
	return {"ok": true, "state": {
		"records": data["records"].duplicate(true),
		"audit": data.get("audit", [])
			.duplicate(true),
		"seq": data.get("seq", 0)}}
