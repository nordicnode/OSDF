extends RefCounted
## Prompt 2.25: tile obligation forms. Sole owner of
## whether designations oblige digging/building,
## deadlines and excuse on unreachable/forbidden
## tiles. Host Prompt 2.24 cited, restated none.
## Template Prompt 70.48 cited, never redefined;
## registers 140.33/444.30 by label only; conflicting
## duties cite round 35 for which duty wins. All rows
## interim, project-chosen, non-classic, PARTIAL
## naming VERIFY-53.16-2-25-obligation. Genuine
## 0.47.05 init/interface checked 2026-12-19 names
## only mandate announcement tokens (NEW_MANDATE,
## NEW_WORK_MANDATE, MANDATE_ENDS) and a building
## expand/contract bind; no duty source, obligor,
## obligee, standard, deadline, discharge, breach,
## excuse, sanction, delegation or transfer rule for
## designations is claimed.

const VERIFY_ID := "VERIFY-53.16-2-25-obligation"
const SURFACES := ["tile_types_shapes",
	"floors_walls_ramps_stairs", "constructions",
	"designation_digging"]
const FORMS := ["duty_source", "obligor_obligee",
	"performance_standard_deadline",
	"discharge_fulfilment", "breach_default",
	"excuse_impossibility", "sanction_remedy",
	"delegation_substitution",
	"transfer_inheritance", "conflicting_duties",
	"player_simulation_boundary"]
const VARIANTS := ["fulfilled", "pending", "overdue",
	"breached", "excused", "discharged",
	"transferred", "no_obligation"]
const SOURCES := ["office", "promise", "debt",
	"contract", "mandate", "custom", "need"]
# Round 35 cited for which duty wins: printed
# interim priority, higher wins one tile.
const SOURCE_RANK := {"mandate": 6, "contract": 5,
	"office": 4, "need": 3, "promise": 2,
	"debt": 1, "custom": 0}
const EXCUSE_CAUSES := ["unreachable", "flooded",
	"forbidden", "occupied"]
const TRANSFER_CAUSES := ["death", "appointment",
	"absence"]
const REQUIRED_FIELDS := ["id", "surface", "form",
	"variant", "impossible", "reason", "duty_source",
	"obligor", "obligee", "standard", "deadline",
	"discharge_act", "breach_definition", "excuse",
	"sanction_remedy", "delegation_substitution",
	"transfer_inheritance", "conflicting_duties",
	"player_simulation_boundary", "identities",
	"decided_by", "decided_when", "audit_record",
	"persistence", "unknown_representation",
	"feedback_surface", "verify_id", "interim_label"]


static func _impossible(surface: String, form: String,
		variant: String) -> String:
	if form == "transfer_inheritance" \
			and variant == "no_obligation":
		return "no obligation held, so nothing " \
			+ "transfers or is inherited"
	if form == "player_simulation_boundary" \
			and variant == "transferred":
		return "the player-versus-simulation " \
			+ "boundary is not transferred"
	if surface == "tile_types_shapes" \
			and form == "excuse_impossibility" \
			and variant == "excused":
		return "a shape alone is excused nothing; " \
			+ "excuse attaches to an obligor"
	if surface == "tile_types_shapes" \
			and form == "sanction_remedy" \
			and variant == "breached":
		return "a shape alone bears no sanction; " \
			+ "sanction attaches to an obligor"
	if surface == "designation_digging" \
			and form == "discharge_fulfilment" \
			and variant == "no_obligation":
		return "availability alone creates no duty " \
			+ "to discharge or fulfil"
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
					"id": surface + "/" + form + "/"
						+ variant,
					"surface": surface, "form": form,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"duty_source": "office/promise/"
						+ "debt/contract/mandate/"
						+ "custom/need rowed, or no "
						+ "duty source recorded where "
						+ "designation marks "
						+ "availability only",
					"obligor": "named digger/builder/"
						+ "office holder, or no "
						+ "obligor where availability "
						+ "only; unknown never binds",
					"obligee": "named player/office/"
						+ "burrow, or no obligee "
						+ "where availability only",
					"standard": "completion standard "
						+ "rowed per surface: dug/"
						+ "smoothed/engraved tile, "
						+ "finished structure with "
						+ "materials supplied, "
						+ "partial construction counts "
						+ "partial, never fulfilled",
					"deadline": "rowed deadline tick "
						+ "and breach tick, or no "
						+ "deadline in words; pending "
						+ "before deadline, overdue "
						+ "after, breached only after "
						+ "breach tick unexcused",
					"discharge_act": "discharge only "
						+ "by obligee release; "
						+ "fulfilled is performance, "
						+ "distinct from discharged",
					"breach_definition": "unexcused "
						+ "non-performance past breach "
						+ "tick; unreachable, flooded, "
						+ "forbidden or occupied is "
						+ "excuse, never breach",
					"excuse": "unreachable/flooded/"
						+ "forbidden/occupied suspends "
						+ "the duty excused, sanction "
						+ "none, never silently "
						+ "discharged; resume on clear",
					"sanction_remedy": "rowed report/"
						+ "remedy on breach only, or "
						+ "no sanction/remedy in words "
						+ "where none rowed; excused "
						+ "and no-obligation unsanctioned",
					"delegation_substitution":
						"delegation keeps original "
						+ "obligor liable, substitution "
						+ "replaces obligor, both "
						+ "rowed; or no delegation/"
						+ "substitution in words",
					"transfer_inheritance":
						"transfer on death/"
						+ "appointment/absence binds "
						+ "successor as rowed, "
						+ "transferred distinct from "
						+ "discharged; or no transfer/"
						+ "inheritance in words",
					"conflicting_duties": "one tile, "
						+ "round 35 cited: higher "
						+ "source rank wins, equal "
						+ "rank earlier duty stands, "
						+ "loser suspended never "
						+ "silently dropped",
					"player_simulation_boundary":
						"player designation marks "
						+ "availability unless a duty "
						+ "source is rowed; simulation "
						+ "never invents obligor, "
						+ "deadline or sanction",
					"identities": "tile/floor/wall/"
						+ "ramp/stair/construction/"
						+ "designation/digger/builder/"
						+ "burrow identities rowed",
					"decided_by": "obligation owner "
						+ "at event time, before the "
						+ "performance it governs",
					"decided_when": "at creation, "
						+ "deadline, excuse, discharge, "
						+ "delegation or transfer event",
					"audit_record": "source/obligor/"
						+ "obligee/standard/deadline/"
						+ "state/actor/tick/reporter/"
						+ "observers retained",
					"persistence": "source/obligor/"
						+ "obligee/standard/deadline/"
						+ "state verbatim across save/"
						+ "load/retire/transform/"
						+ "transfer/mode-transfer",
					"unknown_representation":
						"unknown/unmapped obligation "
						+ "is no-obligation, never "
						+ "binding, never excused",
					"feedback_surface": "tile/"
						+ "designation/duty source/"
						+ "obligor/obligee/standard/"
						+ "deadline/state shown where "
						+ "rowed; interim never classic",
					"verify_id": VERIFY_ID,
					"interim_label": "interim "
						+ "project-chosen non-classic",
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
		"impossible": c["impossible"], "errors": errors}


# Registry state: {duties: {id: duty}, audit: [],
# seq: int}. Duty: {id, tile, source, obligor,
# obligee, standard, deadline, breach_tick, state,
# excuse_cause, sanction, progress, created_tick,
# discharged_by, was_fulfilled, liable}.
static func new_state() -> Dictionary:
	return {"duties": {}, "audit": [], "seq": 0}


static func _audit(state: Dictionary,
		entry: Dictionary) -> void:
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["audit"].append(entry)


static func _active(duty: Dictionary) -> bool:
	return duty["state"] in ["pending", "overdue",
		"transferred"]


static func create(state: Dictionary, id: String,
		tile: String, source: String,
		obligor: String, obligee: String,
		standard: String, deadline: int,
		breach_tick: int, tick: int) -> Dictionary:
	# Availability only: designation without a rowed
	# duty source creates no binding duty.
	if source == "availability" or source == "":
		_audit(state, {"act": "availability",
			"id": id, "tile": tile, "tick": tick,
			"outcome": "no_obligation"})
		return {"ok": true, "outcome": "no_obligation",
			"binding": false}
	if not source in SOURCES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed duty source"}
	if obligor == "" or obligor == "unknown" \
			or obligee == "" or obligee == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "unknown obligor/obligee never binds"}
	if standard == "":
		return {"ok": false, "outcome": "refused",
			"reason": "no performance standard rowed"}
	if deadline != -1 and deadline <= tick:
		return {"ok": false, "outcome": "refused",
			"reason": "deadline not after creation"}
	if deadline != -1 and breach_tick <= deadline:
		return {"ok": false, "outcome": "refused",
			"reason": "breach tick not after deadline"}
	if state["duties"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "duplicate duty id"}
	var duty := {"id": id, "tile": tile,
		"source": source, "obligor": obligor,
		"obligee": obligee, "standard": standard,
		"deadline": deadline, "breach_tick": breach_tick,
		"state": "pending", "excuse_cause": "",
		"sanction": "", "progress": "none",
		"created_tick": tick, "discharged_by": "",
		"was_fulfilled": false, "liable": obligor}
	# Conflicting duties on one tile: round 35 cited,
	# higher source rank wins, equal earlier stands,
	# loser suspended, never unresolved.
	var outcome := "pending"
	for other_id in state["duties"]:
		var other: Dictionary = state["duties"][other_id]
		if other["tile"] != tile or not _active(other):
			continue
		if int(SOURCE_RANK[source]) \
				> int(SOURCE_RANK[other["source"]]):
			other["state"] = "suspended_conflict"
			_audit(state, {"act": "conflict",
				"id": other_id, "winner": id,
				"tick": tick, "outcome": "suspended"})
		else:
			duty["state"] = "suspended_conflict"
			outcome = "suspended_conflict"
			_audit(state, {"act": "conflict",
				"id": id, "winner": other_id,
				"tick": tick, "outcome": "suspended"})
	state["duties"][id] = duty
	_audit(state, {"act": "create", "id": id,
		"tile": tile, "source": source,
		"obligor": obligor, "obligee": obligee,
		"tick": tick, "outcome": outcome})
	return {"ok": true, "outcome": outcome,
		"binding": true, "state": duty["state"]}


static func perform(state: Dictionary, id: String,
		partial: bool, tick: int) -> Dictionary:
	if not state["duties"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no such duty; no-obligation "
				+ "is not fulfilled"}
	var duty: Dictionary = state["duties"][id]
	if not _active(duty):
		return {"ok": false, "outcome": "refused",
			"reason": "duty not active: "
				+ str(duty["state"])}
	if partial:
		duty["progress"] = "partial"
		_audit(state, {"act": "partial", "id": id,
			"tick": tick, "outcome": "pending"})
		return {"ok": true, "outcome": "pending",
			"progress": "partial"}
	duty["state"] = "fulfilled"
	duty["was_fulfilled"] = true
	duty["progress"] = "complete"
	_audit(state, {"act": "fulfil", "id": id,
		"tick": tick, "outcome": "fulfilled"})
	return {"ok": true, "outcome": "fulfilled"}


static func discharge(state: Dictionary, id: String,
		by: String, tick: int) -> Dictionary:
	if not state["duties"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no duty to discharge"}
	var duty: Dictionary = state["duties"][id]
	if by != duty["obligee"]:
		return {"ok": false, "outcome": "refused",
			"reason": "discharge only by obligee"}
	if duty["state"] in ["discharged", "breached"]:
		return {"ok": false, "outcome": "refused",
			"reason": "already " + str(duty["state"])}
	duty["state"] = "discharged"
	duty["discharged_by"] = by
	_audit(state, {"act": "discharge", "id": id,
		"by": by, "tick": tick,
		"outcome": "discharged"})
	return {"ok": true, "outcome": "discharged",
		"was_fulfilled": duty["was_fulfilled"]}


static func excuse(state: Dictionary, id: String,
		cause: String, tick: int) -> Dictionary:
	if not cause in EXCUSE_CAUSES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed excuse cause"}
	if not state["duties"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "no-obligation is not excused"}
	var duty: Dictionary = state["duties"][id]
	if not _active(duty):
		return {"ok": false, "outcome": "refused",
			"reason": "duty not active"}
	# Excused suspends; never breach, never silently
	# discharged, sanction none.
	duty["state"] = "excused"
	duty["excuse_cause"] = cause
	duty["sanction"] = ""
	_audit(state, {"act": "excuse", "id": id,
		"cause": cause, "tick": tick,
		"outcome": "excused"})
	return {"ok": true, "outcome": "excused",
		"sanction": ""}


static func resume(state: Dictionary, id: String,
		tick: int) -> Dictionary:
	if not state["duties"].has(id):
		return {"ok": false, "outcome": "refused"}
	var duty: Dictionary = state["duties"][id]
	if duty["state"] != "excused":
		return {"ok": false, "outcome": "refused",
			"reason": "duty not excused"}
	duty["excuse_cause"] = ""
	duty["state"] = "overdue" \
		if int(duty["deadline"]) != -1 \
		and tick > int(duty["deadline"]) else "pending"
	_audit(state, {"act": "resume", "id": id,
		"tick": tick, "outcome": duty["state"]})
	return {"ok": true, "outcome": duty["state"]}


static func advance(state: Dictionary, id: String,
		tick: int) -> Dictionary:
	if not state["duties"].has(id):
		return {"ok": false, "outcome": "no_obligation"}
	var duty: Dictionary = state["duties"][id]
	if duty["state"] == "excused":
		return {"ok": true, "outcome": "excused",
			"sanction": ""}
	if not _active(duty):
		return {"ok": true, "outcome": duty["state"]}
	if int(duty["deadline"]) == -1:
		return {"ok": true, "outcome": "pending"}
	if tick > int(duty["breach_tick"]):
		duty["state"] = "breached"
		duty["sanction"] = "reported_default"
		_audit(state, {"act": "breach", "id": id,
			"tick": tick, "outcome": "breached",
			"sanction": duty["sanction"]})
		return {"ok": true, "outcome": "breached",
			"sanction": duty["sanction"]}
	if tick > int(duty["deadline"]):
		duty["state"] = "overdue"
		return {"ok": true, "outcome": "overdue"}
	return {"ok": true, "outcome": "pending"}


static func delegate(state: Dictionary, id: String,
		new_obligor: String, substitution: bool,
		tick: int) -> Dictionary:
	if not state["duties"].has(id) \
			or new_obligor == "" \
			or new_obligor == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "no duty or unknown delegate"}
	var duty: Dictionary = state["duties"][id]
	if not _active(duty):
		return {"ok": false, "outcome": "refused",
			"reason": "duty not active"}
	var old: String = duty["obligor"]
	duty["obligor"] = new_obligor
	if substitution:
		duty["liable"] = new_obligor
	# Delegation without substitution keeps the
	# original obligor liable.
	_audit(state, {"act": "substitute" if substitution
		else "delegate", "id": id, "from": old,
		"to": new_obligor, "tick": tick,
		"outcome": duty["state"]})
	return {"ok": true, "outcome": duty["state"],
		"liable": duty["liable"]}


static func transfer(state: Dictionary, id: String,
		new_obligor: String, cause: String,
		tick: int) -> Dictionary:
	if not cause in TRANSFER_CAUSES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed transfer cause"}
	if not state["duties"].has(id) \
			or new_obligor == "" \
			or new_obligor == "unknown":
		return {"ok": false, "outcome": "refused",
			"reason": "no duty or unknown successor"}
	var duty: Dictionary = state["duties"][id]
	if not _active(duty) \
			and duty["state"] != "excused":
		return {"ok": false, "outcome": "refused",
			"reason": "duty not transferable: "
				+ str(duty["state"])}
	duty["obligor"] = new_obligor
	duty["liable"] = new_obligor
	duty["state"] = "transferred"
	_audit(state, {"act": "transfer", "id": id,
		"cause": cause, "to": new_obligor,
		"tick": tick, "outcome": "transferred"})
	return {"ok": true, "outcome": "transferred",
		"deadline": duty["deadline"],
		"standard": duty["standard"]}


static func claim_hazard(claim: String) -> Dictionary:
	var hazards := {
		"designation_binding_where_availability":
			"availability rowed, no duty source",
		"unreachable_sanctioned_breach":
			"unreachable is excuse, never breach",
		"flooded_silently_discharged":
			"flooded suspends excused, duty stands",
		"two_duties_no_resolution":
			"round 35 rank resolves, loser suspended",
		"fulfilled_as_discharged":
			"performance is not obligee release",
		"pending_as_overdue":
			"overdue only past rowed deadline",
		"breached_as_excused":
			"breach is unexcused default",
		"transferred_as_discharged":
			"successor bound, duty stands",
		"no_obligation_as_excused":
			"nothing owed, nothing excused",
		"unknown_as_binding":
			"unknown obligation never binds",
	}
	if hazards.has(claim):
		return {"ok": false, "outcome": "refused",
			"reason": hazards[claim]}
	return {"ok": false, "outcome": "refused",
		"reason": "unrowed hazard claim"}


static func serialize(state: Dictionary) -> Dictionary:
	return {"duties": state["duties"].duplicate(true),
		"audit": state["audit"].duplicate(true),
		"seq": state["seq"]}


static func deserialize(data: Dictionary) -> Dictionary:
	if not data.has("duties") or not data.has("audit") \
			or not data.has("seq"):
		return {"ok": false, "reason": "missing fields"}
	for id in data["duties"]:
		var d: Dictionary = data["duties"][id]
		for field in ["tile", "source", "obligor",
				"obligee", "standard", "deadline",
				"breach_tick", "state",
				"excuse_cause", "sanction",
				"created_tick", "discharged_by"]:
			if not d.has(field):
				return {"ok": false,
					"reason": "missing " + field}
		if not d["source"] in SOURCES:
			return {"ok": false,
				"reason": "forged duty source"}
		if d["obligor"] == "unknown" \
				or d["obligee"] == "unknown":
			return {"ok": false,
				"reason": "forged unknown party"}
		if d["state"] == "excused" \
				and not d["excuse_cause"] \
					in EXCUSE_CAUSES:
			return {"ok": false,
				"reason": "excused without cause"}
		if d["state"] == "breached" \
				and d["excuse_cause"] != "":
			return {"ok": false,
				"reason": "breached carrying excuse"}
		if d["state"] == "discharged" \
				and d["discharged_by"] != d["obligee"]:
			return {"ok": false,
				"reason": "discharged without "
					+ "obligee release"}
		if d["state"] == "fulfilled" \
				and d.get("progress", "") == "partial":
			return {"ok": false,
				"reason": "partial as fulfilled"}
		if int(d["deadline"]) != -1 \
				and int(d["deadline"]) \
					<= int(d["created_tick"]):
			return {"ok": false,
				"reason": "deadline before creation"}
		if d["state"] == "no_obligation" \
				and d["sanction"] != "":
			return {"ok": false,
				"reason": "no-obligation sanctioned"}
	return {"ok": true, "state": {
		"duties": data["duties"].duplicate(true),
		"audit": data["audit"].duplicate(true),
		"seq": data["seq"]}}
