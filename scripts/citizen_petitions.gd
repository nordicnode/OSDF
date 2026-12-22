class_name CitizenPetitions
extends RefCounted

## Prompt 17.82 sole owner, rewritten 2026-12-22 under Mikey's
## pruning decision: genuine classic 0.47.05 citizen petitions
## only. The synthetic citizen exemption/reciprocity/custody
## petition-form wrapper and display table are pruned; there is
## no generic form, registry or display table here. Prompt
## 16.85 (PetitionsGenuine) is the cited host for the petition
## lifecycle itself and is delegated to, never restated or
## double-counted; this owner adds only the citizen layer:
## who petitions as a citizen, whose citizen status changes,
## and which citizens gain thoughts from each decision.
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
## do only those labours, and soldiering residents may join
## squads but cannot be militia captains. Citizenship is
## petitioned by a long-term resident usually after about
## 2 years, mercenaries and monster slayers never; accepting
## makes a full citizen whose labour preferences can be
## assigned. Temple and guildhall petitions come from the
## fort's own dwarves: many worshipping one god or members of
## one guild request a location of value 2000, accepting
## gives those dwarves a positive thought, rejecting a
## negative thought, and building it gives another positive
## thought; a grand guildhall of value 10000 and a designated
## priest chosen from the temple members follow the same
## pattern. There is no classic way to review petitions
## already agreed or denied.
##
## PARTIAL: exact wording, mayor-meeting choreography,
## membership thresholds beyond the host's pinned defaults,
## ignore/abandon timing, duplicate handling and thought
## strengths are not yet staged in genuine 0.47.05, so those
## rows are interim and project-chosen behind the 1 open row
## VERIFY-105-01-F23-17-82-petition. Owner not yet wired into
## the live fortress loop. No FULL claim.

const PROMPT_OWNER := "17.82"
const HOST_OWNER := "16.85"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-105-01-F23-17-82-petition"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"citizen_list", "citizen_thoughts", "mayor_office_meeting",
	"temple_guildhall_locations", "residency_citizenship_status",
]
# Citizen layer per host kind. petitioner_class says where the
# petitioner stands relative to citizenship before the decision;
# status_on_accept is the citizen status the petitioner holds
# after acceptance ("" = no status change); citizen_thoughts
# marks kinds whose petitioners are the fort's own citizens and
# gain positive/negative thoughts from the decision.
const CITIZEN_RULES := {
	"residency": {
		"petitioner_class": "foreign_visitor",
		"status_on_accept": "long_term_resident",
		"citizen_thoughts": false,
		"citizen_effect": "resident at the tavern, purpose labours only; soldiering residents may join squads but not be militia captains; not a citizen",
	},
	"citizenship": {
		"petitioner_class": "long_term_resident",
		"status_on_accept": "citizen",
		"citizen_thoughts": false,
		"citizen_effect": "full citizen like any dwarf; labour preferences assignable",
	},
	"sanctuary": {
		"petitioner_class": "rescued_non_citizen",
		"status_on_accept": "sanctuary_resident",
		"citizen_thoughts": false,
		"citizen_effect": "remains at the fort; rooms and work assignable, no military or nobility roles; not a full citizen",
	},
	"artifact": {
		"petitioner_class": "foreign_quester",
		"status_on_accept": "",
		"citizen_thoughts": false,
		"citizen_effect": "no citizen status changes; a delivery job is created and the visitor leaves",
	},
	"parley": {
		"petitioner_class": "invading_army",
		"status_on_accept": "",
		"citizen_thoughts": false,
		"citizen_effect": "no citizen status changes; a dwarf is sent out to parley",
	},
	"temple": {
		"petitioner_class": "citizen_sect",
		"status_on_accept": "citizen",
		"citizen_thoughts": true,
		"citizen_effect": "petitioning citizens gain a positive thought on accept and on fulfilment at value 2000, a negative thought on reject, unhappy thoughts if abandoned",
	},
	"guild": {
		"petitioner_class": "citizen_guild",
		"status_on_accept": "citizen",
		"citizen_thoughts": true,
		"citizen_effect": "guild citizens gain a positive thought on accept and on fulfilment at value 2000, a negative thought on reject, unhappy thoughts if abandoned",
	},
	"grand_priest": {
		"petitioner_class": "citizen_guild_or_sect",
		"status_on_accept": "citizen",
		"citizen_thoughts": true,
		"citizen_effect": "petitioning citizens gain a positive thought on accept and fulfilment (grand guildhall value 10000 or priest designated from temple members), a negative thought on reject",
	},
}

var host: PetitionsGenuine = PetitionsGenuine.new()
var citizen_status: Dictionary = {}
var thought_ledger: Array[Dictionary] = []


static func citizen_rule(kind: String) -> Dictionary:
	if not CITIZEN_RULES.has(kind):
		return {}
	var r: Dictionary = (CITIZEN_RULES[kind] as Dictionary).duplicate()
	r["kind"] = kind
	r["host_owner"] = HOST_OWNER
	r["host_rule"] = PetitionsGenuine.kind_rule(kind)
	r["interim"] = true
	r["interim_label"] = INTERIM_LABEL
	r["verify"] = [VRF_ID]
	return r


static func census() -> Dictionary:
	var citizen_kinds := 0
	var status_kinds := 0
	var thought_kinds := 0
	for kind in CITIZEN_RULES:
		var r: Dictionary = CITIZEN_RULES[kind]
		if str(r["petitioner_class"]).begins_with("citizen"):
			citizen_kinds += 1
		if str(r["status_on_accept"]) in ["long_term_resident", "citizen", "sanctuary_resident"] \
				and not str(r["petitioner_class"]).begins_with("citizen"):
			status_kinds += 1
		if bool(r["citizen_thoughts"]):
			thought_kinds += 1
	return {
		"kinds": PetitionsGenuine.KINDS.size(),
		"states": PetitionsGenuine.STATES.size(),
		"surfaces": SURFACES.size(),
		"citizen_petitioner_kinds": citizen_kinds,
		"status_changing_kinds": status_kinds,
		"citizen_thought_kinds": thought_kinds,
		"mayor_meeting_kinds": 4, "abstract_kinds": 4,
		"vrf_rows": 1, "fixture_legs": 8,
		"review_of_decided": false, "generic_form": false,
		"host_owner": HOST_OWNER,
	}


## Lodge through the host; the citizen layer only records the
## petitioner's standing, it never mints a second petition.
func lodge(kind: String, petitioner: String, subject: String, tick: int) -> Dictionary:
	var rec: Dictionary = host.lodge(kind, petitioner, subject, tick)
	if str(rec.get("state", "")) == "pending" and not citizen_status.has(petitioner):
		citizen_status[petitioner] = str(CITIZEN_RULES[kind]["petitioner_class"])
	return rec


func pending_notice() -> Dictionary:
	return host.pending_notice()


func _record_thought(kind: String, petitioner: String, valence: String, tick: int) -> void:
	if bool(CITIZEN_RULES[kind]["citizen_thoughts"]):
		thought_ledger.append({
			"kind": kind, "petitioner": petitioner,
			"valence": valence, "tick": tick,
			"strength": INTERIM_LABEL,
		})


func _find(id: int) -> Dictionary:
	for p in host.petitions:
		if int(p["id"]) == id:
			return p
	return {}


func accept(id: int, tick: int) -> Dictionary:
	var before := _find(id)
	var rec: Dictionary = host.accept(id, tick)
	if str(rec.get("state", "")) == "accepted" and not before.is_empty():
		var kind := str(before["kind"])
		var status := str(CITIZEN_RULES[kind]["status_on_accept"])
		if not status.is_empty():
			citizen_status[str(before["petitioner"])] = status
		_record_thought(kind, str(before["petitioner"]), "positive", tick)
	return rec


func reject(id: int, tick: int) -> Dictionary:
	var before := _find(id)
	var rec: Dictionary = host.reject(id, tick)
	if str(rec.get("state", "")) == "rejected" and not before.is_empty():
		# Rejection never grants a status the petitioner lacked.
		_record_thought(str(before["kind"]), str(before["petitioner"]), "negative", tick)
	return rec


func fulfil(id: int, tick: int) -> Dictionary:
	var before := _find(id)
	var rec: Dictionary = host.fulfil(id, tick)
	if str(rec.get("state", "")) == "fulfilled" and not before.is_empty():
		_record_thought(str(before["kind"]), str(before["petitioner"]), "positive", tick)
	return rec


func abandon(id: int, tick: int) -> Dictionary:
	var before := _find(id)
	var rec: Dictionary = host.abandon(id, tick)
	if str(rec.get("state", "")) == "abandoned" and not before.is_empty():
		_record_thought(str(before["kind"]), str(before["petitioner"]), "negative", tick)
	return rec


## Classic has no review of agreed or denied petitions.
func review_decided() -> Array:
	return host.review_decided()


func status_of(petitioner: String) -> String:
	return str(citizen_status.get(petitioner, "unknown"))


func save_state() -> Dictionary:
	return {
		"host": host.save_state(),
		"citizen_status": citizen_status.duplicate(true),
		"thought_ledger": thought_ledger.duplicate(true),
	}


func load_state(data: Dictionary) -> void:
	host.load_state(data.get("host", {}))
	citizen_status = (data.get("citizen_status", {}) as Dictionary).duplicate(true)
	thought_ledger.clear()
	if data.get("thought_ledger") is Array:
		for t in data["thought_ledger"]:
			if t is Dictionary:
				thought_ledger.append((t as Dictionary).duplicate(true))


static func fixture_legs() -> Array:
	var legs: Array = []
	for kind in PetitionsGenuine.KINDS:
		legs.append({
			"leg": kind, "fixture_cited": "6.14",
			"outside_data_save": true, "listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"no blinking P without a pending petition",
				"petitions screen not consultable with none pending",
				"decided petition never reviewable",
				"duplicate pending petition refused",
				"fulfilment never from pending",
				"rejected petition never grants citizen status",
				"residency never makes a full citizen",
				"no generic form or display table",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if CITIZEN_RULES.size() != PetitionsGenuine.KINDS.size():
		errs.append("citizen rules %d" % CITIZEN_RULES.size())
	for kind in PetitionsGenuine.KINDS:
		var r := citizen_rule(kind)
		if r.is_empty():
			errs.append("missing citizen rule " + kind)
			continue
		for field in ["petitioner_class", "citizen_effect"]:
			if str(r.get(field, "")).is_empty():
				errs.append("%s missing %s" % [kind, field])
		if (r["host_rule"] as Dictionary).is_empty():
			errs.append("%s host rule empty" % kind)
	var c := census()
	if int(c["citizen_petitioner_kinds"]) != 3 \
			or int(c["status_changing_kinds"]) != 3 \
			or int(c["citizen_thought_kinds"]) != 3 \
			or int(c["surfaces"]) != 5:
		errs.append("census %s" % str(c))
	if str(citizen_rule("residency")["status_on_accept"]) != "long_term_resident" \
			or str(citizen_rule("citizenship")["status_on_accept"]) != "citizen":
		errs.append("status ladder")
	if not PetitionsGenuine.validate().is_empty():
		errs.append("host validate")
	return errs
