class_name JobClaimAtomicity
extends RefCounted

## Prompt 18.19 sole owner: job and item claim
## atomicity, compare-and-set claim, loser re-scan
## and scan-order independence. Host Prompt 18
## (jobs list shell) is cited and delegated to, never
## restated. Neighbours 18.11 (blocked-job
## arbitration), 18.14 (claim stealing) and 14.36
## are cited only, and operate only after an initial
## claim settles. Concurrency fields cite the Prompt
## 70.31 template (operation and host, actors,
## processing-order key, read basis, atomic unit,
## observable intermediate states, winner and loser
## fate, deferred queue, exactly-once scope,
## permutation invariance); the deterministic tie
## key cites Prompt 14.5 and any random tie-break
## stays with Prompt 70.30 by citation, with no
## random draw here. No rival vocabulary is minted.
## Subordinate registers 140.19 and 444.16 are cited
## by label only.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): jobs are created by designations, zones,
## workshop tasks and manager orders, and once
## created an idle dwarf with that labour enabled is
## assigned the job, while a dwarf completely
## refuses labours not assigned to them. An item
## being hauled, or inside a container tasked for
## hauling, cannot be used, and as soon as a hauling
## job is created the container is marked as part of
## that job and everything in it is unavailable
## before any dwarf has picked it up, which is why
## seed bags in a tasked barrel cannot be planted
## from. A workshop profile restricts which dwarves
## may use a workshop and the skill range allowed,
## profiles persist past the manager, and a dwarf
## in a strange mood can claim a workshop even
## outside the profile, kicking out any dwarf using
## it and rendering it unusable until the mood ends.
## Unworked jobs show as inactive on the jobs list.
##
## PARTIAL: no staged genuine 0.47.05 record pins
## tick order, claim winner, snapshot basis,
## atomicity or loser re-scan timing when several
## idle workers scan in one tick, so every row
## below is interim, project-chosen and non-classic
## behind the 1 open row
## VERIFY-39.24-18-19-concurrency. Owner not yet
## wired into the live fortress loop. No FULL claim.

const Host = preload("res://scripts/jobs_list_shell.gd")
const Arbitration = preload(
	"res://scripts/blocked_job_arbitration.gd")
const Stealing = preload("res://scripts/claim_stealing.gd")
const PROMPT_OWNER := "18.19"
const HOST_OWNER := "18"
const TEMPLATE_OWNER := "70.31"
const TIE_KEY_OWNER := "14.5"
const RANDOM_OWNER := "70.30"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-39.24-18-19-concurrency"
const VRF_IDS: Array[String] = [VRF_ID]
const RESCAN_DELAY_TICKS := 1

const CLAIM_CLASSES: Array[String] = [
	"job", "input_item", "workshop",
]
const CLAIMANT_SETS: Array[String] = [
	"one_eligible_idle", "two_eligible_idle",
	"many_eligible_idle", "eligible_plus_ineligible",
	"eligible_plus_busy", "eligible_plus_mood",
	"system_creation_plus_worker", "no_eligible_claimant",
]
const SURFACES: Array[String] = [
	"jobs_list_row", "claim_marker",
	"loser_idle_display", "stolen_vs_initial_marker",
]
const HAZARDS := [
	{"hazard": "two workers holding one job or item",
		"ruling": "repaired",
		"rule": "claim is one compare-and-set unit against the live holder and version, so exactly 1 claimant wins and every loser holds no phantom claim"},
	{"hazard": "duplicated input consumption",
		"ruling": "repaired",
		"rule": "only the recorded holder may consume a claimed input, consumption is recorded exactly once, and a second consumption of the same input is refused"},
	{"hazard": "winner changing under worker-list permutation",
		"ruling": "repaired",
		"rule": "the winner is chosen by the printed key of eligibility, claim priority class, then lowest stable claimant id, never by worker, job or item scan order"},
]

# winner: eligible, mood, system, none or impossible.
# loser: none, rescan_next_tick, ineligible_never,
# idle_unassigned or impossible.
const RULES := {
	"job": {
		"one_eligible_idle": ["eligible", "none",
			"the 1 eligible idle worker wins the job",
			"once a job is created an idle dwarf with that labour enabled is assigned it"],
		"two_eligible_idle": ["eligible", "rescan_next_tick",
			"exactly 1 of the 2 eligible idle workers wins by the printed key; the loser re-scans next tick holding nothing",
			"no genuine record pins a same-tick winner; interim only"],
		"many_eligible_idle": ["eligible", "rescan_next_tick",
			"exactly 1 eligible idle worker wins by the printed key; every other claimant re-scans next tick holding nothing",
			"no genuine record pins a same-tick winner; interim only"],
		"eligible_plus_ineligible": ["eligible", "ineligible_never",
			"the eligible worker wins; a worker without the labour never wins, even with the lower stable id",
			"a dwarf completely refuses labours not assigned to them"],
		"eligible_plus_busy": ["impossible", "impossible",
			"a busy worker does not scan for a new job in the same tick, so this simultaneous set cannot occur",
			"idle dwarves are assigned created jobs; interim only"],
		"eligible_plus_mood": ["impossible", "impossible",
			"a mood does not claim an ordinary job; the moody dwarf stops their current work instead",
			"a strange mood claims a workshop, not an ordinary job"],
		"system_creation_plus_worker": ["impossible", "impossible",
			"system creation makes the job and a worker then claims it; creation is not a competing claimant for its own job",
			"jobs are created by designations, zones, workshop tasks and manager orders"],
		"no_eligible_claimant": ["none", "idle_unassigned",
			"no winner and no competing claim; the job stays unclaimed and shown inactive until an eligible worker scans",
			"unworked jobs show as inactive on the jobs list"],
	},
	"input_item": {
		"one_eligible_idle": ["eligible", "none",
			"the 1 eligible claimant job wins the input item",
			"an item tasked for a job cannot be used by another job"],
		"two_eligible_idle": ["eligible", "rescan_next_tick",
			"exactly 1 claimant job wins the item by the printed key; the loser re-scans for another input next tick and consumes nothing",
			"no genuine record pins a same-tick winner; interim only"],
		"many_eligible_idle": ["eligible", "rescan_next_tick",
			"exactly 1 claimant job wins the item by the printed key; every loser re-scans next tick and consumes nothing",
			"no genuine record pins a same-tick winner; interim only"],
		"eligible_plus_ineligible": ["eligible", "ineligible_never",
			"the eligible claimant wins; a forbidden or otherwise ineligible claim never wins the item",
			"a forbidden item is never handled"],
		"eligible_plus_busy": ["eligible", "rescan_next_tick",
			"a worker already busy on its own job may claim that job input; exactly 1 claimant wins and the loser re-scans next tick",
			"a workshop worker gathers the raw materials the job needs"],
		"eligible_plus_mood": ["mood", "rescan_next_tick",
			"the mood gathering claim wins the item ahead of an ordinary job claim; the ordinary loser re-scans next tick",
			"a moody dwarf collects the materials for the artifact; priority is interim only"],
		"system_creation_plus_worker": ["system", "rescan_next_tick",
			"the creating job tasks the item at creation, before any worker picks it up; a later worker claim on the same item loses and re-scans",
			"as soon as a hauling job is created its container is marked and its contents unavailable"],
		"no_eligible_claimant": ["none", "idle_unassigned",
			"no winner and no competing claim; the item stays untasked and available to a later lawful claim",
			"an untasked item is available; a tasked item is not"],
	},
	"workshop": {
		"one_eligible_idle": ["eligible", "none",
			"the 1 eligible idle worker wins the workshop for the job",
			"a workshop profile restricts which dwarves may use the workshop"],
		"two_eligible_idle": ["eligible", "rescan_next_tick",
			"exactly 1 of the 2 eligible idle workers wins the workshop by the printed key; the loser re-scans next tick",
			"no genuine record pins a same-tick winner; interim only"],
		"many_eligible_idle": ["eligible", "rescan_next_tick",
			"exactly 1 eligible idle worker wins the workshop by the printed key; every loser re-scans next tick",
			"no genuine record pins a same-tick winner; interim only"],
		"eligible_plus_ineligible": ["eligible", "ineligible_never",
			"the profile-permitted worker wins; a worker outside the profile or skill range never wins, even with the lower stable id",
			"the permitted workers tab restricts who can use a workshop and the skill range"],
		"eligible_plus_busy": ["impossible", "impossible",
			"a worker busy elsewhere does not scan to claim this workshop in the same tick, so this simultaneous set cannot occur",
			"idle dwarves are assigned created jobs; interim only"],
		"eligible_plus_mood": ["mood", "rescan_next_tick",
			"the mood claim wins the workshop ahead of an ordinary claim and outside the profile; the ordinary loser re-scans next tick",
			"a moody dwarf claims a workshop, kicks out its user, and may claim outside the profile"],
		"system_creation_plus_worker": ["system", "rescan_next_tick",
			"a manager order tasks the workshop queue first; a competing ordinary claim in the same tick loses and re-scans, and no second holder is created",
			"general manager orders are tasked to suitable workshops; timing is interim only"],
		"no_eligible_claimant": ["none", "idle_unassigned",
			"no winner and no competing claim; the workshop stays idle and its profile persists unchanged",
			"workshop profiles persist even if the manager is killed"],
	},
}

var holders: Dictionary = {}
var versions: Dictionary = {}
var consumed: Dictionary = {}
var losers: Array = []
var settled_claims: Dictionary = {}
var tick := 0


static func census() -> Dictionary:
	var impossible := 0
	for c in CLAIM_CLASSES:
		for s in CLAIMANT_SETS:
			if str(RULES[c][s][0]) == "impossible":
				impossible += 1
	return {
		"claim_classes": CLAIM_CLASSES.size(),
		"claimant_sets": CLAIMANT_SETS.size(),
		"rows": CLAIM_CLASSES.size() * CLAIMANT_SETS.size(),
		"impossible_rows": impossible,
		"hazards": HAZARDS.size(),
		"surfaces": SURFACES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size(),
		"host_owner": HOST_OWNER,
		"template_owner": TEMPLATE_OWNER,
		"rescan_delay_ticks": RESCAN_DELAY_TICKS,
		"generic_form": false,
	}


static func row(claim_class: String,
		claimant_set: String) -> Dictionary:
	if claim_class not in CLAIM_CLASSES \
			or claimant_set not in CLAIMANT_SETS:
		return {}
	var r: Array = RULES[claim_class][claimant_set]
	var winner := str(r[0])
	var loser := str(r[1])
	var queue := "loser re-scan queue enqueued at the claim tick, executes 1 tick later, at most 1 re-scan per claimant per tick"
	var rescan := "next tick, exactly 1 tick after the claim tick"
	if loser == "none":
		queue = "no queue: there is no loser"
		rescan = "none: there is no loser"
	elif loser == "ineligible_never":
		queue = "no queue for the ineligible claimant, who is never enqueued for this claim"
		rescan = "never for this claim while ineligible"
	elif loser == "idle_unassigned":
		queue = "no queue: there is no competing claim"
		rescan = "when an eligible claimant next scans"
	elif loser == "impossible":
		queue = "impossible, printed never omitted"
		rescan = "impossible, printed never omitted"
	return {
		"claim_class": claim_class,
		"claimant_set": claimant_set,
		"operation_and_host": "initial claim of a " + claim_class + " under host Prompt 18, cited never restated",
		"actors": "idle eligible workers, ineligible and busy workers, mood claimant and system job creation as the row names; blocked arbitration 18.11 and claim stealing 18.14 act only after this claim settles",
		"processing_order_key": "claim phase of the tick, then eligibility, then claim priority class, then lowest stable claimant id citing Prompt 14.5; no random draw, so Prompt 70.30 is cited and unused",
		"read_basis": "scan reads a tick-start snapshot; the claim commit compare-and-sets against the live holder and version inside the same indivisible unit",
		"atomic_unit": "compare-and-set of holder and version for 1 claim target is indivisible; no half-claimed state is observable, pausable, savable or exportable",
		"observable_intermediate": "no observable intermediate state",
		"winner": winner,
		"winner_rule": str(r[2]),
		"loser_fate": loser,
		"rescan_tick": rescan,
		"deferred_queue": queue,
		"phantom_exclusion": "a loser holds no claim, no input and no workshop, and is shown idle or re-scanning, never as a holder",
		"exactly_once": "a claim id settles exactly once across pause, save, load and activation; replaying it returns the settled result and never creates a second holder",
		"permutation_invariance": "permuting worker list order, job list order or item scan order leaves the winner and every loser fate identical; the printed key, not scan order, decides",
		"surface": "the jobs list and claim marker name the 1 winner; losers are shown idle or re-scanning; a later stolen claim carries a stolen marker distinct from an initial claim",
		"genuine_anchor": str(r[3]),
		"host_cited": HOST_OWNER,
		"template_cited": TEMPLATE_OWNER,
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
	for c in CLAIM_CLASSES:
		legs.append({
			"leg": c + "_same_tick_competition_staged",
			"fixture_cited": "6.14",
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"outside_data_save": true,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"two claimants never hold one target",
				"a loser never holds a phantom claim",
				"a claimed input is never consumed twice",
				"permuted scan order never changes the winner",
				"an ineligible claimant never wins",
				"pause and save inside the claim unit never split it",
				"a replayed claim id never creates a second holder",
				"stealing never creates a second holder in the claim tick",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if CLAIM_CLASSES.size() != 3 or CLAIMANT_SETS.size() != 8:
		errs.append("census size")
	var impossible := 0
	for c in CLAIM_CLASSES:
		for s in CLAIMANT_SETS:
			var pair := row(c, s)
			if pair.is_empty():
				errs.append("missing row " + c + "/" + s)
				continue
			if str(pair["winner"]) == "impossible":
				impossible += 1
			for field in ["operation_and_host", "actors",
					"processing_order_key", "read_basis",
					"atomic_unit", "observable_intermediate",
					"winner_rule", "loser_fate", "rescan_tick",
					"deferred_queue", "phantom_exclusion",
					"exactly_once", "permutation_invariance",
					"surface", "genuine_anchor"]:
				if str(pair.get(field, "")).is_empty():
					errs.append("empty " + field + " " + c + "/" + s)
			if not bool(pair["interim"]):
				errs.append("unlabelled " + c + "/" + s)
	if impossible != 4:
		errs.append("impossible count %d" % impossible)
	if str(row("job", "two_eligible_idle")["winner"]) != "eligible" \
			or str(row("job", "eligible_plus_mood")["winner"]) != "impossible" \
			or str(row("input_item", "system_creation_plus_worker")["winner"]) != "system" \
			or str(row("input_item", "eligible_plus_mood")["winner"]) != "mood" \
			or str(row("workshop", "eligible_plus_mood")["winner"]) != "mood" \
			or str(row("workshop", "eligible_plus_ineligible")["loser_fate"]) != "ineligible_never" \
			or str(row("job", "no_eligible_claimant")["winner"]) != "none":
		errs.append("pinned rows")
	if not row("unknown", "two_eligible_idle").is_empty() \
			or not row("job", "unknown").is_empty():
		errs.append("unknown row not empty")
	if hazard_rows().size() != 3:
		errs.append("hazards")
	return errs


# Engine: compare-and-set claim store. A scan snapshot
# carries the version seen; the commit succeeds only
# against that version with no holder, exactly once
# per claim id, in printed-key order regardless of
# the order claims are presented in.
func _key(claim_class: String, target_id: String) -> String:
	return claim_class + ":" + target_id


func scan(claim_class: String, target_id: String) -> Dictionary:
	var k := _key(claim_class, target_id)
	return {"claim_class": claim_class, "target_id": target_id,
		"expected_version": int(versions.get(k, 0)),
		"holder": str(holders.get(k, "")), "tick": tick}


func _priority(claim: Dictionary) -> int:
	# Lower wins: system creation and mood claims are
	# the rowed priority classes, ordinary claims last.
	var kind := str(claim.get("kind", "ordinary"))
	if kind in ["system", "mood"]:
		return 0
	return 1


func claim_tick(at_tick: int, claims: Array) -> Dictionary:
	tick = at_tick
	var ordered := claims.duplicate()
	ordered.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var ea := 0 if bool(a.get("eligible", true)) else 1
		var eb := 0 if bool(b.get("eligible", true)) else 1
		if ea != eb:
			return ea < eb
		if _priority(a) != _priority(b):
			return _priority(a) < _priority(b)
		return str(a.get("claimant_id", "")) \
			< str(b.get("claimant_id", "")))
	var results: Array = []
	for claim in ordered:
		results.append(_settle(claim))
	return {"standing": "claim_tick_settled", "tick": tick,
		"results": results}


func _settle(claim: Dictionary) -> Dictionary:
	var claim_id := str(claim.get("claim_id", ""))
	if settled_claims.has(claim_id):
		var prior: Dictionary = \
			(settled_claims[claim_id] as Dictionary).duplicate()
		prior["replayed"] = true
		return prior
	var claim_class := str(claim.get("claim_class", ""))
	var target_id := str(claim.get("target_id", ""))
	var claimant := str(claim.get("claimant_id", ""))
	var k := _key(claim_class, target_id)
	var result: Dictionary
	if claim_class not in CLAIM_CLASSES or claimant.is_empty():
		result = {"standing": "rejected_unknown",
			"claimant_id": claimant}
	elif not bool(claim.get("eligible", true)):
		result = {"standing": "loser_ineligible_never",
			"claimant_id": claimant, "target_id": target_id,
			"phantom_claim": false}
	elif holders.has(k):
		result = {"standing": "loser_rescan_next_tick",
			"claimant_id": claimant, "target_id": target_id,
			"holder": str(holders[k]),
			"rescan_tick": tick + RESCAN_DELAY_TICKS,
			"phantom_claim": false}
		losers.append({"claimant_id": claimant,
			"claim_class": claim_class, "target_id": target_id,
			"rescan_tick": tick + RESCAN_DELAY_TICKS})
	elif int(claim.get("expected_version", 0)) \
			!= int(versions.get(k, 0)):
		result = {"standing": "loser_stale_snapshot_rescan",
			"claimant_id": claimant, "target_id": target_id,
			"rescan_tick": tick + RESCAN_DELAY_TICKS,
			"phantom_claim": false}
		losers.append({"claimant_id": claimant,
			"claim_class": claim_class, "target_id": target_id,
			"rescan_tick": tick + RESCAN_DELAY_TICKS})
	else:
		holders[k] = claimant
		versions[k] = int(versions.get(k, 0)) + 1
		result = {"standing": "winner_holds",
			"claimant_id": claimant, "target_id": target_id,
			"claim_class": claim_class,
			"marker": "initial_claim",
			"version": int(versions[k])}
	if not claim_id.is_empty():
		settled_claims[claim_id] = result.duplicate()
	return result


func holder_of(claim_class: String, target_id: String) -> String:
	return str(holders.get(_key(claim_class, target_id), ""))


func consume_input(target_id: String,
		claimant: String) -> Dictionary:
	var k := _key("input_item", target_id)
	if str(holders.get(k, "")) != claimant:
		return {"standing": "rejected_not_holder",
			"target_id": target_id,
			"reason": "only the recorded holder may consume a claimed input"}
	if consumed.has(k):
		return {"standing": "rejected_already_consumed",
			"target_id": target_id,
			"reason": "a claimed input is consumed exactly once, never duplicated"}
	consumed[k] = claimant
	return {"standing": "consumed_exactly_once",
		"target_id": target_id, "claimant_id": claimant}


func attempt_steal(at_tick: int, claim_class: String,
		target_id: String, claimant: String) -> Dictionary:
	# Stealing and blocked arbitration act only after
	# the initial claim settles, under their owners.
	if at_tick <= tick:
		return {"standing": "rejected_same_tick_steal",
			"claimant_id": claimant, "target_id": target_id,
			"holder": holder_of(claim_class, target_id),
			"reason": "no second holder is created during the claim tick"}
	return {"standing": "delegated_after_settle",
		"claimant_id": claimant, "target_id": target_id,
		"holder": holder_of(claim_class, target_id),
		"delegated_to": ["18.11", "18.14"],
		"marker": "stolen_claim"}


func due_rescans(at_tick: int) -> Array:
	var due: Array = []
	for entry in losers:
		if int(entry["rescan_tick"]) <= at_tick:
			due.append((entry as Dictionary).duplicate())
	return due


func save_state() -> Dictionary:
	return {"holders": holders.duplicate(true),
		"versions": versions.duplicate(true),
		"consumed": consumed.duplicate(true),
		"losers": losers.duplicate(true),
		"settled_claims": settled_claims.duplicate(true),
		"tick": tick}


func load_state(state: Dictionary) -> void:
	holders = (state.get("holders", {}) as Dictionary).duplicate(true)
	versions = (state.get("versions", {}) as Dictionary).duplicate(true)
	consumed = (state.get("consumed", {}) as Dictionary).duplicate(true)
	losers = (state.get("losers", []) as Array).duplicate(true)
	settled_claims = (state.get(
		"settled_claims", {}) as Dictionary).duplicate(true)
	tick = int(state.get("tick", 0))
