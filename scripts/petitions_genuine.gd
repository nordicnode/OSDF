class_name PetitionsGenuine
extends RefCounted

## Prompt 16.85 sole owner, rewritten 2026-12-22 under Mikey's
## pruning decision: genuine classic 0.47.05 petitions only.
## The synthetic panel petition-form wrapper is pruned; there is
## no generic form, registry or display table here, and no
## invented classic behaviour. Each petition kind below is the
## specific mechanism classic actually has, with its own
## eligibility, delivery, choices and effects.
##
## Genuine evidence (DF2014 wiki Petition page, older-version
## revision, and DF2014 Temple): petitions are formal demands
## from foreign entities, single visitors or armies, distinct
## from diplomatic agreements. They may be delivered by a
## foreign petitioner meeting the mayor at their office, or
## more abstractly; either way a blinking 'P' shows one is
## pending, and the petitions screen cannot be consulted when
## none are pending. There is no classic way to review
## petitions already agreed or denied. Temple petitions come
## from a sect with sufficient members (10 by default), are
## satisfied at value 2000 with priesthood recognised, and if
## ignored too long are abandoned with unhappy thoughts.
##
## PARTIAL: exact petition wording, meeting choreography,
## ignore/abandon timing, duplicate handling and thought
## strengths are not yet staged in genuine 0.47.05, so those
## rows are interim and project-chosen behind the 1 open row
## VERIFY-105-01-F22-16-85-petition. Owner not yet wired into
## the live fortress loop; simulation.gd keeps its existing
## petition announcement/deadline path untouched. No FULL claim.

const PROMPT_OWNER := "16.85"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-105-01-F22-16-85-petition"
const VRF_IDS: Array[String] = [VRF_ID]

const KINDS: Array[String] = [
	"residency", "citizenship", "sanctuary", "artifact",
	"parley", "temple", "guild", "grand_priest",
]
const STATES: Array[String] = [
	"pending", "accepted", "rejected", "fulfilled", "abandoned",
]
const DELIVERY: Array[String] = ["mayor_meeting", "abstract"]

# Per-kind genuine rules. "interim" marks the parts not yet
# staged in genuine 0.47.05 (wording, timing, duplicates).
const RULES := {
	"residency": {
		"petitioner": "passing visitor",
		"eligibility": "visitor states a purpose: entertainment, soldiering, study or slaying monsters",
		"delivery": "mayor_meeting",
		"accept": "long-term resident at the tavern, purpose labours only; soldiering residents may join squads but not be militia captains",
		"reject": "visitor does not take up residence",
		"fulfil": "residence itself; no separate fulfilment step",
		"abandon": "ignored petition lapses and the visitor moves on (timing interim)",
		"value_required": 0, "members_required": 0,
	},
	"citizenship": {
		"petitioner": "long-term resident",
		"eligibility": "usually after about 2 years resident; mercenaries and monster slayers never request it",
		"delivery": "mayor_meeting",
		"accept": "full citizen, labour preferences assignable like any dwarf",
		"reject": "remains a long-term resident, not a citizen",
		"fulfil": "citizenship itself; no separate fulfilment step",
		"abandon": "ignored petition lapses (timing interim)",
		"value_required": 0, "members_required": 0,
	},
	"sanctuary": {
		"petitioner": "rescued non-citizen of the civilisation",
		"eligibility": "rescued during a mission and brought to the fort",
		"delivery": "mayor_meeting",
		"accept": "remains at the fort; rooms and work preferences assignable, but no military or nobility roles",
		"reject": "sanctuary refused; petitioner does not remain on those terms",
		"fulfil": "sanctuary itself; no separate fulfilment step",
		"abandon": "ignored petition lapses (timing interim)",
		"value_required": 0, "members_required": 0,
	},
	"artifact": {
		"petitioner": "passing quester",
		"eligibility": "quester seeks a named artifact held by the fort",
		"delivery": "mayor_meeting",
		"accept": "a job is created to deliver the artifact to the visitor, who then leaves",
		"reject": "quester may turn hostile, sneak back to steal it, or report back with possible siege consequences",
		"fulfil": "artifact delivered to the quester",
		"abandon": "ignored petition lapses with the same risks as refusal (timing interim)",
		"value_required": 0, "members_required": 0,
	},
	"parley": {
		"petitioner": "invading army",
		"eligibility": "army camps at the map edge awaiting a response; ignored too long, it attacks",
		"delivery": "abstract",
		"accept": "a dwarf is sent out to parley; the demand is surrender of the artifact previously refused to a quester, and the army keeps the parley fair",
		"reject": "no parley; the army attacks after giving the herald time to retreat",
		"fulfil": "demanded artifact surrendered at the parley",
		"abandon": "ignored too long, the army attacks",
		"value_required": 0, "members_required": 0,
	},
	"temple": {
		"petitioner": "worshippers of one deity or sect",
		"eligibility": "sect has sufficient members, 10 by default",
		"delivery": "abstract",
		"accept": "petitioners gain a positive thought; a temple of value 2000 is owed",
		"reject": "petitioners gain a negative thought",
		"fulfil": "temple location reaches value 2000 and priesthood is recognised; petitioners gain another positive thought",
		"abandon": "ignored too long, the petition is abandoned and petitioners gain unhappy thoughts",
		"value_required": 2000, "members_required": 10,
	},
	"guild": {
		"petitioner": "members of one guild",
		"eligibility": "guild has sufficient members, 10 by default",
		"delivery": "abstract",
		"accept": "members gain a positive thought; a guildhall of value 2000 is owed",
		"reject": "members gain a negative thought",
		"fulfil": "guildhall location reaches value 2000; members gain another positive thought",
		"abandon": "ignored too long, the petition is abandoned with unhappy thoughts (timing interim)",
		"value_required": 2000, "members_required": 10,
	},
	"grand_priest": {
		"petitioner": "large guild, or worshippers of an established temple",
		"eligibility": "numerous guild members seek a grand guildhall, or many worshippers seek a designated priest chosen from the temple members; high priesthood needs a temple complex of value 10000",
		"delivery": "abstract",
		"accept": "petitioners gain a positive thought; grand guildhall value 10000 or priest designation is owed",
		"reject": "petitioners gain a negative thought",
		"fulfil": "grand guildhall reaches value 10000, or the priest is designated from among the temple members",
		"abandon": "ignored too long, the petition is abandoned with unhappy thoughts (timing interim)",
		"value_required": 10000, "members_required": 25,
	},
}

var petitions: Array[Dictionary] = []
var next_id: int = 1


static func kind_rule(kind: String) -> Dictionary:
	if not RULES.has(kind):
		return {}
	var r: Dictionary = (RULES[kind] as Dictionary).duplicate()
	r["kind"] = kind
	r["interim"] = true
	r["interim_label"] = INTERIM_LABEL
	r["verify"] = [VRF_ID]
	return r


static func citizenship_eligible(resident_kind: String, years_resident: float) -> bool:
	# Mercenaries and monster slayers never request citizenship;
	# the about-2-years timer is genuine but its exact length is
	# unpinned, so this threshold stays interim.
	if resident_kind.to_lower() in ["mercenary", "monster slayer", "beast hunter"]:
		return false
	return years_resident >= 2.0


static func census() -> Dictionary:
	return {
		"kinds": KINDS.size(), "states": STATES.size(),
		"delivery_modes": DELIVERY.size(),
		"mayor_meeting_kinds": 4, "abstract_kinds": 4,
		"value_kinds": 3, "vrf_rows": 1, "fixture_legs": 8,
		"review_of_decided": false, "generic_form": false,
	}


## Lodge a petition. A duplicate pending petition from the same
## petitioner for the same kind and subject is refused, so the
## pending notice never double-counts one demand (interim).
func lodge(kind: String, petitioner: String, subject: String, tick: int) -> Dictionary:
	if not RULES.has(kind):
		return {"standing": "rejected_unknown_kind"}
	if petitioner.is_empty():
		return {"standing": "rejected_no_petitioner"}
	for p in petitions:
		if p["state"] == "pending" and p["kind"] == kind \
				and p["petitioner"] == petitioner and p["subject"] == subject:
			return {"standing": "rejected_duplicate_pending", "id": int(p["id"])}
	var rec := {
		"id": next_id, "kind": kind, "petitioner": petitioner,
		"subject": subject, "state": "pending",
		"delivery": str(RULES[kind]["delivery"]),
		"lodged_tick": tick, "decided_tick": -1,
	}
	next_id += 1
	petitions.append(rec)
	return rec.duplicate()


func pending() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for p in petitions:
		if p["state"] == "pending":
			out.append(p.duplicate())
	return out


## The blinking 'P': shown exactly while a petition is pending.
func pending_notice() -> Dictionary:
	var n := pending().size()
	return {"blinking_p": n > 0, "pending": n,
		"screen_consultable": n > 0}


func _transition(id: int, from_states: Array, to_state: String, tick: int) -> Dictionary:
	for p in petitions:
		if int(p["id"]) == id:
			if not from_states.has(p["state"]):
				return {"standing": "rejected_wrong_state", "state": p["state"]}
			p["state"] = to_state
			p["decided_tick"] = tick
			return p.duplicate()
	return {"standing": "rejected_unknown_id"}


func accept(id: int, tick: int) -> Dictionary:
	return _transition(id, ["pending"], "accepted", tick)


func reject(id: int, tick: int) -> Dictionary:
	return _transition(id, ["pending"], "rejected", tick)


## Fulfilment only follows acceptance (temple/guild built,
## artifact delivered); it is never a shortcut from pending.
func fulfil(id: int, tick: int) -> Dictionary:
	return _transition(id, ["accepted"], "fulfilled", tick)


## Abandonment is an ignored petition lapsing, from pending or
## from an accepted-but-unfulfilled obligation.
func abandon(id: int, tick: int) -> Dictionary:
	return _transition(id, ["pending", "accepted"], "abandoned", tick)


## Classic has no review of agreed or denied petitions: decided
## petitions are not listed back to the player, ever.
func review_decided() -> Array:
	return []


func save_state() -> Dictionary:
	return {"petitions": petitions.duplicate(true), "next_id": next_id}


func load_state(data: Dictionary) -> void:
	petitions.clear()
	if data.get("petitions") is Array:
		for p in data["petitions"]:
			if p is Dictionary and RULES.has(str(p.get("kind", ""))) \
					and STATES.has(str(p.get("state", ""))):
				petitions.append((p as Dictionary).duplicate(true))
	next_id = maxi(1, int(data.get("next_id", petitions.size() + 1)))


static func fixture_legs() -> Array:
	var legs: Array = []
	for kind in KINDS:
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
				"rejected petition never fulfilled",
				"no generic form or display table",
				"unknown kind refused",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if KINDS.size() != 8:
		errs.append("kinds %d" % KINDS.size())
	var meeting := 0
	var abstract := 0
	for kind in KINDS:
		var r := kind_rule(kind)
		for field in ["petitioner", "eligibility", "delivery",
				"accept", "reject", "fulfil", "abandon"]:
			if str(r.get(field, "")).is_empty():
				errs.append("%s missing %s" % [kind, field])
		if r["delivery"] == "mayor_meeting":
			meeting += 1
		elif r["delivery"] == "abstract":
			abstract += 1
		else:
			errs.append("%s delivery %s" % [kind, r["delivery"]])
	if meeting != 4 or abstract != 4:
		errs.append("delivery split %d/%d" % [meeting, abstract])
	if int(kind_rule("temple")["value_required"]) != 2000 \
			or int(kind_rule("guild")["value_required"]) != 2000 \
			or int(kind_rule("grand_priest")["value_required"]) != 10000:
		errs.append("value thresholds")
	if citizenship_eligible("mercenary", 5.0) \
			or citizenship_eligible("monster slayer", 5.0) \
			or not citizenship_eligible("entertainer", 2.0) \
			or citizenship_eligible("entertainer", 1.0):
		errs.append("citizenship eligibility")
	return errs
