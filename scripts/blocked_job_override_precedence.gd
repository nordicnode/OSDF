class_name BlockedJobOverridePrecedence
extends RefCounted

## Prompt 18.17 sole owner: how long a player override of
## a blocked job binds the system afterwards, and against
## which later events. Host Prompt 18.11 (blocked-job
## arbitration among wait, abandon, steal and player
## override per state) is cited and delegated to, never
## restated; who may issue an override stays with the
## agency leg, cited only. Precedence fields cite the
## Prompt 70.27 template (claimant classes, rank and
## composition, exemption scope and duration, stacking
## ceiling, lawful tie-break citing Prompt 14.5, loser
## fate, evaluation order, feedback surface); no rival
## rank vocabulary is minted. Parallel registers 140.15
## and 444.12 are cited by label only.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): a non-active job is Inactive or Suspended, a
## suspended job having been put on hold because
## something prevented a dwarf doing it, such as being
## interrupted by a creature, or because the player
## suspended it, and the jobs list offers suspend,
## cancel and remove-worker keys. Job cancellation is
## announced with a stated reason, followed by a
## suspension notice for furniture placement or building
## a construction, and dwarves spooked by hostile
## creatures cancel their jobs. A civilian alert confines
## civilians to a burrow: dwarves outside immediately
## cancel their current task and retreat, and they will
## not leave the burrow for food or drink. Dropoff
## inaccessible occurs when the path to a stockpile is
## suddenly blocked, for instance by locking all doors,
## and repeats when a hauling job is forbidden by the
## assigned burrow. Path through water 4/7 or deeper, or
## magma 1/7 or deeper, cancels the task as dangerous
## terrain. Hunger at 65000 and thirst at 35000 cancel
## the current job to eat or drink, though dwarves forgo
## food, drink and sleep for a while to finish tasks.
## Workshop profiles restrict permitted workers and
## minimum and maximum skill, persist even if the manager
## is killed, and a strange mood can claim a workshop
## even outside the profile criteria. A forbidden item
## is never handled (Prompt 18.16, cited).
##
## PARTIAL: no staged genuine 0.47.05 record pins whether
## an override exempts a job from re-blocking by the same
## cause, for how long, or against later abandon or steal,
## so every row below is interim, project-chosen and
## non-classic behind the 1 open row
## VERIFY-35.12-precedence. Owner not yet wired into the
## live fortress loop. No FULL claim.

const Host = preload("res://scripts/blocked_job_arbitration.gd")
const PROMPT_OWNER := "18.17"
const HOST_OWNER := "18.11"
const TEMPLATE_OWNER := "70.27"
const TIE_BREAK_OWNER := "14.5"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-35.12-precedence"
const VRF_IDS: Array[String] = [VRF_ID]

const CAUSES: Array[String] = [
	"material_forbidden", "material_unreachable",
	"no_path", "worker_ineligible",
	"dangerous_terrain", "hostile_interruption",
	"burrow_forbidden_area", "worker_need",
]
const EVENTS: Array[String] = [
	"same_cause_recurs", "different_cause_arises",
	"autonomous_abandon", "autonomous_steal",
	"player_cancellation", "job_completion",
]
# safety: no override may defeat the cause while it
# lives. scope is this_attempt, this_job or
# this_cause_fortress_wide. duration_ticks bounds every
# non-safety exemption; 0 only on safety rows, where no
# override exists to bound.
const CAUSE_RULES := {
	"material_forbidden": {
		"safety": false, "scope": "this_cause_fortress_wide",
		"duration_ticks": 33600,
		"expiry": "expires after 33600 ticks or when the player re-forbids the material, whichever first; jobs created after the override are covered while it lives",
		"anchor": "a forbidden item is never handled; forbidding a hauled item makes the hauler drop it and clears hauling jobs (Prompt 18.16, cited)",
		"feedback": "override marker with scope and remaining ticks wherever the blocked state is shown",
		"loser_fate": "queued_with_reason",
	},
	"material_unreachable": {
		"safety": false, "scope": "this_attempt",
		"duration_ticks": 600,
		"expiry": "expires after 600 ticks or when this attempt ends, whichever first",
		"anchor": "dropoff inaccessible repeats when a hauling job is forbidden by the assigned burrow, spamming cancellations until the dwarf leaves the burrow or the item is forbidden",
		"feedback": "override marker with scope and remaining ticks wherever the blocked state is shown",
		"loser_fate": "queued_with_reason",
	},
	"no_path": {
		"safety": false, "scope": "this_attempt",
		"duration_ticks": 600,
		"expiry": "expires after 600 ticks or when this attempt ends, whichever first",
		"anchor": "dropoff inaccessible occurs when the path between dwarf and stockpile is suddenly blocked, for instance by locking all the doors",
		"feedback": "override marker with scope and remaining ticks wherever the blocked state is shown",
		"loser_fate": "queued_with_reason",
	},
	"worker_ineligible": {
		"safety": false, "scope": "this_job",
		"duration_ticks": 1200,
		"expiry": "expires after 1200 ticks, when the job completes or cancels, whichever first",
		"anchor": "workshop profiles restrict permitted workers and minimum and maximum skill and persist even if the manager is killed; a strange mood claims a workshop outside the profile",
		"feedback": "override marker with scope and remaining ticks wherever the blocked state is shown",
		"loser_fate": "queued_with_reason",
	},
	"dangerous_terrain": {
		"safety": true, "scope": "none_safety",
		"duration_ticks": 0,
		"expiry": "no override exists; the block ends only when the terrain is safe again",
		"anchor": "dwarves cancel their task confronted with water 4/7 or deeper, and magma needs only 1/7 across the path",
		"feedback": "safety block named with its cause; override refused with reason, never silently",
		"loser_fate": "cancelled_with_reason",
	},
	"hostile_interruption": {
		"safety": true, "scope": "none_safety",
		"duration_ticks": 0,
		"expiry": "no override exists; the block ends only when the hostile is gone",
		"anchor": "dwarves spooked by hostile creatures cancel their jobs; a job suspended because a creature interrupted the dwarf stays suspended until unsuspended",
		"feedback": "safety block named with its cause; override refused with reason, never silently",
		"loser_fate": "cancelled_with_reason",
	},
	"burrow_forbidden_area": {
		"safety": true, "scope": "none_safety",
		"duration_ticks": 0,
		"expiry": "no override exists while the alert lives; the block ends when the player lifts the alert",
		"anchor": "a civilian alert confines civilians to a burrow, dwarves outside immediately cancel their task and retreat, and they will not leave for food or drink",
		"feedback": "safety block named with its cause; override refused with reason, never silently",
		"loser_fate": "cancelled_with_reason",
	},
	"worker_need": {
		"safety": true, "scope": "none_safety",
		"duration_ticks": 0,
		"expiry": "no override exists; the block ends when the need is met",
		"anchor": "hunger at 65000 and thirst at 35000 cancel the current job to eat or drink, though dwarves forgo needs for a while to finish tasks",
		"feedback": "safety block named with its cause; override refused with reason, never silently",
		"loser_fate": "released_with_reason",
	},
}
const HAZARDS := [
	{"hazard": "an override expiring silently with instant re-block",
		"ruling": "repaired",
		"rule": "expiry takes effect at its printed tick with printed re-block feedback naming cause, scope and job; never silently and never retroactively"},
	{"hazard": "an override permanently defeating a safety cause",
		"ruling": "repaired",
		"rule": "dangerous terrain, hostile interruption, burrow alert and worker need are safety causes no override may defeat; issuing one is refused with reason, and every non-safety exemption is bounded by its row"},
	{"hazard": "autonomous abandon defeating a live override",
		"ruling": "repaired",
		"rule": "a live override is evaluated before autonomous arbitration every tick it lives; abandon and steal are refused with reason until it lapses, is cancelled by the player, or the job completes"},
]
const SURFACES: Array[String] = [
	"job_list_state", "override_marker_scope_duration",
	"reblock_feedback", "loser_feedback",
]
const STACKING_CEILING := 1

var overrides: Dictionary = {}
var next_id := 1
var tick := 0


static func census() -> Dictionary:
	return {
		"causes": CAUSES.size(),
		"events": EVENTS.size(),
		"rows": CAUSES.size() * EVENTS.size(),
		"hazards": HAZARDS.size(),
		"surfaces": SURFACES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size(),
		"host_owner": HOST_OWNER,
		"template_owner": TEMPLATE_OWNER,
		"tie_break_owner": TIE_BREAK_OWNER,
		"safety_causes": 4,
		"overridable_causes": 4,
		"stacking_ceiling": STACKING_CEILING,
		"generic_form": false,
	}


static func outcome_of(cause: String, event: String) -> String:
	if not CAUSE_RULES.has(cause) or event not in EVENTS:
		return ""
	var safety := bool(CAUSE_RULES[cause]["safety"])
	match event:
		"same_cause_recurs":
			return "safety_cause_wins_reblocked" if safety \
				else "override_wins_no_reblock"
		"different_cause_arises":
			return "new_cause_not_exempt"
		"autonomous_abandon":
			return "abandon_proceeds_no_live_override" if safety \
				else "override_wins_abandon_refused"
		"autonomous_steal":
			return "steal_evaluated_by_host" if safety \
				else "override_wins_steal_refused"
		"player_cancellation":
			return "player_cancellation_wins"
		"job_completion":
			return "impossible" if safety \
				else "override_consumed_job_done"
	return ""


static func row(cause: String, event: String) -> Dictionary:
	if not CAUSE_RULES.has(cause) or event not in EVENTS:
		return {}
	var r: Dictionary = CAUSE_RULES[cause]
	var outcome := outcome_of(cause, event)
	var fate := str(r["loser_fate"])
	if outcome == "impossible":
		fate = "impossible_printed_never_omitted"
	elif outcome == "player_cancellation_wins":
		fate = "job_cancelled_override_ended"
	elif outcome == "override_consumed_job_done":
		fate = "job_done_override_consumed"
	elif outcome.begins_with("override_wins"):
		fate = "challenger_refused_with_reason"
	return {
		"cause": cause, "event": event, "outcome": outcome,
		"safety": bool(r["safety"]),
		"exemption_scope": str(r["scope"]),
		"duration_ticks": int(r["duration_ticks"]),
		"duration": str(r["expiry"]),
		"rank_composition": "live override evaluated before autonomous arbitration; safety cause and later player cancellation outrank it; a different cause is never exempt",
		"stacking_ceiling": STACKING_CEILING,
		"tie_break": "cited from Prompt 14.5: stable job id order, never iteration or arrival order",
		"loser_fate": fate,
		"evaluation_order": "override checked before autonomous arbitration in every tick it remains live, including the tick it is issued; expiry at its printed tick re-blocks with feedback from that tick",
		"feedback_surface": str(r["feedback"]),
		"reblock_feedback": "job list and announcement name the cause, the lapsed scope and the job; an overridden job is never shown ordinarily blocked and a re-blocked job is never shown still overridden",
		"genuine_anchor": str(r["anchor"]),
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
	for cause in CAUSES:
		legs.append({
			"leg": cause + "_override_challenged",
			"fixture_cited": "6.14",
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"outside_data_save": true,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"an override never expires silently into instant re-block",
				"an override never defeats a safety cause",
				"autonomous abandon never defeats a live override",
				"autonomous steal never defeats a live override",
				"an override never extends to a cause its row does not name",
				"stacking past 1 live override per job and cause has no effect",
				"override state is never invisible where blocked state is shown",
				"a re-blocked job is never shown as still overridden",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if CAUSES.size() != 8 or EVENTS.size() != 6:
		errs.append("census size")
	var safety := 0
	var scopes: Array = []
	for cause in CAUSES:
		var r: Dictionary = CAUSE_RULES[cause]
		if bool(r["safety"]):
			safety += 1
			if int(r["duration_ticks"]) != 0:
				errs.append("safety duration " + cause)
		else:
			if int(r["duration_ticks"]) <= 0:
				errs.append("unbounded exemption " + cause)
			if str(r["scope"]) not in scopes:
				scopes.append(str(r["scope"]))
		for event in EVENTS:
			var pair := row(cause, event)
			if pair.is_empty():
				errs.append("missing row " + cause + "/" + event)
				continue
			for field in ["outcome", "exemption_scope",
					"duration", "rank_composition", "tie_break",
					"loser_fate", "evaluation_order",
					"feedback_surface", "reblock_feedback",
					"genuine_anchor"]:
				if str(pair.get(field, "")).is_empty():
					errs.append("empty " + field + " " + cause + "/" + event)
			if not bool(pair["interim"]):
				errs.append("unlabelled " + cause + "/" + event)
	if safety != 4:
		errs.append("safety count")
	for scope in ["this_attempt", "this_job",
			"this_cause_fortress_wide"]:
		if scope not in scopes:
			errs.append("missing scope " + scope)
	if outcome_of("no_path", "same_cause_recurs") != "override_wins_no_reblock" \
			or outcome_of("dangerous_terrain", "same_cause_recurs") != "safety_cause_wins_reblocked" \
			or outcome_of("no_path", "autonomous_abandon") != "override_wins_abandon_refused" \
			or outcome_of("no_path", "player_cancellation") != "player_cancellation_wins" \
			or outcome_of("worker_need", "job_completion") != "impossible":
		errs.append("pinned outcomes")
	if not row("unknown", "same_cause_recurs").is_empty() \
			or not row("no_path", "unknown").is_empty():
		errs.append("unknown row not empty")
	if hazard_rows().size() != 3:
		errs.append("hazards")
	return errs


# Engine: an override binds its job (or, fortress-wide,
# its cause) until its printed expiry tick. A second
# override on the same job and cause refreshes the
# expiry and never stacks. Safety causes refuse.
func issue(job_id: String, cause: String) -> Dictionary:
	if not CAUSE_RULES.has(cause):
		return {"standing": "rejected_unknown_cause"}
	if bool(CAUSE_RULES[cause]["safety"]):
		return {"standing": "rejected_safety_cause",
			"reason": cause + " is a safety cause no override may defeat"}
	for id in overrides:
		var o: Dictionary = overrides[id]
		if str(o["job_id"]) == job_id and str(o["cause"]) == cause \
				and str(o["state"]) == "live":
			o["expires_tick"] = tick + int(CAUSE_RULES[cause]["duration_ticks"])
			o["refreshes"] = int(o["refreshes"]) + 1
			return {"standing": "refreshed_not_stacked",
				"id": int(o["id"]),
				"expires_tick": int(o["expires_tick"])}
	var rec := {
		"id": next_id, "job_id": job_id, "cause": cause,
		"scope": str(CAUSE_RULES[cause]["scope"]),
		"state": "live", "issued_tick": tick,
		"expires_tick": tick + int(CAUSE_RULES[cause]["duration_ticks"]),
		"refreshes": 0, "fate": "", "reason": "",
	}
	overrides[next_id] = rec
	next_id += 1
	return {"standing": "issued", "id": int(rec["id"]),
		"scope": str(rec["scope"]),
		"expires_tick": int(rec["expires_tick"])}


func _live_for(job_id: String, cause: String) -> Dictionary:
	for id in overrides:
		var o: Dictionary = overrides[id]
		if str(o["state"]) != "live" or str(o["cause"]) != cause:
			continue
		if str(o["job_id"]) == job_id \
				or str(o["scope"]) == "this_cause_fortress_wide":
			return o
	return {}


func challenge(job_id: String, cause: String,
		event: String) -> Dictionary:
	if not CAUSE_RULES.has(cause) or event not in EVENTS:
		return {"standing": "rejected_unknown"}
	if event == "player_cancellation":
		var o := _live_for(job_id, cause)
		if not o.is_empty() and str(o["job_id"]) == job_id:
			o["state"] = "ended"
			o["fate"] = "job_cancelled_override_ended"
			o["reason"] = "later player cancellation supersedes the override"
		return {"standing": "player_cancellation_wins",
			"job_id": job_id}
	if bool(CAUSE_RULES[cause]["safety"]):
		return {"standing": outcome_of(cause, event),
			"job_id": job_id,
			"reason": cause + " is a safety cause; no live override exists"}
	var live := _live_for(job_id, cause)
	if live.is_empty():
		return {"standing": "no_live_override_reblocked",
			"job_id": job_id,
			"reason": "no live override for " + cause
				+ "; re-block feedback names cause and job"}
	if event == "job_completion":
		if str(live["job_id"]) == job_id:
			live["state"] = "ended"
			live["fate"] = "job_done_override_consumed"
			live["reason"] = "job completed inside the override"
		return {"standing": "override_consumed_job_done",
			"job_id": job_id}
	return {"standing": outcome_of(cause, event),
		"job_id": job_id, "override_id": int(live["id"]),
		"scope": str(live["scope"]),
		"remaining_ticks": int(live["expires_tick"]) - tick}


func advance(to_tick: int) -> Dictionary:
	tick = to_tick
	var expired: Array = []
	for id in overrides:
		var o: Dictionary = overrides[id]
		if str(o["state"]) == "live" \
				and tick >= int(o["expires_tick"]):
			o["state"] = "expired"
			o["fate"] = "reblocked_with_feedback"
			o["reason"] = "override for " + str(o["cause"]) \
				+ " (" + str(o["scope"]) + ") on job " \
				+ str(o["job_id"]) + " lapsed at tick " \
				+ str(int(o["expires_tick"])) \
				+ "; job re-blocked, player told where the blocked state is shown"
			expired.append({"id": int(o["id"]),
				"feedback": str(o["reason"])})
	return {"standing": "advanced", "tick": tick,
		"expired": expired}


func override_state(id: int) -> Dictionary:
	if not overrides.has(id):
		return {}
	return (overrides[id] as Dictionary).duplicate()


func observe(job_id: String) -> Dictionary:
	# Observation alone never changes any override.
	var out: Array = []
	for id in overrides:
		var o: Dictionary = overrides[id]
		if str(o["job_id"]) == job_id:
			out.append(str(o["cause"]) + ":" + str(o["state"]))
	out.sort()
	return {"job_id": job_id, "overrides": out}


func save_state() -> Dictionary:
	return {"overrides": overrides.duplicate(true),
		"next_id": next_id, "tick": tick}


func load_state(state: Dictionary) -> void:
	overrides = {}
	var saved: Dictionary = state.get("overrides", {})
	for k in saved:
		overrides[int(k)] = (saved[k] as Dictionary).duplicate(true)
	next_id = int(state.get("next_id", 1))
	tick = int(state.get("tick", 0))
