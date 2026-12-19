extends RefCounted

## Prompt 1.17 sole owner: core obligation record.
## Host Prompt 1.16 cited, restated none. Template owner
## Prompt 70.48 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.48 and
## VERIFY-53.15-1-17-obligation. Registers 140.33/444.30
## cited by label only. Office/mandate/contract owners
## cited, never restated; round 35 cited for conflicting
## duties. Genuine 0.47.05 init/interface text checked
## 2026-12-19 names obligation only in mandate
## announcements (NEW_MANDATE, NEW_WORK_MANDATE,
## MANDATE_ENDS); no general duty source, obligor/
## obligee, standard/deadline, discharge, breach, excuse,
## sanction, delegation or transfer rule is named, so no
## classic obligation rule is claimed; every ruling below
## is interim, project-chosen and non-classic.
## Hazards repaired, labelled interim: a duty with no
## obligor or obligee recorded is refused; a player
## bound by a simulation-only duty is refused; a duty
## never duplicates across a mode transition (it persists
## as the same single record or invalidates at the
## printed point); an unknown duty source is never
## presented as a classic rule or as binding; fulfilled
## never collapses with discharged, pending with overdue,
## breached with excused, transferred with discharged,
## or no-obligation with excused.
## No quirk is silently preserved or fixed.

const VERIFY_ROW := "VERIFY-53.15-1-17-obligation"
const TEMPLATE_OWNER := "70.48"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entities", "items", "records_settings",
	"save_load", "mode_transitions",
	"transformation_transfer"]
const FORMS := ["duty_source", "obligor_obligee",
	"performance_standard_deadline",
	"discharge_fulfilment", "breach_default",
	"excuse_impossibility", "sanction_remedy",
	"delegation_substitution",
	"transfer_inheritance_death_appointment_absence",
	"conflicting_duties", "player_simulation_boundary"]
const VARIANTS := ["fulfilled", "pending", "overdue",
	"breached", "excused", "discharged", "transferred",
	"no_obligation"]
const SOURCES := ["office", "promise", "debt", "contract",
	"mandate", "custom", "need"]
const TRANSFER_CAUSES := ["death", "appointment",
	"absence"]
const CONFLICT_RULES := ["earlier_deadline_wins",
	"first_created_wins", "player_duty_wins",
	"mandate_wins"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
	"transform", "transfer", "mode_transfer"]
const LIVE := ["pending", "overdue", "transferred"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/conflicting_duties":
		"save/load itself resolves no conflicting duties; it persists source, obligor, obligee, standard and deadline verbatim or invalidates them at the printed point, and any conflict was resolved at its own site before saving",
	"mode_transitions/duty_source":
		"a mode transition itself creates no duty source; the rowed duty carries across as the same single record or invalidates there, never a fresh or duplicated duty by crossing",
}


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var key := "%s/%s" % [surface, form]
				var impossible: bool = IMPOSSIBLE.has(key)
				rows.append({
					"surface": surface,
					"obligation_form": form,
					"variant": variant,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: surface, form and variant all named")),
					"duty_site_owner": "duty site and owner named on " + surface + ", or no duty site in words",
					"duty_source": "duty source named, office/promise/debt/contract/mandate/custom/need, or no duty source recorded in words; unknown/unmapped source explicit, never binding and never a classic rule",
					"obligor_obligee": "obligor and obligee named, or no obligor or obligee in words; a duty with neither recorded is refused",
					"standard_deadline": "performance standard and deadline named, or no standard or deadline in words; pending distinct from overdue",
					"discharge_fulfilment": "discharge/fulfilment act and actor named, or no discharge act in words; fulfilled distinct from discharged",
					"breach_excuse": "breach/default definition and excuse/impossibility named, or no breach definition and no excuse in words; breached distinct from excused",
					"sanction_remedy": "sanction/remedy named in words, including none where that is the ruling, or no sanction/remedy in words",
					"delegation_transfer": "delegation/substitution and transfer/inheritance on death/appointment/absence named with actors and observers, or no delegation/substitution and no transfer/inheritance in words; transferred distinct from discharged",
					"conflicting_duties": "conflicting-duty resolution named citing round 35, or no conflicting-duty resolution in words",
					"player_simulation_boundary": "player-versus-simulation boundary named per record, which duties bind the player and which only simulation actors; a player bound by a simulation-only duty is refused",
					"decider_audit": "who decides obligation state, when relative to the performance it governs, and what record survives for later inspection, named per row",
					"crossing_persistence": "source, obligor, obligee, standard and deadline after save/load/retire/transform/transfer/mode-transfer stated per row, or the recomputation/invalidation point printed; never duplicated across a mode transition",
					"distinction": "fulfilled/discharged, pending/overdue, breached/excused, transferred/discharged and no-obligation/excused never merge without a row",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _records := {} # record_id -> obligation record
var _unknown := {} # obligor_id -> true, never binding
var _events: Array = [] # rowed change events
var _seq := 0


func register_unknown(obligor_id: String) -> Dictionary:
	if obligor_id == "" or _unknown.has(obligor_id):
		return {"ok": false,
			"reason": "duplicate or blank obligor id"}
	_unknown[obligor_id] = true
	return {"ok": true, "obligor_id": obligor_id,
		"state": "unknown"}


# Create a duty: source, obligor, obligee, standard,
# deadline, sanction, excuse rule, conflict rule,
# boundary, observers and crossing points all rowed in
# words; a duty claim with no source/obligor/obligee
# row is refused.
func create(record_id: String, surface: String,
		site: String, source: String, obligor: String,
		obligee: String, standard: String, deadline: int,
		sanction: String, excuse_rule: String,
		actor: String, conflict_rule: String,
		boundary: String, observers: Array,
		persists_across: Array,
		can_delegate: bool = false) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if record_id == "" or _records.has(record_id):
		return {"ok": false,
			"reason": "duplicate or blank record id"}
	if site == "" or obligor == "" or obligee == "" \
			or actor == "":
		return {"ok": false, "reason":
			"site, obligor, obligee and actor required"}
	if _unknown.has(obligor):
		return {"ok": false, "reason":
			"unknown obligor never bound"}
	if not SOURCES.has(source):
		return {"ok": false, "reason":
			"source office/promise/debt/contract/mandate/custom/need required"}
	if standard == "":
		return {"ok": false,
			"reason": "performance standard required"}
	if deadline == 0:
		return {"ok": false, "reason":
			"deadline required, -1 no deadline in words"}
	if sanction == "" or excuse_rule == "":
		return {"ok": false, "reason":
			"sanction/remedy and excuse rule required in words, none stated where that is the ruling"}
	if not CONFLICT_RULES.has(conflict_rule):
		return {"ok": false, "reason":
			"conflicting-duty resolution rule required"}
	if not ["player", "simulation"].has(boundary):
		return {"ok": false, "reason":
			"player-versus-simulation boundary required"}
	if boundary == "simulation" and obligor == "player":
		return {"ok": false, "reason":
			"player bound by simulation-only duty refused"}
	if boundary == "player" and obligor != "player":
		return {"ok": false, "reason":
			"player duty binds the player only"}
	if observers.is_empty():
		return {"ok": false,
			"reason": "change-event observers required"}
	for point in persists_across:
		if not PERSISTENCE_POINTS.has(String(point)):
			return {"ok": false,
				"reason": "unrowed persistence point"}
	_seq += 1
	_records[record_id] = {
		"record_id": record_id, "surface": surface,
		"site": site, "source": source,
		"obligor": obligor, "obligee": obligee,
		"standard": standard, "deadline": deadline,
		"sanction": sanction, "excuse_rule": excuse_rule,
		"state": "pending", "created_seq": _seq,
		"can_delegate": can_delegate,
		"conflict_rule": conflict_rule,
		"boundary": boundary,
		"observers": observers.duplicate(),
		"persists_across": persists_across.duplicate(),
		"fulfilled_by": "", "fulfilled_at": -1,
		"late": false, "discharged_by": "",
		"discharge_reason": "", "breached_by": "",
		"sanction_applied": "", "excused_by": "",
		"excuse_reason": "", "former_obligor": "",
		"transfer_cause": "", "delegated_from": "",
	}
	_events.append({"event": "created",
		"record_id": record_id, "actor": actor,
		"obligor": obligor, "obligee": obligee,
		"observers": observers.duplicate()})
	return {"ok": true, "record_id": record_id,
		"state": "pending"}


# Fulfil by performance: only the obligor performs.
# Late performance is fulfilled and marked late, never
# rewritten as on time; fulfilled is not discharged.
func fulfil(record_id: String, actor: String,
		now: int) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if actor != String(rec["obligor"]):
		return {"ok": false, "reason":
			"only the obligor fulfils"}
	if not LIVE.has(String(rec["state"])):
		return {"ok": false, "reason":
			"only a live duty is fulfilled"}
	var late: bool = int(rec["deadline"]) >= 0 \
		and now > int(rec["deadline"])
	rec["state"] = "fulfilled"
	rec["fulfilled_by"] = actor
	rec["fulfilled_at"] = now
	rec["late"] = late
	_events.append({"event": "fulfilled",
		"record_id": record_id, "actor": actor,
		"late": late,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "fulfilled",
		"late": late}


# Advance time: live duties past deadline become
# overdue, distinct from breached; no-deadline duties
# never become overdue and terminal states never move.
func tick(now: int) -> Dictionary:
	var overdue: Array = []
	for record_id in _records:
		var rec: Dictionary = _records[record_id]
		if ["pending", "transferred"].has(
				String(rec["state"])) \
				and int(rec["deadline"]) >= 0 \
				and now > int(rec["deadline"]):
			rec["state"] = "overdue"
			overdue.append(record_id)
			_events.append({"event": "overdue",
				"record_id": record_id,
				"actor": "simulation",
				"observers": rec["observers"].duplicate()})
	return {"ok": true, "overdue": overdue}


# Breach/default declared by the obligee on an overdue
# duty only; the rowed sanction/remedy is recorded as
# applied. Breached is distinct from excused.
func breach(record_id: String, actor: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "":
		return {"ok": false,
			"reason": "record and actor required"}
	if actor != String(rec["obligee"]):
		return {"ok": false, "reason":
			"only the obligee declares breach"}
	if String(rec["state"]) != "overdue":
		return {"ok": false, "reason":
			"only an overdue duty is breached"}
	rec["state"] = "breached"
	rec["breached_by"] = actor
	rec["sanction_applied"] = String(rec["sanction"])
	_events.append({"event": "breached",
		"record_id": record_id, "actor": actor,
		"sanction": String(rec["sanction"]),
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "breached",
		"sanction_applied": String(rec["sanction"])}


# Excuse/impossibility under the rowed rule, named
# reason required; a breached duty is not retroactively
# excused. Excused is distinct from no-obligation.
func excuse(record_id: String, actor: String,
		reason: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "" or reason == "":
		return {"ok": false, "reason":
			"record, actor and excuse reason required"}
	if not LIVE.has(String(rec["state"])):
		return {"ok": false, "reason":
			"only a live duty is excused"}
	rec["state"] = "excused"
	rec["excused_by"] = actor
	rec["excuse_reason"] = reason
	_events.append({"event": "excused",
		"record_id": record_id, "actor": actor,
		"reason": reason,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "excused"}


# Discharge by the obligee releasing the duty without
# performance; distinct from fulfilled, so a fulfilled
# duty cannot be discharged and vice versa.
func discharge(record_id: String, actor: String,
		reason: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "" or reason == "":
		return {"ok": false, "reason":
			"record, actor and discharge reason required"}
	if actor != String(rec["obligee"]):
		return {"ok": false, "reason":
			"only the obligee discharges"}
	if not LIVE.has(String(rec["state"])) \
			and String(rec["state"]) != "excused":
		return {"ok": false, "reason":
			"only a live or excused duty is discharged"}
	rec["state"] = "discharged"
	rec["discharged_by"] = actor
	rec["discharge_reason"] = reason
	_events.append({"event": "discharged",
		"record_id": record_id, "actor": actor,
		"reason": reason,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "discharged"}


# Delegate/substitute where rowed: a new pending duty
# binds the substitute on the same standard/deadline;
# the original is transferred, never discharged.
func delegate(parent_id: String, record_id: String,
		new_obligor: String, actor: String) -> Dictionary:
	var parent: Dictionary = _records.get(parent_id, {})
	if parent.is_empty():
		return {"ok": false, "reason": "unrowed parent"}
	if not LIVE.has(String(parent["state"])):
		return {"ok": false, "reason":
			"only a live duty delegates"}
	if not bool(parent["can_delegate"]):
		return {"ok": false, "reason":
			"delegation not rowed on parent"}
	if record_id == "" or _records.has(record_id) \
			or new_obligor == "" or actor == "":
		return {"ok": false, "reason":
			"record, substitute and actor required"}
	if _unknown.has(new_obligor):
		return {"ok": false, "reason":
			"unknown obligor never bound"}
	if String(parent["boundary"]) == "simulation" \
			and new_obligor == "player":
		return {"ok": false, "reason":
			"player bound by simulation-only duty refused"}
	var rec: Dictionary = parent.duplicate(true)
	_seq += 1
	rec["record_id"] = record_id
	rec["obligor"] = new_obligor
	rec["state"] = "pending"
	rec["created_seq"] = _seq
	rec["delegated_from"] = parent_id
	rec["former_obligor"] = String(parent["obligor"])
	rec["transfer_cause"] = "delegation"
	_records[record_id] = rec
	parent["state"] = "transferred"
	parent["former_obligor"] = String(parent["obligor"])
	parent["transfer_cause"] = "delegation"
	_events.append({"event": "delegated",
		"record_id": record_id, "parent": parent_id,
		"actor": actor, "obligor": new_obligor,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "record_id": record_id,
		"state": "pending",
		"parent_state": "transferred"}


# Transfer/inheritance on death/appointment/absence
# only: standard, deadline and obligee preserved, the
# duty stays live as transferred, distinct from
# discharged; unknown successor never bound.
func transfer(record_id: String, new_obligor: String,
		cause: String, actor: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or new_obligor == "" or actor == "":
		return {"ok": false, "reason":
			"record, successor and actor required"}
	if not TRANSFER_CAUSES.has(cause):
		return {"ok": false, "reason":
			"transfer cause death/appointment/absence required"}
	if _unknown.has(new_obligor):
		return {"ok": false, "reason":
			"unknown obligor never bound"}
	if String(rec["boundary"]) == "simulation" \
			and new_obligor == "player":
		return {"ok": false, "reason":
			"player bound by simulation-only duty refused"}
	if not LIVE.has(String(rec["state"])):
		return {"ok": false, "reason":
			"only a live duty transfers"}
	var former := String(rec["obligor"])
	rec["former_obligor"] = former
	rec["obligor"] = new_obligor
	rec["transfer_cause"] = cause
	rec["state"] = "transferred"
	_events.append({"event": "transferred",
		"record_id": record_id, "actor": actor,
		"cause": cause, "former_obligor": former,
		"obligor": new_obligor,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "transferred",
		"obligor": new_obligor,
		"standard": String(rec["standard"]),
		"deadline": int(rec["deadline"])}


# Conflicting duties under the rowed rule (round 35
# cited): winner stays live, loser is excused by the
# conflict with the rule named, never breached for
# losing and never silently dropped.
func resolve_conflict(id_a: String,
		id_b: String) -> Dictionary:
	var a: Dictionary = _records.get(id_a, {})
	var b: Dictionary = _records.get(id_b, {})
	if a.is_empty() or b.is_empty() or id_a == id_b:
		return {"ok": false,
			"reason": "two rowed duties required"}
	if not LIVE.has(String(a["state"])) \
			or not LIVE.has(String(b["state"])):
		return {"ok": false, "reason":
			"only live duties conflict"}
	if String(a["obligor"]) != String(b["obligor"]):
		return {"ok": false, "reason":
			"conflicting duties share an obligor"}
	var rule := String(a["conflict_rule"])
	var a_wins := true
	match rule:
		"earlier_deadline_wins":
			var da := int(a["deadline"])
			var db := int(b["deadline"])
			if da < 0:
				a_wins = false
			elif db >= 0:
				a_wins = da <= db
		"first_created_wins":
			a_wins = int(a["created_seq"]) \
				<= int(b["created_seq"])
		"player_duty_wins":
			a_wins = String(a["boundary"]) == "player" \
				or String(b["boundary"]) != "player"
		"mandate_wins":
			a_wins = String(a["source"]) == "mandate" \
				or String(b["source"]) != "mandate"
	var winner: Dictionary = a if a_wins else b
	var loser: Dictionary = b if a_wins else a
	loser["state"] = "excused"
	loser["excused_by"] = "conflict:" + rule
	loser["excuse_reason"] = "conflicting duty " \
		+ String(winner["record_id"]) + " wins by " + rule
	_events.append({"event": "conflict_resolved",
		"record_id": String(winner["record_id"]),
		"loser": String(loser["record_id"]),
		"rule": rule,
		"observers": winner["observers"].duplicate()})
	return {"ok": true,
		"winner": String(winner["record_id"]),
		"loser": String(loser["record_id"]),
		"loser_state": "excused", "rule": rule}


func state_of(record_id: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty():
		return {"ok": true, "state": "no_obligation"}
	return {"ok": true, "state": String(rec["state"]),
		"source": String(rec["source"]),
		"obligor": String(rec["obligor"]),
		"obligee": String(rec["obligee"]),
		"standard": String(rec["standard"]),
		"deadline": int(rec["deadline"]),
		"boundary": String(rec["boundary"]),
		"late": bool(rec["late"])}


func events() -> Array:
	return _events.duplicate(true)


# Crossing a persistence point: rowed points keep the
# same single record verbatim (never duplicated across
# a mode transition); unrowed points invalidate
# explicitly and print the point.
func cross_point(record_id: String,
		point: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() \
			or not PERSISTENCE_POINTS.has(point):
		return {"ok": false, "reason":
			"unrowed record or persistence point"}
	if rec["persists_across"].has(point):
		return {"ok": true, "persisted": true,
			"state": String(rec["state"]),
			"obligor": String(rec["obligor"]),
			"record_count": _records.size()}
	rec["state"] = "no_obligation"
	rec["former_obligor"] = String(rec["obligor"])
	rec["obligor"] = ""
	_events.append({"event": "invalidated",
		"record_id": record_id, "actor": "simulation",
		"point": point,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "persisted": false,
		"invalidation_point": point,
		"state": "no_obligation"}


func serialize() -> Dictionary:
	return {
		"records": _records.duplicate(true),
		"unknown": _unknown.duplicate(true),
		"events": _events.duplicate(true),
		"seq": _seq,
		"verify_row": VERIFY_ROW,
		"label": LABEL,
	}


# Load verbatim; forged records refused: fulfilled
# without performer, discharged without discharger,
# breached without declarer/sanction, excused without
# excuse, transferred without former obligor/cause,
# unknown obligor bound, player bound by a
# simulation-only duty, dropped standard/obligee,
# unrowed source/rule/boundary, truncated sets.
func deserialize(data: Dictionary) -> Dictionary:
	for field in ["records", "unknown", "events"]:
		if not data.has(field):
			return {"ok": false,
				"reason": "truncated obligation record"}
	var records: Dictionary = data["records"]
	var unknown: Dictionary = data["unknown"]
	for record_id in records:
		var rec: Dictionary = records[record_id]
		if not SURFACES.has(String(rec.get("surface", ""))) \
				or not SOURCES.has(
					String(rec.get("source", ""))) \
				or not CONFLICT_RULES.has(
					String(rec.get("conflict_rule", ""))) \
				or not ["player", "simulation"].has(
					String(rec.get("boundary", ""))):
			return {"ok": false, "reason":
				"unrowed obligation field on load"}
		if String(rec.get("standard", "")) == "" \
				or String(rec.get("obligee", "")) == "":
			return {"ok": false, "reason":
				"standard or obligee dropped on load"}
		if unknown.has(String(rec.get("obligor", ""))):
			return {"ok": false, "reason":
				"unknown obligor bound on load"}
		if String(rec.get("boundary", "")) == "simulation" \
				and String(rec.get("obligor", "")) \
					== "player":
			return {"ok": false, "reason":
				"player bound by simulation-only duty on load"}
		var state := String(rec.get("state", ""))
		if not VARIANTS.has(state):
			return {"ok": false, "reason":
				"unrowed obligation state on load"}
		if state == "fulfilled" \
				and String(rec.get("fulfilled_by", "")) == "":
			return {"ok": false, "reason":
				"fulfilled without performer on load"}
		if state == "discharged" and (
				String(rec.get("discharged_by", "")) == ""
				or String(rec.get(
					"discharge_reason", "")) == ""):
			return {"ok": false, "reason":
				"discharged without discharger on load"}
		if state == "breached" and (
				String(rec.get("breached_by", "")) == ""
				or String(rec.get(
					"sanction_applied", "")) == ""):
			return {"ok": false, "reason":
				"breached without declarer/sanction on load"}
		if state == "excused" and (
				String(rec.get("excused_by", "")) == ""
				or String(rec.get(
					"excuse_reason", "")) == ""):
			return {"ok": false, "reason":
				"excused without excuse on load"}
		if state == "transferred" and (
				String(rec.get(
					"former_obligor", "")) == ""
				or String(rec.get(
					"transfer_cause", "")) == ""):
			return {"ok": false, "reason":
				"transferred without former obligor/cause on load"}
		if LIVE.has(state) \
				and String(rec.get("obligor", "")) == "":
			return {"ok": false, "reason":
				"live duty with no obligor on load"}
	_records = records.duplicate(true)
	_unknown = unknown.duplicate(true)
	_events = Array(data["events"]).duplicate(true)
	_seq = int(data.get("seq", records.size()))
	return {"ok": true}
