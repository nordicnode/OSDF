class_name JobParticipantIdentity
extends RefCounted

## Prompt 18.18 sole owner: job input and worker
## identity when the claimed item or worker transforms,
## is substituted or is possessed. Host Prompt 18.8
## (job identity through merge, split and slot reuse)
## is cited and delegated to, never restated.
## Substitution naming stays with Prompt 18.10 and
## claim mechanics with Prompt 18.12, both cited only.
## Identity fields cite the Prompt 70.29 template
## (entity class, identity key form citing Prompt
## 20.14, transition, heir or successor rule, reference
## class, fate, ID reuse and epoch rule, stale-reference
## presentation); tombstone cites Prompt 20.21. No rival
## vocabulary is minted. Subordinate registers 140.17
## and 444.14 are cited by label only.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): a job whose item is gone cancels with a
## stated reason, the cancellation family naming job
## item lost or destroyed and store item job item
## misplaced, and dismantling the embark wagon under a
## returning hauler cancels that job as job item lost
## or misplaced because the item is no longer where the
## job named it, though the item itself still exists.
## A forbidden item is never handled, forbidding a
## hauled item makes the hauler drop it, and forbidding
## materials clears in-process hauling jobs. A dwarf
## struck by a strange mood stops whatever they are
## doing, claims a workshop for the mood, kicks out any
## dwarf using it and renders it unusable until the
## mood ends, and a possessed mood is the one mood
## granting no experience on completion. Dead dwarves
## not buried or memorialised may return as ghosts
## haunting the fortress, and some ghosts continuing
## to perform their jobs is recorded as a bug, not a
## rule. Job cancellation is announced with a reason.
##
## PARTIAL: no staged genuine 0.47.05 record pins
## whether a job follows an input heir, re-points to a
## substitute as the same job or a newly minted one, or
## binds to a worker successor form, so every row below
## is interim, project-chosen and non-classic behind
## the 1 open row VERIFY-37.25-identity. Owner not yet
## wired into the live fortress loop. No FULL claim.

const Host = preload("res://scripts/job_identity.gd")
const PROMPT_OWNER := "18.18"
const HOST_OWNER := "18.8"
const TEMPLATE_OWNER := "70.29"
const KEY_OWNER := "20.14"
const TOMBSTONE_OWNER := "20.21"
const SUBSTITUTION_OWNER := "18.10"
const CLAIM_OWNER := "18.12"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-37.25-identity"
const VRF_IDS: Array[String] = [VRF_ID]
const TOMBSTONE_HOLD_TICKS := 1200

const PARTICIPANTS: Array[String] = [
	"claimed_input", "worker", "bound_workshop",
	"bound_container", "bound_target",
]
const TRANSITIONS: Array[String] = [
	"consumed", "transformed", "split", "substituted",
	"possessed", "killed", "ghosted", "player_control",
	"destroyed",
]
# Same-tick resolution order, printed: worker death and
# possession first, then destruction and consumption,
# then transformation and split, then substitution and
# player control last, so no reference ever resolves,
# even briefly, to an entity its row did not name.
const SAME_TICK_ORDER: Array[String] = [
	"killed", "possessed", "ghosted", "destroyed",
	"consumed", "transformed", "split", "substituted",
	"player_control",
]
const SURFACES: Array[String] = [
	"jobs_list_row", "claim_marker",
	"completion_record", "tombstone_marker",
]
const HAZARDS := [
	{"hazard": "a job consuming an unclaimed substitute",
		"ruling": "repaired",
		"rule": "a job may consume only its claimed input or a lawful heir its row names; a substitute is visibly a substitute, never the claimed item, and repeated substitution never launders a claim onto a forbidden item"},
	{"hazard": "credit or claim landing on a successor form no row names",
		"ruling": "repaired",
		"rule": "credit lands only on the worker form its row names; a ghost, a mood and a controller are never credited where the row names the worker, and a ghost continuing the job is the recorded bug, not the rule"},
	{"hazard": "a jobs-list row silently becoming a different job after substitution",
		"ruling": "repaired",
		"rule": "re-pointing keeps the same job id and shows the substitute as a substitute with predecessor pointer; cancel and re-mint shows a new row and tombstones the old, never a silent swap"},
]

# fate: follow, fork, re_point, tombstone,
# drop_with_notice or impossible. job_fate: follow_heir,
# re_point_same_job, cancel_and_re_mint,
# suspend_against_tombstone, job_live_unassigned,
# job_cancelled_with_notice or impossible.
const RULES := {
	"claimed_input": {
		"consumed": ["tombstone", "suspend_against_tombstone",
			"no heir: the input is gone, the job suspends against its tombstone for at most 1200 ticks, then cancels with notice",
			"a job whose item is gone cancels with a stated reason, job item lost or destroyed"],
		"transformed": ["follow", "follow_heir",
			"exactly 1 named successor inherits the claim with predecessor pointer; the job follows the heir as the same job",
			"the wagon case: the item still exists but is no longer where the job named it, and that job cancels as misplaced"],
		"split": ["fork", "follow_heir",
			"exactly 1 heir, the lowest stable successor id, inherits the claim; every non-heir is a fork with predecessor pointer and no claim",
			"no genuine record pins split-input inheritance; interim only"],
		"substituted": ["re_point", "re_point_same_job",
			"only a substitute named by the substitution rule re-points the same job, shown as a substitute, never as the claimed item; a forbidden substitute is refused",
			"a forbidden item is never handled and forbidding materials clears in-process hauling jobs"],
		"possessed": ["impossible", "impossible",
			"an item cannot be possessed by a mood",
			"moods strike dwarves, who stop whatever they are doing"],
		"killed": ["impossible", "impossible",
			"an item is destroyed or consumed, never killed",
			"job item lost or destroyed is the item-side cancellation"],
		"ghosted": ["impossible", "impossible",
			"an item leaves no ghost",
			"ghosts are the spiritual essence of an intelligent creature"],
		"player_control": ["impossible", "impossible",
			"an item cannot pass under player control as a worker can",
			"no genuine record; interim only"],
		"destroyed": ["tombstone", "suspend_against_tombstone",
			"no heir: the job suspends against the tombstone for at most 1200 ticks, then cancels with notice; claim released at cancellation",
			"job item lost or destroyed cancels with a stated reason"],
	},
	"worker": {
		"consumed": ["impossible", "impossible",
			"a worker is killed or transformed, never consumed as a job input",
			"no genuine record; interim only"],
		"transformed": ["follow", "suspend_against_tombstone",
			"the same stable worker identity in a successor form; the job suspends, the claim is held, and credit may land only on the returned worker, never the successor form",
			"transformation into a werebeast or otherwise is its own announcement family; no genuine record binds the job to the beast form"],
		"split": ["impossible", "impossible",
			"a worker does not split into successors",
			"no genuine record; interim only"],
		"substituted": ["re_point", "re_point_same_job",
			"only a named replacement worker re-points the same job; credit for work before the swap stays with the predecessor, after it with the substitute, never double-counted",
			"claim mechanics stay with the cited claim owner; interim only"],
		"possessed": ["drop_with_notice", "job_cancelled_with_notice",
			"the mood is a separate job, never this job continued; this job cancels with notice, its claim is released, and no credit lands on the mood",
			"a moody dwarf stops whatever they are doing, claims a workshop and kicks out its user; a possessed mood grants no experience"],
		"killed": ["tombstone", "job_live_unassigned",
			"the worker tombstones, the claim is released, and the job stays live and unassigned for a new worker; no credit lands on the dead worker",
			"host rule cited: worker death leaves the job live and unassigned"],
		"ghosted": ["tombstone", "job_live_unassigned",
			"the ghost is a successor form no row names for claim or credit; the job stays live and unassigned and the ghost never continues it",
			"dead dwarves may return as ghosts; some ghosts continuing their jobs is recorded as a bug"],
		"player_control": ["follow", "suspend_against_tombstone",
			"the same stable worker identity under a controller; the job suspends with a controlled marker, the claim is held, and credit names the worker, never the controller",
			"no genuine fortress record; interim only"],
		"destroyed": ["impossible", "impossible",
			"a worker is killed, never destroyed as an item is",
			"citizen death is its own announcement family"],
	},
	"bound_workshop": {
		"consumed": ["impossible", "impossible",
			"a workshop is deconstructed or destroyed, never consumed",
			"no genuine record; interim only"],
		"transformed": ["tombstone", "cancel_and_re_mint",
			"a rebuilt or converted workshop is a successor the job does not follow; the job cancels and any new job mints fresh against the successor",
			"a moody dwarf claims a workshop and renders it unusable until the mood ends"],
		"split": ["impossible", "impossible",
			"a workshop does not split into successor workshops",
			"no genuine record; interim only"],
		"substituted": ["tombstone", "cancel_and_re_mint",
			"another workshop is never silently this job's workshop; the job cancels and re-mints against the named workshop",
			"no genuine record; interim only"],
		"possessed": ["impossible", "impossible",
			"a workshop is claimed by a mood, never possessed itself",
			"the mood claims the workshop for its duration"],
		"killed": ["impossible", "impossible",
			"a workshop is destroyed, never killed",
			"no genuine record; interim only"],
		"ghosted": ["impossible", "impossible",
			"a workshop leaves no ghost",
			"ghosts are the essence of an intelligent creature"],
		"player_control": ["impossible", "impossible",
			"a workshop cannot pass under player control as a worker can",
			"no genuine record; interim only"],
		"destroyed": ["tombstone", "job_cancelled_with_notice",
			"no heir: the job cancels with notice and every claim it held is released",
			"job cancellation is announced with a stated reason"],
	},
	"bound_container": {
		"consumed": ["tombstone", "suspend_against_tombstone",
			"contents heirs are consumed through their own identity rows, never re-decided here; the job suspends against the container tombstone for at most 1200 ticks",
			"kitchen and container heirs stay with their own rows, cited"],
		"transformed": ["follow", "follow_heir",
			"exactly 1 named successor container inherits the binding with predecessor pointer; the job follows the heir",
			"no genuine record; interim only"],
		"split": ["fork", "follow_heir",
			"exactly 1 heir container, the lowest stable successor id, keeps the binding; non-heirs are forks with predecessor pointer and no claim",
			"no genuine record; interim only"],
		"substituted": ["re_point", "re_point_same_job",
			"only a named substitute container re-points the same job, shown as a substitute; a forbidden substitute is refused",
			"a forbidden item is never handled"],
		"possessed": ["impossible", "impossible",
			"a container cannot be possessed by a mood",
			"moods strike dwarves"],
		"killed": ["impossible", "impossible",
			"a container is destroyed or consumed, never killed",
			"no genuine record; interim only"],
		"ghosted": ["impossible", "impossible",
			"a container leaves no ghost",
			"ghosts are the essence of an intelligent creature"],
		"player_control": ["impossible", "impossible",
			"a container cannot pass under player control",
			"no genuine record; interim only"],
		"destroyed": ["tombstone", "suspend_against_tombstone",
			"no heir: the job suspends against the tombstone for at most 1200 ticks, then cancels with notice",
			"job item lost or destroyed cancels with a stated reason"],
	},
	"bound_target": {
		"consumed": ["tombstone", "job_cancelled_with_notice",
			"the target is gone; the job cancels with notice and releases its claims",
			"job cancellation is announced with a stated reason"],
		"transformed": ["follow", "follow_heir",
			"exactly 1 named successor target inherits the binding with predecessor pointer; the job follows the heir",
			"no genuine record; interim only"],
		"split": ["fork", "follow_heir",
			"exactly 1 heir target, the lowest stable successor id, keeps the binding; non-heirs are forks with predecessor pointer",
			"no genuine record; interim only"],
		"substituted": ["tombstone", "cancel_and_re_mint",
			"another target is never silently this job's target; the job cancels and re-mints against the named target",
			"no genuine record; interim only"],
		"possessed": ["impossible", "impossible",
			"a target cannot be possessed by a mood",
			"moods strike dwarves"],
		"killed": ["tombstone", "job_cancelled_with_notice",
			"a killed target tombstones; the job cancels with notice and no credit lands for the uncompleted work",
			"job cancellation is announced with a stated reason"],
		"ghosted": ["tombstone", "job_cancelled_with_notice",
			"the ghost is a successor form the job does not follow; the job cancels with notice",
			"dead dwarves may return as ghosts haunting the fortress"],
		"player_control": ["impossible", "impossible",
			"a target cannot pass under player control as a worker can",
			"no genuine record; interim only"],
		"destroyed": ["tombstone", "job_cancelled_with_notice",
			"no heir: the job cancels with notice and releases its claims",
			"job cancellation is announced with a stated reason"],
	},
}

var jobs: Dictionary = {}
var tombstones: Dictionary = {}
var retired_ids: Dictionary = {}
var credit: Dictionary = {}
var next_job_id := 1
var epoch := 1
var tick := 0


static func census() -> Dictionary:
	var impossible := 0
	for p in PARTICIPANTS:
		for t in TRANSITIONS:
			if str(RULES[p][t][0]) == "impossible":
				impossible += 1
	return {
		"participants": PARTICIPANTS.size(),
		"transitions": TRANSITIONS.size(),
		"rows": PARTICIPANTS.size() * TRANSITIONS.size(),
		"impossible_rows": impossible,
		"hazards": HAZARDS.size(),
		"surfaces": SURFACES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size(),
		"host_owner": HOST_OWNER,
		"template_owner": TEMPLATE_OWNER,
		"key_owner": KEY_OWNER,
		"tombstone_hold_ticks": TOMBSTONE_HOLD_TICKS,
		"generic_form": false,
	}


static func row(participant: String, transition: String) -> Dictionary:
	if participant not in PARTICIPANTS \
			or transition not in TRANSITIONS:
		return {}
	var r: Array = RULES[participant][transition]
	var fate := str(r[0])
	var job_fate := str(r[1])
	var claim := "claim follows the named heir only"
	var credit_rule := "credit names the worker form its row names, never a successor form"
	var continuity := "same job id, successor shown as successor with predecessor pointer"
	if fate == "impossible":
		claim = "impossible, printed never omitted"
		credit_rule = "impossible, printed never omitted"
		continuity = "impossible, printed never omitted"
	elif job_fate == "cancel_and_re_mint":
		claim = "claim released at cancellation; any new job claims fresh"
		continuity = "old row tombstones, new job mints a fresh id and row"
	elif job_fate == "job_cancelled_with_notice":
		claim = "claim released at cancellation with notice"
		continuity = "row ends cancelled with its reason shown"
	elif job_fate == "job_live_unassigned":
		claim = "claim released; job live and unassigned"
		continuity = "same job id and row, worker shown unassigned"
	elif job_fate == "suspend_against_tombstone":
		claim = "claim held only while suspended, released at the printed bound"
		continuity = "same job id and row with a suspended tombstone marker"
	return {
		"participant": participant,
		"entity_class": participant,
		"identity_key_form": "stable participant id citing Prompt 20.14, never name, position or index; a namesake is a different participant",
		"transition": transition,
		"heir_rule": str(r[2]),
		"reference_class": "job binding, claim marker, jobs-list row and completion record",
		"fate": fate,
		"job_fate": job_fate,
		"claim_release": claim,
		"completion_credit": credit_rule,
		"row_continuity": continuity,
		"id_reuse_epoch": "a retired identity is never reissued while any reference can name it; epoch advances and ids only mint upward",
		"stale_presentation": "a successor, fork or tombstone is shown as that thing, never dressed as the original; resolving a stale reference is never a side effect of looking at it",
		"same_tick_order": "worker death and possession, then destruction and consumption, then transformation and split, then substitution and player control",
		"genuine_anchor": str(r[3]),
		"host_cited": HOST_OWNER,
		"template_cited": TEMPLATE_OWNER,
		"names_participant_after": fate in ["follow", "fork", "re_point"],
		"interim": true,
		"label": INTERIM_LABEL,
		"verify": VRF_IDS.duplicate(),
	}


static func hazard_rows() -> Array:
	var out: Array = []
	for h in HAZARDS:
		var r: Dictionary = (h as Dictionary).duplicate()
		r["interim"] = true
		r["label"] = INTERIM_LABEL
		r["verify"] = VRF_IDS.duplicate()
		out.append(r)
	return out


static func fixture_legs() -> Array:
	var legs: Array = []
	for p in PARTICIPANTS:
		legs.append({
			"leg": p + "_transitions_staged",
			"fixture_cited": "6.14",
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"outside_data_save": true,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"a job never consumes an unclaimed substitute",
				"credit never lands on a ghost, mood or controller",
				"a jobs-list row never silently becomes a different job",
				"a same-name namesake never inherits a claim",
				"repeated substitution never launders onto a forbidden item",
				"a retired identity is never silently reissued",
				"looking at a stale reference never resolves it",
				"a returning worker never duplicates membership",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if PARTICIPANTS.size() != 5 or TRANSITIONS.size() != 9:
		errs.append("census size")
	var impossible := 0
	for p in PARTICIPANTS:
		for t in TRANSITIONS:
			var pair := row(p, t)
			if pair.is_empty():
				errs.append("missing row " + p + "/" + t)
				continue
			if str(pair["fate"]) == "impossible":
				impossible += 1
			for field in ["entity_class", "identity_key_form",
					"heir_rule", "reference_class", "fate",
					"job_fate", "claim_release",
					"completion_credit", "row_continuity",
					"id_reuse_epoch", "stale_presentation",
					"genuine_anchor"]:
				if str(pair.get(field, "")).is_empty():
					errs.append("empty " + field + " " + p + "/" + t)
			if not bool(pair["interim"]):
				errs.append("unlabelled " + p + "/" + t)
	if impossible != 18:
		errs.append("impossible count %d" % impossible)
	if str(row("claimed_input", "substituted")["job_fate"]) != "re_point_same_job" \
			or str(row("worker", "possessed")["job_fate"]) != "job_cancelled_with_notice" \
			or str(row("worker", "killed")["job_fate"]) != "job_live_unassigned" \
			or str(row("worker", "ghosted")["fate"]) != "tombstone" \
			or str(row("claimed_input", "possessed")["fate"]) != "impossible" \
			or str(row("bound_workshop", "substituted")["job_fate"]) != "cancel_and_re_mint":
		errs.append("pinned rows")
	if not row("unknown", "consumed").is_empty() \
			or not row("worker", "unknown").is_empty():
		errs.append("unknown row not empty")
	if hazard_rows().size() != 3:
		errs.append("hazards")
	return errs


# Engine: a job binds participants by stable id only.
# Names are display only, so a namesake never inherits.
func bind(bindings: Dictionary) -> Dictionary:
	var job := {
		"id": next_job_id, "state": "live",
		"bindings": bindings.duplicate(true),
		"predecessors": {}, "notices": [],
		"suspended_until": -1, "substitutions": 0,
		"credit_worker": str(bindings.get("worker", "")),
	}
	jobs[next_job_id] = job
	next_job_id += 1
	return {"standing": "bound", "job_id": int(job["id"])}


func _retire(participant_id: String, fate: String) -> void:
	if participant_id.is_empty():
		return
	retired_ids[participant_id] = fate
	tombstones[participant_id] = {
		"participant_id": participant_id, "fate": fate,
		"epoch": epoch, "tick": tick,
	}


func apply_transition(job_id: int, participant: String,
		transition: String, heir_id: String = "",
		heir_forbidden: bool = false) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "rejected_unknown_job"}
	var pair := row(participant, transition)
	if pair.is_empty():
		return {"standing": "rejected_unknown"}
	if str(pair["fate"]) == "impossible":
		return {"standing": "impossible_printed",
			"job_id": job_id, "participant": participant,
			"transition": transition}
	var job: Dictionary = jobs[job_id]
	if str(job["state"]) in ["cancelled", "done"]:
		return {"standing": "rejected_job_ended", "job_id": job_id}
	var bindings: Dictionary = job["bindings"]
	var old_id := str(bindings.get(participant, ""))
	var fate := str(pair["fate"])
	var job_fate := str(pair["job_fate"])
	if fate in ["follow", "fork", "re_point"] \
			and transition != "player_control" \
			and not (participant == "worker" \
				and transition == "transformed"):
		if heir_id.is_empty():
			return {"standing": "rejected_no_named_heir",
				"job_id": job_id}
		if heir_id == old_id:
			return {"standing": "rejected_heir_is_original",
				"job_id": job_id}
		if retired_ids.has(heir_id):
			return {"standing": "rejected_retired_heir",
				"job_id": job_id}
		if heir_forbidden:
			return {"standing": "rejected_forbidden_substitute",
				"job_id": job_id,
				"reason": "repeated substitution never launders a claim onto a forbidden item"}
		(job["predecessors"] as Dictionary)[heir_id] = old_id
		bindings[participant] = heir_id
		if participant == "worker":
			job["credit_worker"] = heir_id
		if transition == "substituted":
			job["substitutions"] = int(job["substitutions"]) + 1
		_retire(old_id, fate + "_predecessor")
		return {"standing": job_fate, "job_id": job_id,
			"participant": participant, "from": old_id,
			"to": heir_id, "shown_as": "successor"}
	if job_fate == "suspend_against_tombstone":
		job["state"] = "suspended_tombstone"
		job["suspended_until"] = tick + TOMBSTONE_HOLD_TICKS
		(job["notices"] as Array).append(
			participant + " " + transition
			+ ": job suspended against tombstone until tick "
			+ str(int(job["suspended_until"])))
		if participant == "worker":
			job["credit_worker"] = ""
		return {"standing": job_fate, "job_id": job_id,
			"suspended_until": int(job["suspended_until"]),
			"marker": "suspended_tombstone"}
	if job_fate == "job_live_unassigned":
		_retire(old_id, "tombstone")
		bindings[participant] = ""
		job["state"] = "live_unassigned"
		if participant == "worker":
			job["credit_worker"] = ""
		(job["notices"] as Array).append(
			participant + " " + transition
			+ ": job live and unassigned, claim released")
		return {"standing": job_fate, "job_id": job_id,
			"claim_released": true}
	# cancel_and_re_mint and job_cancelled_with_notice.
	_retire(old_id, fate)
	job["state"] = "cancelled"
	job["credit_worker"] = ""
	(job["notices"] as Array).append(
		participant + " " + transition
		+ ": job cancelled with notice, claims released")
	return {"standing": job_fate, "job_id": job_id,
		"claim_released": true,
		"re_mint": job_fate == "cancel_and_re_mint"}


func apply_same_tick(job_id: int, events: Array) -> Dictionary:
	var ordered := events.duplicate()
	ordered.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return SAME_TICK_ORDER.find(str(a["transition"])) \
			< SAME_TICK_ORDER.find(str(b["transition"])))
	var results: Array = []
	for e in ordered:
		results.append(apply_transition(job_id,
			str(e["participant"]), str(e["transition"]),
			str(e.get("heir_id", "")),
			bool(e.get("heir_forbidden", false))))
	return {"standing": "same_tick_resolved",
		"job_id": job_id, "results": results}


func consume_input(job_id: int, item_id: String) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "rejected_unknown_job"}
	var job: Dictionary = jobs[job_id]
	if str((job["bindings"] as Dictionary).get(
			"claimed_input", "")) != item_id:
		return {"standing": "rejected_unclaimed_substitute",
			"job_id": job_id,
			"reason": "a job may consume only its claimed input or a lawful heir"}
	return {"standing": "consumed_claimed_input",
		"job_id": job_id, "item_id": item_id}


func complete(job_id: int, worker_form: String) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "rejected_unknown_job"}
	var job: Dictionary = jobs[job_id]
	if str(job["state"]) != "live" \
			or str(job["credit_worker"]).is_empty() \
			or worker_form != str(job["credit_worker"]):
		return {"standing": "rejected_credit_form",
			"job_id": job_id,
			"reason": "credit lands only on the worker form its row names, never a ghost, mood or controller"}
	job["state"] = "done"
	credit[worker_form] = int(credit.get(worker_form, 0)) + 1
	return {"standing": "completed_credited",
		"job_id": job_id, "credited": worker_form}


func advance(to_tick: int) -> Dictionary:
	tick = to_tick
	var cancelled: Array = []
	for id in jobs:
		var job: Dictionary = jobs[id]
		if str(job["state"]) == "suspended_tombstone" \
				and tick >= int(job["suspended_until"]):
			job["state"] = "cancelled"
			job["credit_worker"] = ""
			(job["notices"] as Array).append(
				"tombstone hold bound reached at tick "
				+ str(tick) + ": job cancelled with notice")
			cancelled.append(int(id))
	return {"standing": "advanced", "tick": tick,
		"cancelled": cancelled}


func job_state(job_id: int) -> Dictionary:
	if not jobs.has(job_id):
		return {}
	return (jobs[job_id] as Dictionary).duplicate(true)


func observe(job_id: int) -> Dictionary:
	# Observation alone never resolves a stale reference.
	if not jobs.has(job_id):
		return {}
	var job: Dictionary = jobs[job_id]
	return {"job_id": job_id, "state": str(job["state"]),
		"bindings": (job["bindings"] as Dictionary).duplicate()}


func save_state() -> Dictionary:
	return {"jobs": jobs.duplicate(true),
		"tombstones": tombstones.duplicate(true),
		"retired_ids": retired_ids.duplicate(true),
		"credit": credit.duplicate(true),
		"next_job_id": next_job_id, "epoch": epoch,
		"tick": tick}


func load_state(state: Dictionary) -> void:
	jobs = {}
	var saved: Dictionary = state.get("jobs", {})
	for k in saved:
		jobs[int(k)] = (saved[k] as Dictionary).duplicate(true)
	tombstones = (state.get("tombstones", {}) as Dictionary).duplicate(true)
	retired_ids = (state.get("retired_ids", {}) as Dictionary).duplicate(true)
	credit = (state.get("credit", {}) as Dictionary).duplicate(true)
	next_job_id = int(state.get("next_job_id", 1))
	epoch = int(state.get("epoch", 1))
	tick = int(state.get("tick", 0))
