class_name JobLifecycleTransitions
extends RefCounted

## Prompt 18.21 sole owner: job lifecycle
## transitions, claim, suspension, cancellation,
## failure, re-queue and partial-work residue.
## Host Prompt 18 (jobs list shell) is cited,
## never restated. Neighbour 19.45 and the
## 18-family arbitration rows are cited only and
## not re-audited. Lifecycle fields cite the
## Prompt 70.36 template (entity and state census,
## entry guards, exit guards, reversible or
## absorbing partition, interrupted-transition
## fate, residue ledger, save, load and mode fate).
## No rival vocabulary is minted. Subordinate
## registers 140.21 and 444.18 are cited by label
## only.
##
## Genuine evidence first (DF2014 wiki,
## older-version pages): the job list shows
## current jobs, unworked jobs show as Inactive,
## and a non-active job can instead be Suspended,
## put on hold because something prevented a dwarf
## doing it or because the player suspended it;
## the classic job list keys toggle repeat and
## suspend, cancel a job, and remove the worker
## from a job. A job cancellation is announced
## with a stated reason, followed by a suspension
## notice if the job is furniture placement or
## building a construction, and construction
## cancelled for a creature occupying the site
## leaves the construction suspended, to be
## cancelled and reissued or unsuspended; repeated
## interruption still moves a construction
## incrementally toward completion once a dwarf
## touches it again. Dismantling the wagon cancels
## a returning hauler job as misplaced even though
## the item still exists on the ground, and that
## particular job is cancelled for that moment
## while another hauling job may form later.
## Hostile creatures spook dwarves into cancelling
## their jobs. A workshop repeat job is sent back
## to the bottom of the queue after it is done,
## the active job and manually suspended jobs are
## labelled in the workshop list, and items claimed
## by other tasks can suspend construction until
## the interfering task finishes and the player
## unsuspends it.
##
## PARTIAL: no staged genuine 0.47.05 record pins
## the full transition guards, reversibility,
## re-queue verdicts or residue ledger per job
## family, so every row below is interim,
## project-chosen and non-classic behind the 1
## open row VERIFY-41.24-18-21-lifecycle, except
## the genuine Inactive and Suspended forms, the
## suspend, cancel and remove-worker acts,
## construction suspension with incremental
## progress, and the cancelled hauler job whose
## item remains. Owner not yet wired into the
## live fortress loop. No FULL claim.

# Host and neighbours are cited by owner id only:
# preloading the jobs list shell drags in global
# class names an archive staging copy cannot
# resolve.
const PROMPT_OWNER := "18.21"
const HOST_OWNER := "18"
const TEMPLATE_OWNER := "70.36"
const NEIGHBOUR_OWNER := "19.45"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-41.24-18-21-lifecycle"
const VRF_IDS: Array[String] = [VRF_ID]

const FAMILIES: Array[String] = [
	"digging", "hauling", "construction",
	"workshop_production", "gathering", "service",
]
const STATES: Array[String] = [
	"created", "claimed", "working", "suspended",
	"cancelled", "completed", "failed", "expired",
]
const INTERRUPTIONS: Array[String] = [
	"worker_death", "suspension_mid_work",
	"cancellation_mid_work",
]
const ABSORBING: Array[String] = [
	"cancelled", "completed", "failed", "expired",
]

# Per family: residue, failure verdict, worker
# death successor, expirable, suspension claim
# retention, genuine anchor.
const PROFILES := {
	"digging": [
		"the dug fraction stays as partial progress on the tile, never a finished opening and never untouched stone",
		"requeue_successor", "created", false,
		"the target designation claim is retained; the worker and tool claims are released",
		"a mining designation cancelled for damp or warm stone is removed for that tile; dig progress per family is otherwise interim"],
	"hauling": [
		"the hauled item stays at the tile where it was dropped, unclaimed, and no part of the carry counts as delivered",
		"dies_new_job_may_form", "cancelled", false,
		"the item claim is retained by the suspended job; the worker claim is released",
		"dismantling the wagon cancels the returning hauler job as misplaced while the item remains on the ground and a new hauling job may form later"],
	"construction": [
		"the partial construction and its site material stay at the site; progress increments toward completion on each resumed touch",
		"retry_in_place", "suspended", false,
		"the material and target claims are retained by the site; the worker claim is released",
		"construction cancelled for a creature occupying the site leaves the construction suspended, and repeated interruption still moves it incrementally toward completion"],
	"workshop_production": [
		"unconsumed inputs are returned to stock, consumed inputs are accounted once in the ledger, and the queue slot is freed",
		"dies", "created", true,
		"the workshop slot and input claims are retained; the worker claim is released",
		"a repeat workshop job is sent back to the bottom of the queue after it is done; active and manually suspended jobs are labelled in the list"],
	"gathering": [
		"the partial cut fraction stays on the tree or plant, never a felled tree and never an untouched one",
		"requeue_successor", "created", false,
		"the target claim is retained; the worker and tool claims are released",
		"hostile creatures spook dwarves into cancelling their jobs; gathering residue per family is otherwise interim"],
	"service": [
		"no material residue; the unmet need itself is the residue and is carried by the patient, not the job",
		"dies", "cancelled", true,
		"the patient target claim is retained; the worker claim is released",
		"no genuine record pins service job residue; interim only"],
}

# Per state: partition, entry guard, exit guard.
const STATE_PROFILES := {
	"created": ["reversible",
		"a designation, order, queue entry or system need creates the job unclaimed; it shows Inactive",
		"claimed through the claim guard, suspended by the player, cancelled, or expired where the family row allows expiry"],
	"claimed": ["reversible",
		"an eligible idle worker claims the job, taking the worker, material, tool and target claims its row names",
		"working when the worker reaches the work, back to created on remove-worker, suspended, or cancelled"],
	"working": ["reversible",
		"the claiming worker is at the work site with its claims held",
		"completed, failed, suspended, cancelled, or the worker-death successor its family row names"],
	"suspended": ["reversible",
		"the player suspends the job, or something prevents the worker doing it and the job is put on hold; it shows Suspended, never Inactive",
		"resumed only through the resume guard, which explicitly re-takes every claim suspension released, or cancelled"],
	"cancelled": ["absorbing",
		"the player cancels the job, or a cancellation cause fires with a stated reason",
		"no reversal route: a cancelled instance never revives; new work is a new instance"],
	"completed": ["absorbing",
		"the work finishes and its product or effect is delivered exactly once",
		"no reversal route: a repeat order forms a new instance at the bottom of the queue, never this one again"],
	"failed": ["absorbing",
		"the work cannot be done and the failure cause fires; failure is distinct from cancellation and from expiry",
		"no reversal route for this instance: the family row re-queues a named successor, retries in place as suspended, or the job dies"],
	"expired": ["absorbing",
		"the order, mandate or need lapses before the work is done, through its own expiry guard",
		"no reversal route: an expired job never borrows failure or cancellation residue"],
}

const HAZARDS := [
	{"hazard": "cancelled jobs leaving finished-work residue",
		"ruling": "repaired",
		"rule": "cancellation leaves only the printed partial-work residue, accounted once in the ledger; dug and cut fractions stay partial, a hauled item stays where dropped, and consumed material is never both returned and spent"},
	{"hazard": "failed jobs re-queuing contrary to rows",
		"ruling": "repaired",
		"rule": "failure follows the family verdict exactly: digging and gathering re-queue a named successor instance, construction retries in place as suspended, and hauling, workshop and service jobs die with no successor minted by the failure itself"},
	{"hazard": "a dead worker's claims persisting",
		"ruling": "repaired",
		"rule": "worker death lands the job in its printed successor and releases the worker and tool claims at once; no claim is ever held by a dead worker, and retained material or target claims belong to the job or site, never the corpse"},
]

var jobs: Dictionary = {}


static func census() -> Dictionary:
	var impossible := 0
	var absorbing := 0
	for f in FAMILIES:
		for s in STATES:
			var r := row(f, s)
			if str(r["verdict"]) == "impossible":
				impossible += 1
			elif str(r["partition"]) == "absorbing":
				absorbing += 1
	return {
		"families": FAMILIES.size(),
		"states": STATES.size(),
		"interruptions": INTERRUPTIONS.size(),
		"rows": FAMILIES.size() * STATES.size(),
		"impossible_rows": impossible,
		"absorbing_rows": absorbing,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size(),
		"host_owner": HOST_OWNER,
		"template_owner": TEMPLATE_OWNER,
		"generic_form": false,
	}


static func row(family: String, state: String) -> Dictionary:
	if family not in FAMILIES or state not in STATES:
		return {}
	var p: Array = PROFILES[family]
	var sp: Array = STATE_PROFILES[state]
	var impossible: bool = state == "expired" \
			and not bool(p[3])
	return {
		"family": family,
		"state": state,
		"verdict": "impossible" if impossible else "rowed",
		"entity_state_census": family + " job in state " + state + " under host Prompt 18, cited never restated",
		"entry_guard": ("impossible: a " + family + " job has no expiry guard and can never enter expired") if impossible else str(sp[1]),
		"exit_guard": ("impossible: no exit is rowed because the state cannot be entered") if impossible else str(sp[2]),
		"partition": str(sp[0]),
		"reversal_route": "no reversal route" if str(sp[0]) == "absorbing" else "reversible only through the printed exit guard, with the residue below",
		"interrupted_transition_fate": "interrupting a transition out of " + state + " strands the job in 1 named part-done state with 1 residue ledger; resume, rollback or abandon each fire once, never restoring the pre-transition state whole and never duplicating residue",
		"residue_ledger": str(p[0]),
		"failure_verdict": str(p[1]),
		"worker_death_successor": str(p[2]),
		"worker_death_fate": "worker death mid-job lands a " + family + " job in " + str(p[2]) + " and releases the worker and tool claims; no claim is held by the dead worker",
		"suspension_claims": str(p[4]),
		"cancellation_fate": "cancellation mid-work is absorbing for this instance and leaves the residue above accounted once, neither finished work nor untouched work",
		"save_load_mode_fate": "the " + state + " state, its claims, attempt count and residue ledger survive save, load and mode transfer distinctly; reloading never completes work, re-queues a dead job or revives a claim",
		"genuine_anchor": str(p[5]),
		"host_cited": HOST_OWNER,
		"template_cited": TEMPLATE_OWNER,
		"neighbour_cited": NEIGHBOUR_OWNER,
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
	for f in FAMILIES:
		legs.append({
			"leg": f + "_lifecycle_staged",
			"fixture_cited": "6.14",
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"outside_data_save": true,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"a cancelled job never leaves finished-work residue",
				"a failed job never re-queues contrary to its family row",
				"a dead worker never holds a claim",
				"an absorbing state never reverses",
				"residue is never duplicated by a repeated cancel or retry",
				"an interrupted transition never restores the pre-transition state whole",
				"suspension never silently re-claims what it released",
				"reload never completes, re-queues or revives a job",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if FAMILIES.size() != 6 or STATES.size() != 8 \
			or INTERRUPTIONS.size() != 3:
		errs.append("census size")
	var impossible := 0
	var absorbing := 0
	for f in FAMILIES:
		for s in STATES:
			var r := row(f, s)
			if r.is_empty():
				errs.append("missing row " + f + "/" + s)
				continue
			if str(r["verdict"]) == "impossible":
				impossible += 1
			elif str(r["partition"]) == "absorbing":
				absorbing += 1
			for field in ["entity_state_census",
					"entry_guard", "exit_guard",
					"partition", "reversal_route",
					"interrupted_transition_fate",
					"residue_ledger", "failure_verdict",
					"worker_death_fate",
					"suspension_claims",
					"cancellation_fate",
					"save_load_mode_fate",
					"genuine_anchor"]:
				if str(r.get(field, "")).is_empty():
					errs.append("empty " + field + " " + f + "/" + s)
			if not bool(r["interim"]):
				errs.append("unlabelled " + f + "/" + s)
	if impossible != 4:
		errs.append("impossible count %d" % impossible)
	if absorbing != 20:
		errs.append("absorbing count %d" % absorbing)
	if str(row("digging", "expired")["verdict"]) != "impossible" \
			or str(row("service", "expired")["verdict"]) != "rowed" \
			or str(row("construction", "failed")["failure_verdict"]) != "retry_in_place" \
			or str(row("hauling", "working")["worker_death_successor"]) != "cancelled" \
			or str(row("workshop_production", "completed")["partition"]) != "absorbing" \
			or str(row("gathering", "suspended")["partition"]) != "reversible":
		errs.append("pinned rows")
	if not row("unknown", "created").is_empty() \
			or not row("digging", "unknown").is_empty():
		errs.append("unknown row not empty")
	if hazard_rows().size() != 3:
		errs.append("hazards")
	return errs


# Engine: 1 named state per job at all times, claims
# named on the job, residue ledgered once. Absorbing
# states refuse every further transition.
func create_job(job_id: String, family: String,
		material: String = "", target: String = "",
		material_total: int = 0) -> Dictionary:
	if family not in FAMILIES or jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	jobs[job_id] = {
		"id": job_id, "family": family,
		"state": "created", "worker": "",
		"claims": {}, "material": material,
		"target": target,
		"material_total": material_total,
		"material_consumed": 0,
		"progress": 0.0, "attempt": 1,
		"item_position": "", "pending": "",
		"residue": {}, "successor": "",
	}
	return {"standing": "created", "job": job_id,
		"state": "created", "display": "Inactive"}


func _claim_conflict(job_id: String, kind: String,
		value: String) -> bool:
	if value.is_empty():
		return false
	for other_id in jobs:
		if str(other_id) == job_id:
			continue
		var claims: Dictionary = jobs[other_id]["claims"]
		if str(claims.get(kind, "")) == value:
			return true
	return false


func claim_job(job_id: String, worker: String,
		tool: String = "") -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	if str(j["state"]) != "created":
		return {"standing": "refused_guard", "job": job_id,
			"state": str(j["state"])}
	for kind_value in [["material", str(j["material"])],
			["tool", tool], ["target", str(j["target"])]]:
		if _claim_conflict(job_id, str(kind_value[0]),
				str(kind_value[1])):
			return {"standing": "refused_claim_held",
				"job": job_id, "claim": str(kind_value[0])}
	var claims := {"worker": worker}
	if not str(j["material"]).is_empty():
		claims["material"] = str(j["material"])
	if not tool.is_empty():
		claims["tool"] = tool
	if not str(j["target"]).is_empty():
		claims["target"] = str(j["target"])
	j["claims"] = claims
	j["worker"] = worker
	j["state"] = "claimed"
	return {"standing": "claimed", "job": job_id,
		"state": "claimed", "claims": claims.duplicate()}


func start_work(job_id: String) -> Dictionary:
	if not jobs.has(job_id) \
			or str(jobs[job_id]["state"]) != "claimed":
		return {"standing": "refused_guard", "job": job_id}
	jobs[job_id]["state"] = "working"
	return {"standing": "working", "job": job_id,
		"state": "working"}


func add_progress(job_id: String, fraction: float,
		consumed: int = 0,
		item_position: String = "") -> Dictionary:
	if not jobs.has(job_id) \
			or str(jobs[job_id]["state"]) != "working":
		return {"standing": "refused_guard", "job": job_id}
	var j: Dictionary = jobs[job_id]
	j["progress"] = clampf(float(j["progress"]) + fraction,
		0.0, 1.0)
	j["material_consumed"] = mini(
		int(j["material_consumed"]) + consumed,
		int(j["material_total"]))
	if not item_position.is_empty():
		j["item_position"] = item_position
	return {"standing": "progress", "job": job_id,
		"progress": float(j["progress"])}


func _residue_ledger(j: Dictionary) -> Dictionary:
	if not (j["residue"] as Dictionary).is_empty():
		return (j["residue"] as Dictionary).duplicate()
	var ledger := {
		"family": str(j["family"]),
		"progress_fraction": float(j["progress"]),
		"finished": false,
		"item_position": str(j["item_position"]),
		"material_consumed": int(j["material_consumed"]),
		"material_returned": int(j["material_total"]) \
			- int(j["material_consumed"]),
		"accounted_once": true,
	}
	j["residue"] = ledger
	return ledger.duplicate()


func suspend_job(job_id: String) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	if str(j["state"]) not in ["claimed", "working", "created"]:
		return {"standing": "refused_guard", "job": job_id,
			"state": str(j["state"])}
	var claims: Dictionary = j["claims"]
	var released: Array = []
	for kind in ["worker", "tool"]:
		if claims.has(kind):
			released.append(kind)
			claims.erase(kind)
	j["worker"] = ""
	j["state"] = "suspended"
	return {"standing": "suspended", "job": job_id,
		"state": "suspended", "display": "Suspended",
		"released_claims": released,
		"retained_claims": claims.keys()}


func resume_job(job_id: String, worker: String,
		tool: String = "") -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	if str(j["state"]) != "suspended":
		return {"standing": "refused_guard", "job": job_id,
			"state": str(j["state"])}
	if _claim_conflict(job_id, "tool", tool):
		return {"standing": "refused_claim_held",
			"job": job_id, "claim": "tool"}
	# Resume explicitly re-takes what suspension
	# released; nothing is silently re-claimed.
	var retaken: Array = ["worker"]
	var claims: Dictionary = j["claims"]
	claims["worker"] = worker
	if not tool.is_empty():
		claims["tool"] = tool
		retaken.append("tool")
	j["worker"] = worker
	j["state"] = "claimed"
	return {"standing": "resumed", "job": job_id,
		"state": "claimed", "retaken_claims": retaken}


func remove_worker(job_id: String) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	if str(j["state"]) not in ["claimed", "working"]:
		return {"standing": "refused_guard", "job": job_id,
			"state": str(j["state"])}
	var claims: Dictionary = j["claims"]
	claims.erase("worker")
	claims.erase("tool")
	j["worker"] = ""
	j["state"] = "created"
	return {"standing": "worker_removed", "job": job_id,
		"state": "created", "display": "Inactive"}


func cancel_job(job_id: String, reason: String) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	if str(j["state"]) in ABSORBING:
		return {"standing": "refused_absorbing",
			"job": job_id, "state": str(j["state"]),
			"residue": _residue_ledger(j)}
	var ledger := _residue_ledger(j)
	j["claims"] = {}
	j["worker"] = ""
	j["state"] = "cancelled"
	return {"standing": "cancelled", "job": job_id,
		"state": "cancelled", "reason": reason,
		"residue": ledger}


func complete_job(job_id: String) -> Dictionary:
	if not jobs.has(job_id) \
			or str(jobs[job_id]["state"]) != "working":
		return {"standing": "refused_guard", "job": job_id}
	var j: Dictionary = jobs[job_id]
	j["progress"] = 1.0
	var ledger := _residue_ledger(j)
	ledger["finished"] = true
	j["residue"] = ledger
	j["claims"] = {}
	j["worker"] = ""
	j["state"] = "completed"
	return {"standing": "completed", "job": job_id,
		"state": "completed", "residue": ledger.duplicate()}


func fail_job(job_id: String, reason: String) -> Dictionary:
	if not jobs.has(job_id) \
			or str(jobs[job_id]["state"]) not in ["claimed", "working"]:
		return {"standing": "refused_guard", "job": job_id}
	var j: Dictionary = jobs[job_id]
	var verdict := str(PROFILES[str(j["family"])][1])
	var ledger := _residue_ledger(j)
	if verdict == "retry_in_place":
		j["attempt"] = int(j["attempt"]) + 1
		j["residue"] = {}
		var claims: Dictionary = j["claims"]
		claims.erase("worker")
		j["worker"] = ""
		j["state"] = "suspended"
		return {"standing": "failed_retry_in_place",
			"job": job_id, "state": "suspended",
			"attempt": int(j["attempt"]),
			"reason": reason, "residue": ledger}
	j["claims"] = {}
	j["worker"] = ""
	j["state"] = "failed"
	var successor := ""
	if verdict == "requeue_successor":
		successor = job_id + "-r" + str(int(j["attempt"]) + 1)
		create_job(successor, str(j["family"]),
			str(j["material"]), str(j["target"]),
			int(j["material_total"]) \
				- int(j["material_consumed"]))
		jobs[successor]["attempt"] = int(j["attempt"]) + 1
		jobs[successor]["progress"] = float(j["progress"])
		j["successor"] = successor
	return {"standing": "failed", "job": job_id,
		"state": "failed", "verdict": verdict,
		"successor": successor, "reason": reason,
		"residue": ledger}


func expire_job(job_id: String) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	if not bool(PROFILES[str(j["family"])][3]):
		return {"standing": "refused_impossible",
			"job": job_id, "state": str(j["state"])}
	if str(j["state"]) not in ["created", "suspended"]:
		return {"standing": "refused_guard", "job": job_id,
			"state": str(j["state"])}
	var ledger := _residue_ledger(j)
	j["claims"] = {}
	j["worker"] = ""
	j["state"] = "expired"
	return {"standing": "expired", "job": job_id,
		"state": "expired", "residue": ledger}


func worker_death(job_id: String) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	if str(j["state"]) not in ["claimed", "working"]:
		return {"standing": "refused_guard", "job": job_id,
			"state": str(j["state"])}
	var dead := str(j["worker"])
	var successor := str(PROFILES[str(j["family"])][2])
	var claims: Dictionary = j["claims"]
	claims.erase("worker")
	claims.erase("tool")
	j["worker"] = ""
	if successor == "cancelled":
		var ledger := _residue_ledger(j)
		j["claims"] = {}
		j["state"] = "cancelled"
		return {"standing": "worker_died", "job": job_id,
			"state": "cancelled", "dead_worker": dead,
			"claims_held_by_dead": 0, "residue": ledger}
	j["state"] = successor
	return {"standing": "worker_died", "job": job_id,
		"state": successor, "dead_worker": dead,
		"claims_held_by_dead": 0,
		"retained_claims": claims.keys()}


func begin_transition(job_id: String,
		to_state: String) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	if str(j["state"]) in ABSORBING \
			or not str(j["pending"]).is_empty():
		return {"standing": "refused_guard", "job": job_id,
			"state": str(j["state"])}
	j["pending"] = to_state
	return {"standing": "part_done", "job": job_id,
		"named_state": str(j["state"]) + "_to_" \
			+ to_state + "_part_done"}


func resolve_transition(job_id: String,
		mode: String) -> Dictionary:
	if not jobs.has(job_id) \
			or str(jobs[job_id]["pending"]).is_empty():
		return {"standing": "refused_no_pending",
			"job": job_id}
	var j: Dictionary = jobs[job_id]
	var to_state := str(j["pending"])
	j["pending"] = ""
	if mode == "rollback":
		return {"standing": "rolled_back", "job": job_id,
			"state": str(j["state"])}
	if mode == "abandon":
		return cancel_job(job_id,
			"interrupted transition abandoned")
	j["state"] = to_state
	if to_state in ABSORBING:
		var ledger := _residue_ledger(j)
		j["claims"] = {}
		j["worker"] = ""
		return {"standing": "transition_completed",
			"job": job_id, "state": to_state,
			"residue": ledger}
	return {"standing": "transition_completed",
		"job": job_id, "state": to_state}


func job_state(job_id: String) -> Dictionary:
	if not jobs.has(job_id):
		return {}
	var j: Dictionary = jobs[job_id]
	return {"id": job_id, "family": str(j["family"]),
		"state": str(j["state"]),
		"worker": str(j["worker"]),
		"claims": (j["claims"] as Dictionary).duplicate(),
		"progress": float(j["progress"]),
		"attempt": int(j["attempt"]),
		"successor": str(j["successor"])}


func save_state() -> Dictionary:
	return {"jobs": jobs.duplicate(true)}


func load_state(state: Dictionary) -> void:
	jobs = (state.get("jobs", {}) as Dictionary) \
		.duplicate(true)
