extends RefCounted
## Prompt 19.40 sole owner: health-screen patient and
## body-part identity through transformation, amputation
## and death. Host Prompt 19.4 owns the health screen
## (patients, treatment, supplies) and is cited, never
## restated; part lineage heir discipline cites 19.38,
## tombstones cite 20.21. Identity records use the single
## template owned by Prompt 70.29 (entity class, identity
## key form, transition, heir/successor rule, reference
## class, fate, ID reuse/epoch, stale presentation,
## VERIFY row), cited never redefined; subordinate
## registers 140.17/444.14 cited by label only.
## Built before 70.29 lands: rows are candidate interim
## project-chosen non-classic behind VERIFY-37.13-identity,
## PARTIAL naming 70.29 and VERIFY-37.13-identity.
## Exact surface first: ref45 status tabs Animals Kitchen
## Stone Stocks Justice (no Health tab without a chief);
## interface.txt pins D_STATUS z and
## D_STATUS_OVERALL_HEALTH_RECENTER r; entity_default
## CHIEF_MEDICAL_DWARF NUMBER:1
## RESPONSIBILITY:HEALTH_MANAGEMENT (19.4). No genuine
## staging pins what classic does to a treatment job,
## reservation, record or health row when the patient
## transforms, dies, ghosts, is raised, or loses the part
## under treatment, so none is claimed.
## Interim ruling: references bind the stable person ID
## and, for treatment, the named body-part ID -- never
## name, screen position or proximity, so a namesake is
## never treated and a part carried elsewhere still
## resolves by ID. Transformation cancels queued
## treatment (the form the plan was made for is gone;
## re-diagnosis required) while the record and row follow
## the person, marked transformed. Death cancels treatment
## and releases each reservation exactly once, tombstones
## the record (addressable history, never treatable) and
## removes the row. Ghosthood and undead raising resume
## nothing: the record stays tombstoned, no row returns,
## and the raised undead is a successor epoch, not the
## old patient. Amputation forks the severed part to a
## successor item entity; only jobs targeting that part
## cancel, other treatment follows the person. A severed
## part is never a patient and its references never
## resolve to the person, nor the reverse.
## Hazard rulings (faithful-vs-repaired, interim labelled):
## treatment executing on a corpse, ghost or namesake =
## repaired (cancel at death, refuse creation for ghost/
## undead, resolve by ID alone); a severed part's
## references resolving to the person or the reverse =
## repaired (part forks to its own item identity with a
## printed lineage chain); a raised patient silently
## inheriting or silently losing the old record =
## repaired (record tombstone is explicit, resumption is
## refused with notice, never silent either way).
const REGISTER_IDS := ["VERIFY-37.13-identity"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.29"
const TRANSITIONS := ["transformation", "death",
	"ghosthood", "undead_raising", "amputation",
	"part_consumption_crafting"]
const REFERENCE_CLASSES := ["treatment_job",
	"supply_reservation", "diagnosis_record",
	"health_row_selection"]
const FATE_VOCAB := ["follow person", "follow part-item",
	"tombstone", "cancel with notice", "impossible"]
# Fate matrix: "transition|reference" ->
# [fate, target_before, heir/resumption rule, surface].
# target_before is person, named body part, or the record
# itself, per Prompt 19.40 clause 1.
const MATRIX := {
	"transformation|treatment_job": ["cancel with notice",
		"named body part",
		"no heir: plan was made for the old form; "
			+ "re-diagnosis creates fresh jobs",
		"job leaves the queue with notice; nothing "
			+ "executes on the transformed form"],
	"transformation|supply_reservation":
		["cancel with notice", "record itself",
		"released exactly once with its job",
		"reservation freed; supplies return to stock"],
	"transformation|diagnosis_record": ["follow person",
		"record itself",
		"old record continued, marked transformed; "
			+ "same epoch, same person ID",
		"record stays addressable and treatable after "
			+ "re-diagnosis"],
	"transformation|health_row_selection":
		["follow person", "person",
		"row and selection follow the person ID",
		"row persists while problems remain, marked "
			+ "transformed; selection unchanged"],
	"death|treatment_job": ["cancel with notice",
		"named body part",
		"no heir: treatment never executes on a corpse",
		"job leaves the queue with notice at death"],
	"death|supply_reservation": ["cancel with notice",
		"record itself",
		"released exactly once at death; later "
			+ "transitions release nothing again",
		"reservation freed; supplies return to stock"],
	"death|diagnosis_record": ["tombstone",
		"record itself",
		"record tombstoned citing 20.21; addressable "
			+ "for history, never treatable, no resumption",
		"record leaves the treatable set; history "
			+ "lookup by person ID still resolves"],
	"death|health_row_selection": ["cancel with notice",
		"person",
		"row removed; selection re-points by row order, "
			+ "never to a namesake by name",
		"row disappears with notice; no dead patient "
			+ "row is selectable"],
	"ghosthood|treatment_job": ["impossible",
		"named body part",
		"no live job can exist: death already cancelled "
			+ "it; creating one for a ghost is refused",
		"no job is shown or queued for a ghost"],
	"ghosthood|supply_reservation": ["impossible",
		"record itself",
		"no reservation can exist: released at death, "
			+ "exactly once",
		"nothing is held for a ghost"],
	"ghosthood|diagnosis_record": ["tombstone",
		"record itself",
		"tombstone stands; ghosthood resumes no record "
			+ "and starts no fresh one",
		"history lookup resolves; ghost is not a patient"],
	"ghosthood|health_row_selection": ["impossible",
		"person",
		"row was removed at death; a ghost never "
			+ "re-enters the patient list",
		"no row; selecting a stale row refuses"],
	"undead_raising|treatment_job": ["impossible",
		"named body part",
		"no live job can exist: death already cancelled "
			+ "it; the undead successor is not treatable",
		"no job is shown or queued for the undead"],
	"undead_raising|supply_reservation": ["impossible",
		"record itself",
		"no reservation can exist: released at death, "
			+ "exactly once",
		"nothing is held for the undead"],
	"undead_raising|diagnosis_record": ["tombstone",
		"record itself",
		"raised undead is a successor epoch, not the "
			+ "old patient: record stays tombstoned, "
			+ "neither silently inherited nor silently "
			+ "lost; a fresh record exists only if the "
			+ "person is genuinely restored to living "
			+ "citizenship, linked to the tombstone",
		"history lookup resolves; undead shows no "
			+ "resumed record"],
	"undead_raising|health_row_selection": ["impossible",
		"person",
		"row was removed at death and does not return "
			+ "for the undead successor",
		"no row; selecting a stale row refuses"],
	"amputation|treatment_job": ["cancel with notice",
		"named body part",
		"only jobs targeting the severed part cancel; "
			+ "jobs on other parts follow the person",
		"part job leaves the queue with notice; other "
			+ "treatment stays queued"],
	"amputation|supply_reservation": ["cancel with notice",
		"record itself",
		"the severed part job's reservation is released "
			+ "exactly once; other reservations stand",
		"freed supplies return to stock"],
	"amputation|diagnosis_record": ["follow person",
		"record itself",
		"old record continued; the severed part is "
			+ "marked severed in the record history",
		"record stays treatable for remaining parts"],
	"amputation|health_row_selection": ["follow person",
		"person",
		"row and selection follow the person ID; the "
			+ "part-item never becomes a patient row",
		"row persists; severed part shows only as an "
			+ "item, never as a treatable patient"],
	"part_consumption_crafting|treatment_job":
		["impossible", "named body part",
		"a severed part-item is never treatable; no job "
			+ "can target it",
		"no job is shown for the part or product"],
	"part_consumption_crafting|supply_reservation":
		["impossible", "record itself",
		"no reservation can exist for a part-item",
		"nothing is held for the part or product"],
	"part_consumption_crafting|diagnosis_record":
		["follow part-item", "named body part",
		"provenance lineage follows the part-item into "
			+ "refuse, memorial or craft product citing "
			+ "19.38 heir discipline; the person's "
			+ "medical record itself is unchanged",
		"product history names the part and person IDs; "
			+ "record surface unchanged"],
	"part_consumption_crafting|health_row_selection":
		["impossible", "named body part",
		"the part was never a patient row and the "
			+ "product never becomes one",
		"no row for part or product"],
}
const HAZARDS := [
	["treatment_on_corpse_ghost_namesake", "repaired",
		"cancel at death, refuse creation for ghost or "
			+ "undead, resolve by stable ID alone"],
	["part_reference_resolves_to_person_or_reverse",
		"repaired",
		"part forks to successor item identity with "
			+ "printed lineage; person and part keys "
			+ "never substitute"],
	["raised_patient_silent_record_inherit_or_loss",
		"repaired",
		"explicit tombstone plus refused resumption "
			+ "with notice; successor epoch printed"],
]

static func census() -> Array:
	var out: Array = []
	for t in TRANSITIONS:
		for r in REFERENCE_CLASSES:
			out.append(tuple_for(t, r))
	return out

static func tuple_for(transition: String,
		reference_class: String) -> Dictionary:
	var key := transition + "|" + reference_class
	if not MATRIX.has(key):
		return {}
	var row: Array = MATRIX[key]
	return {
		"entity_class": "patient/body-part",
		"identity_key_form": "stable person ID; named "
			+ "body-part ID for part references; name, "
			+ "position and proximity never resolve",
		"transition": transition,
		"heir_rule": str(row[2]),
		"reference_class": reference_class,
		"target_before": str(row[1]),
		"fate": str(row[0]),
		"impossible": str(row[0]) == "impossible",
		"id_reuse_epoch": "person ID never reused; "
			+ "undead raising opens a successor epoch "
			+ "under the same ID, record epoch unchanged",
		"stale_presentation": str(row[3]),
		"surface": str(row[3]),
		"verify_row": "VERIFY-37.13-identity",
		"label": "candidate interim project-chosen "
			+ "non-classic",
		"template_owner": TEMPLATE_OWNER,
	}

static func validate() -> Array:
	var errs: Array = []
	if census().size() != 24:
		errs.append("census size")
	for t in TRANSITIONS:
		for r in REFERENCE_CLASSES:
			var row := tuple_for(t, r)
			if row.is_empty():
				errs.append("missing " + t + "|" + r)
			elif not FATE_VOCAB.has(str(row["fate"])):
				errs.append("fate vocab " + t + "|" + r)
	return errs

static func new_episode(person_id: int, name: String,
		parts: Array) -> Dictionary:
	var part_map: Dictionary = {}
	for p in parts:
		var pid := int(p.get("part_id", 0))
		part_map[str(pid)] = {
			"part_id": pid, "name": str(p.get("name", "")),
			"attached": true, "item_id": 0,
			"consumed": false, "product_id": 0,
			"lineage": [{"link": "person_to_part",
				"person_id": person_id, "part_id": pid,
				"identity": "continues"}],
		}
	return {
		"person_id": person_id, "name": name,
		"status": "living", "form": "original",
		"epoch": 1, "parts": part_map,
		"jobs": [], "reservations": [],
		"record": {"person_id": person_id,
			"status": "active", "epoch": 1, "marker": ""},
		"row": {"person_id": person_id, "present": true,
			"marker": ""},
		"selection_person_id": person_id,
		"notices": [],
	}

static func add_treatment(state: Dictionary, job_id: int,
		part_id: int, reservation_id: int) -> Dictionary:
	if str(state.get("status", "")) not in ["living",
			"transformed"]:
		return {"ok": false, "reason":
			"patient not living: " + str(state["status"])}
	var part: Dictionary = (state["parts"] as Dictionary) \
		.get(str(part_id), {})
	if part.is_empty() or not bool(part.get("attached",
			false)):
		return {"ok": false, "reason":
			"part not attached to person "
				+ str(state["person_id"])}
	(state["jobs"] as Array).append({
		"job_id": job_id,
		"person_id": int(state["person_id"]),
		"part_id": part_id, "status": "queued"})
	(state["reservations"] as Array).append({
		"reservation_id": reservation_id,
		"job_id": job_id, "status": "reserved",
		"releases": 0})
	return {"ok": true, "job_id": job_id,
		"person_id": int(state["person_id"]),
		"part_id": part_id}

static func _cancel_job(state: Dictionary,
		job: Dictionary) -> void:
	if str(job["status"]) != "queued":
		return
	job["status"] = "cancelled"
	(state["notices"] as Array).append(
		"treatment job " + str(job["job_id"])
			+ " cancelled for person "
			+ str(state["person_id"]))
	for res in state["reservations"]:
		if int(res["job_id"]) == int(job["job_id"]) \
				and str(res["status"]) == "reserved":
			res["status"] = "released"
			res["releases"] = int(res["releases"]) + 1

static func _cancel_jobs(state: Dictionary,
		only_part_id: int = -1) -> void:
	for job in state["jobs"]:
		if only_part_id >= 0 \
				and int(job["part_id"]) != only_part_id:
			continue
		_cancel_job(state, job)

static func apply_transition(state: Dictionary,
		transition: String,
		opts: Dictionary = {}) -> Dictionary:
	if transition not in TRANSITIONS:
		return {"ok": false, "reason": "unknown transition"}
	var status := str(state.get("status", ""))
	match transition:
		"transformation":
			if status not in ["living", "transformed"]:
				return {"ok": false, "reason":
					"only a living patient transforms"}
			_cancel_jobs(state)
			state["status"] = "transformed" \
				if status == "living" else "living"
			state["form"] = "transformed" \
				if status == "living" else "original"
			(state["record"] as Dictionary)["marker"] = \
				"transformed" if status == "living" else ""
			(state["row"] as Dictionary)["marker"] = \
				"transformed" if status == "living" else ""
			(state["row"] as Dictionary)["present"] = true
		"death":
			if status not in ["living", "transformed"]:
				return {"ok": false, "reason":
					"only a living patient dies"}
			_cancel_jobs(state)
			state["status"] = "dead"
			(state["record"] as Dictionary)["status"] = \
				"tombstone"
			(state["row"] as Dictionary)["present"] = false
			(state["row"] as Dictionary)["marker"] = "dead"
			if int(state["selection_person_id"]) == \
					int(state["person_id"]):
				state["selection_person_id"] = 0
			(state["notices"] as Array).append(
				"patient " + str(state["person_id"])
					+ " died; record tombstoned")
		"ghosthood":
			if status != "dead":
				return {"ok": false, "reason":
					"only the dead become ghosts"}
			state["status"] = "ghost"
			(state["notices"] as Array).append(
				"ghost of person "
					+ str(state["person_id"])
					+ " resumes no medical record")
		"undead_raising":
			if status != "dead":
				return {"ok": false, "reason":
					"only a corpse is raised undead"}
			state["status"] = "undead"
			state["epoch"] = int(state["epoch"]) + 1
			(state["notices"] as Array).append(
				"undead successor epoch "
					+ str(state["epoch"]) + " of person "
					+ str(state["person_id"])
					+ "; record tombstone stands, "
					+ "resumption refused")
		"amputation":
			if status not in ["living", "transformed"]:
				return {"ok": false, "reason":
					"only a living patient is amputated"}
			var pid := int(opts.get("part_id", 0))
			var part: Dictionary = (state["parts"] \
				as Dictionary).get(str(pid), {})
			if part.is_empty() or not bool(part.get(
					"attached", false)):
				return {"ok": false, "reason":
					"part not attached"}
			part["attached"] = false
			part["item_id"] = int(opts.get("item_id",
				pid + 100000))
			(part["lineage"] as Array).append({
				"link": "part_to_item",
				"part_id": pid,
				"item_id": int(part["item_id"]),
				"identity": "forks to successor"})
			_cancel_jobs(state, pid)
			(state["record"] as Dictionary)["marker"] = \
				"part " + str(pid) + " severed"
		"part_consumption_crafting":
			var pid2 := int(opts.get("part_id", 0))
			var part2: Dictionary = (state["parts"] \
				as Dictionary).get(str(pid2), {})
			if part2.is_empty() or bool(part2.get(
					"attached", true)) or bool(part2.get(
					"consumed", false)):
				return {"ok": false, "reason":
					"no severed part-item to consume"}
			part2["consumed"] = true
			part2["product_id"] = int(opts.get(
				"product_id", pid2 + 200000))
			(part2["lineage"] as Array).append({
				"link": "item_to_product",
				"item_id": int(part2["item_id"]),
				"product_id": int(part2["product_id"]),
				"product_name": str(opts.get(
					"product_name", "craft product")),
				"identity": "continues as provenance"})
	var outcomes: Dictionary = {}
	for r in REFERENCE_CLASSES:
		outcomes[r] = str(tuple_for(transition, r)["fate"])
	return {"ok": true, "transition": transition,
		"outcomes": outcomes,
		"status": str(state["status"])}

static func resolve_patient(patients: Array,
		person_id: int) -> Dictionary:
	# Identity key alone: name, position and proximity
	# never resolve, so a namesake is never returned.
	for p in patients:
		if int(p.get("person_id", 0)) == person_id:
			return p
	return {}

static func resolve_part(state: Dictionary,
		part_id: int) -> Dictionary:
	return (state["parts"] as Dictionary).get(
		str(part_id), {})

static func record_treatable(state: Dictionary) -> bool:
	return str((state["record"] as Dictionary)["status"]) \
		== "active" and str(state["status"]) in \
		["living", "transformed"]

static func row_selectable(state: Dictionary) -> bool:
	return bool((state["row"] as Dictionary)["present"]) \
		and str(state["status"]) in ["living",
			"transformed"]

static func lineage_chain(state: Dictionary,
		part_id: int) -> Array:
	var part := resolve_part(state, part_id)
	if part.is_empty():
		return []
	return (part["lineage"] as Array).duplicate(true)
