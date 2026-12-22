class_name JobPetitions
extends RefCounted

## Prompt 18.85 sole owner, rewritten 2026-12-22 under Mikey's
## pruning decision: genuine classic 0.47.05 job petitions
## only. The synthetic job exemption/reciprocity/custody
## petition-form wrapper and display table are pruned; there
## is no generic form, registry or display table here.
## Prompt 16.85 (PetitionsGenuine) is the cited host for the
## petition lifecycle itself and is delegated to, never
## restated or double-counted; Prompt 17.82 owns the citizen
## layer. This owner adds only the job layer: which labours
## a petitioner may or may not be assigned, which accepted
## petitions create a job or dispatch, and which create a
## location obligation the player must build toward.
##
## Genuine evidence (DF2014 wiki Petition page, older-version
## revision): petitions are formal demands from foreign
## entities, single visitors or armies, distinct from
## diplomatic agreements. They may be delivered by a foreign
## petitioner meeting the mayor at their office, or more
## abstractly; either way a blinking 'P' shows one is pending
## and the petitions screen cannot be consulted when none are
## pending. Residency is petitioned by a passing visitor
## stating a purpose (entertainment, soldiering, study or
## slaying monsters); accepted, they reside at the tavern and
## do no other labours than those they intended. Citizenship
## is petitioned by a long-term resident usually after about
## 2 years, mercenaries and monster slayers never; accepting
## makes a full citizen whose labour preferences can be
## assigned. Accepting an artifact petition creates a job to
## deliver the artifact to the visitor, who then leaves;
## refusing risks hostility, theft or a siege. Accepting a
## parley sends a dwarf out to the army camped at the map
## edge, which attacks if ignored too long. Temple and
## guildhall petitions ask the player to construct a meeting
## location of value 2000, a grand guildhall of value 10000,
## or designate a priest chosen from the temple members.
## There is no classic way to review petitions already
## agreed or denied.
##
## PARTIAL: exact wording, mayor-meeting choreography,
## delivery-job assignment and cancellation fate, parley
## dispatch mechanics, ignore/abandon timing and duplicate
## handling are not yet staged in genuine 0.47.05, so those
## rows are interim and project-chosen behind the 1 open row
## VERIFY-105-01-F24-18-85-petition. Owner not yet wired into
## the live fortress loop. No FULL claim.

const Host = preload("res://scripts/petitions_genuine.gd")
const PROMPT_OWNER := "18.85"
const HOST_OWNER := "16.85"
const CITIZEN_OWNER := "17.82"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-105-01-F24-18-85-petition"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"job_list", "labour_assignment", "artifact_delivery_job",
	"location_construction", "parley_dispatch",
]
const PURPOSES: Array[String] = [
	"entertainment", "soldiering", "study", "slaying_monsters",
]
# Job layer per host kind. labour_rule says what work the
# petitioner may be assigned after acceptance; job_on_accept
# names the job or dispatch acceptance itself creates (""
# = none, acceptance creates no job); obligation_on_accept
# names a location value owed instead of a job (0 = none).
const JOB_RULES := {
	"residency": {
		"labour_rule": "purpose_labours_only",
		"job_on_accept": "",
		"obligation_on_accept": 0,
		"job_effect": "resident at the tavern does only the labours of their stated purpose; no other labour may be assigned",
	},
	"citizenship": {
		"labour_rule": "labour_preferences_assignable",
		"job_on_accept": "",
		"obligation_on_accept": 0,
		"job_effect": "full citizen like any dwarf; labour preferences can be assigned",
	},
	"sanctuary": {
		"labour_rule": "work_assignable_no_military_no_nobility",
		"job_on_accept": "",
		"obligation_on_accept": 0,
		"job_effect": "rooms and work preferences assignable; no military or nobility roles",
	},
	"artifact": {
		"labour_rule": "petitioner_not_a_worker",
		"job_on_accept": "deliver_artifact_to_visitor",
		"obligation_on_accept": 0,
		"job_effect": "accepting creates a job to deliver the artifact to the visitor, who then leaves; refusing creates no job and risks hostility, theft or siege",
	},
	"parley": {
		"labour_rule": "dwarf_sent_out",
		"job_on_accept": "send_dwarf_to_parley",
		"obligation_on_accept": 0,
		"job_effect": "accepting sends a dwarf out to parley with the army at the map edge; ignoring it too long means attack",
	},
	"temple": {
		"labour_rule": "player_constructs_location",
		"job_on_accept": "",
		"obligation_on_accept": 2000,
		"job_effect": "no job is created for the petitioners; the player owes a temple location of value 2000, built by ordinary construction work",
	},
	"guild": {
		"labour_rule": "player_constructs_location",
		"job_on_accept": "",
		"obligation_on_accept": 2000,
		"job_effect": "no job is created for the petitioners; the player owes a guildhall location of value 2000, built by ordinary construction work",
	},
	"grand_priest": {
		"labour_rule": "player_constructs_or_designates",
		"job_on_accept": "",
		"obligation_on_accept": 10000,
		"job_effect": "the player owes a grand guildhall of value 10000 or a priest designated from among the temple members; no delivery job",
	},
}

var host = Host.new()
var job_ledger: Array[Dictionary] = []
var labour_rule_of: Dictionary = {}


static func job_rule(kind: String) -> Dictionary:
	if not JOB_RULES.has(kind):
		return {}
	var r: Dictionary = (JOB_RULES[kind] as Dictionary).duplicate()
	r["kind"] = kind
	r["host_owner"] = HOST_OWNER
	r["host_rule"] = Host.kind_rule(kind)
	r["interim"] = true
	r["interim_label"] = INTERIM_LABEL
	r["verify"] = [VRF_ID]
	return r


static func census() -> Dictionary:
	var job_kinds := 0
	var labour_kinds := 0
	var obligation_kinds := 0
	for kind in JOB_RULES:
		var r: Dictionary = JOB_RULES[kind]
		if not str(r["job_on_accept"]).is_empty():
			job_kinds += 1
		if str(r["labour_rule"]) in ["purpose_labours_only",
				"labour_preferences_assignable",
				"work_assignable_no_military_no_nobility"]:
			labour_kinds += 1
		if int(r["obligation_on_accept"]) > 0:
			obligation_kinds += 1
	return {
		"kinds": Host.KINDS.size(),
		"states": Host.STATES.size(),
		"surfaces": SURFACES.size(),
		"purposes": PURPOSES.size(),
		"job_creating_kinds": job_kinds,
		"labour_changing_kinds": labour_kinds,
		"obligation_kinds": obligation_kinds,
		"mayor_meeting_kinds": 4, "abstract_kinds": 4,
		"vrf_rows": 1, "fixture_legs": 8,
		"review_of_decided": false, "generic_form": false,
		"host_owner": HOST_OWNER,
	}


## Whether a labour may be assigned to this petitioner after
## acceptance. A resident may only do their purpose labours;
## a new citizen's preferences are assignable; sanctuary
## work is assignable but never military or nobility.
static func labour_assignable(kind: String, labour: String,
		purpose: String = "") -> bool:
	match kind:
		"residency":
			return labour == purpose and PURPOSES.has(purpose)
		"citizenship":
			return not labour.is_empty()
		"sanctuary":
			return not labour.is_empty() \
				and labour not in ["military", "nobility"]
		_:
			return false


## Lodge through the host; the job layer never mints a
## second petition and creates no job while one is pending.
func lodge(kind: String, petitioner: String, subject: String,
		tick: int) -> Dictionary:
	return host.lodge(kind, petitioner, subject, tick)


func pending_notice() -> Dictionary:
	return host.pending_notice()


func _find(id: int) -> Dictionary:
	for p in host.petitions:
		if int(p["id"]) == id:
			return p
	return {}


func _set_ledger_state(id: int, state: String, tick: int) -> void:
	for e in job_ledger:
		if int(e["petition_id"]) == id and str(e["state"]) == "open":
			e["state"] = state
			e["closed_tick"] = tick


func accept(id: int, tick: int) -> Dictionary:
	var before := _find(id)
	var rec: Dictionary = host.accept(id, tick)
	if str(rec.get("state", "")) == "accepted" \
			and not before.is_empty():
		var kind := str(before["kind"])
		var rule: Dictionary = JOB_RULES[kind]
		labour_rule_of[str(before["petitioner"])] = \
			str(rule["labour_rule"])
		if not str(rule["job_on_accept"]).is_empty():
			job_ledger.append({
				"petition_id": id, "kind": kind,
				"entry": "job", "job": str(rule["job_on_accept"]),
				"subject": str(before["subject"]),
				"petitioner": str(before["petitioner"]),
				"state": "open", "created_tick": tick,
				"closed_tick": -1,
			})
		elif int(rule["obligation_on_accept"]) > 0:
			job_ledger.append({
				"petition_id": id, "kind": kind,
				"entry": "obligation", "job": "",
				"value_owed": int(rule["obligation_on_accept"]),
				"subject": str(before["subject"]),
				"petitioner": str(before["petitioner"]),
				"state": "open", "created_tick": tick,
				"closed_tick": -1,
			})
	return rec


func reject(id: int, tick: int) -> Dictionary:
	# Rejection creates no job, no obligation, no labour rule.
	return host.reject(id, tick)


func fulfil(id: int, tick: int) -> Dictionary:
	var rec: Dictionary = host.fulfil(id, tick)
	if str(rec.get("state", "")) == "fulfilled":
		_set_ledger_state(id, "completed", tick)
	return rec


func abandon(id: int, tick: int) -> Dictionary:
	var rec: Dictionary = host.abandon(id, tick)
	if str(rec.get("state", "")) == "abandoned":
		_set_ledger_state(id, "cancelled", tick)
	return rec


## Classic has no review of agreed or denied petitions, and
## therefore no review of the jobs they created either.
func review_decided() -> Array:
	return host.review_decided()


func open_entries() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for e in job_ledger:
		if str(e["state"]) == "open":
			out.append(e.duplicate())
	return out


func save_state() -> Dictionary:
	return {
		"host": host.save_state(),
		"job_ledger": job_ledger.duplicate(true),
		"labour_rule_of": labour_rule_of.duplicate(true),
	}


func load_state(data: Dictionary) -> void:
	host.load_state(data.get("host", {}))
	job_ledger.clear()
	if data.get("job_ledger") is Array:
		for e in data["job_ledger"]:
			if e is Dictionary:
				job_ledger.append((e as Dictionary).duplicate(true))
	labour_rule_of = (data.get("labour_rule_of", {}) as Dictionary) \
		.duplicate(true)


static func fixture_legs() -> Array:
	var legs: Array = []
	for kind in Host.KINDS:
		legs.append({
			"leg": kind, "fixture_cited": "6.14",
			"outside_data_save": true, "listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"no blinking P without a pending petition",
				"petitions screen not consultable with none pending",
				"no job created while a petition is pending",
				"rejected petition creates no job or obligation",
				"resident assigned no labour outside their purpose",
				"fulfilment never from pending",
				"decided petition never reviewable",
				"no generic form or display table",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if JOB_RULES.size() != Host.KINDS.size():
		errs.append("job rules %d" % JOB_RULES.size())
	for kind in Host.KINDS:
		var r := job_rule(kind)
		if r.is_empty():
			errs.append("missing job rule " + kind)
			continue
		for field in ["labour_rule", "job_effect"]:
			if str(r.get(field, "")).is_empty():
				errs.append("%s missing %s" % [kind, field])
		if (r["host_rule"] as Dictionary).is_empty():
			errs.append("%s host rule empty" % kind)
	var c := census()
	if int(c["job_creating_kinds"]) != 2 \
			or int(c["labour_changing_kinds"]) != 3 \
			or int(c["obligation_kinds"]) != 3 \
			or int(c["purposes"]) != 4 \
			or int(c["surfaces"]) != 5:
		errs.append("census %s" % str(c))
	if str(job_rule("artifact")["job_on_accept"]) \
			!= "deliver_artifact_to_visitor" \
			or int(job_rule("temple")["obligation_on_accept"]) != 2000 \
			or int(job_rule("grand_priest")["obligation_on_accept"]) \
			!= 10000:
		errs.append("job/obligation ladder")
	if labour_assignable("residency", "mining", "study") \
			or not labour_assignable("residency", "study", "study") \
			or not labour_assignable("citizenship", "mining") \
			or labour_assignable("sanctuary", "military") \
			or not labour_assignable("sanctuary", "hauling") \
			or labour_assignable("artifact", "hauling"):
		errs.append("labour assignability")
	if not Host.validate().is_empty():
		errs.append("host validate")
	return errs
