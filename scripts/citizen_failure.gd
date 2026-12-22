class_name CitizenFailure
extends RefCounted

## Prompt 17.24 sole owner: citizen failure forms --
## unmet-need degradation, migration/death cleanup and
## recovery. Prompt 17.23 owns the host surface and is
## cited, restated none and not edited; neighbours 17.22
## and 17.23 are cited and not re-audited; failure
## records cite the single Prompt 70.42 template and
## never redefine it; subordinate registers 140.27 and
## 444.24 are cited by label only.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Personality need -- needs unmet for long
## enough cause stress, become bad thoughts and
## increasingly damage focus, while well-satisfied
## needs improve focus; focus is separate from mood, a
## distracted dwarf takes longer to do everything
## poorly, and a badly distracted dwarf can take an
## effective skill penalty of up to 50 percent. Need
## fulfilment descriptors run unfettered 300 to 400,
## level-headed 200 to 299, untroubled 100 to 199, not
## distracted 99 to -999, unfocused -1000 to -9999,
## distracted -10000 to -99999 and badly distracted
## -100000 and below; satisfying a need refreshes its
## value to maximum 400 regardless of the previous
## value, gives a good thought and decreases stress.
## Stress and breakdown -- excessive stress leads to
## temporary emotional breakdowns, tantrum, depression
## or obliviousness by personality, each cancelling
## the current job until composure returns; repeated
## breakdown under accumulating stress can end in
## insanity. Insanity -- permanent, 4 forms melancholy,
## stark raving mad, berserk and catatonic; the insane
## are unable to sleep, eat, drink, follow orders or
## perform any job, stark raving mad strips and drops
## items one by one and wanders babbling until death
## by dehydration or starvation, berserk attacks friend
## and foe and becomes an enemy to the civilization,
## and melancholy slows movement and seeks death.
## Immigration -- migrants arrive in seasonal groups
## with a notification, spawn at the map edge and march
## to the nearest meeting hall, often with children,
## pets and livestock, and may bring equipment matching
## their skills. Tomb and ghost -- a dwarf assigned a
## tomb retains all possessions at death and others
## place them in the tomb, otherwise possessions are
## inherited by the spouse if one exists or become
## unowned; dead dwarves not properly buried or
## memorialized may return as ghosts, dismissed by
## burying the remains or building an engraved slab.
##
## PARTIAL: the atomicity unit of arrival, which
## sub-effects persist when arrival or cleanup fails
## partway, rollback versus forward-repair, retry
## bounds, degraded bounds and duration, chronic-need
## surfacing timing, corruption detection point, every
## silent swallow, and what recovers immediately,
## gradually or never are not staged in genuine
## 0.47.05, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-47.23-17-24-failure. The genuine-pinned need
## descriptors and refresh to 400, focus damage up to
## 50 percent, temporary breakdown cancelling the job,
## permanent insanity in its 4 forms with no sleep,
## eat, drink, orders or job, seasonal group arrival
## with notification, tomb retention versus spouse
## inheritance versus unowned possessions, and ghost
## risk without burial or memorial are kept faithful
## and never silently repaired. Owner not yet wired
## live into the fortress loop; no FULL claim, FULL
## remains 0.

const PROMPT_OWNER := "17.24"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-47.23-17-24-failure"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.42"
const HOST_CITED := "17.23"
const NEIGHBOURS_CITED: Array[String] = ["17.22", "17.23"]
const REGISTERS_CITED: Array[String] = ["140.27", "444.24"]

const SURFACES: Array[String] = [
	"needs_mood", "migration_arrival_departure",
	"death_cleanup", "squad_burrow_membership",
]
const FAILURE_FORMS: Array[String] = [
	"partial_failure", "atomicity_unit",
	"rollback_forward_repair", "retry_idempotence",
	"degraded_operation", "corruption_detection",
	"error_surfacing_silent_swallow", "recovery_invariant",
]
const FAILURE_POINTS: Array[String] = ["before", "during", "after"]
## Possible rows, printed; every other surface by form
## pair prints as impossible, never omitted. Need decay
## is continuous, so it has no atomicity unit; a dead
## citizen cannot operate in a degraded mode; degraded
## arrival membership is the membership surface's row,
## not migration's, so migration has no degraded mode
## of its own. Every other pair is reachable.
const POSSIBLE := {
	"needs_mood": [
		"partial_failure", "rollback_forward_repair",
		"retry_idempotence", "degraded_operation",
		"corruption_detection",
		"error_surfacing_silent_swallow", "recovery_invariant",
	],
	"migration_arrival_departure": [
		"partial_failure", "atomicity_unit",
		"rollback_forward_repair", "retry_idempotence",
		"corruption_detection",
		"error_surfacing_silent_swallow", "recovery_invariant",
	],
	"death_cleanup": [
		"partial_failure", "atomicity_unit",
		"rollback_forward_repair", "retry_idempotence",
		"corruption_detection",
		"error_surfacing_silent_swallow", "recovery_invariant",
	],
	"squad_burrow_membership": [
		"partial_failure", "atomicity_unit",
		"rollback_forward_repair", "retry_idempotence",
		"degraded_operation", "corruption_detection",
		"error_surfacing_silent_swallow", "recovery_invariant",
	],
}
const BREAKDOWN_KINDS: Array[String] = [
	"tantrum", "obliviousness", "depression",
]
const INSANITY_KINDS: Array[String] = [
	"melancholy", "stark_raving_mad", "berserk", "catatonic",
]
const NEED_MAXIMUM := 400
const FOCUS_PENALTY_MAX_PERCENT := 50
const RETRY_BOUND := 3

const HAZARDS := {
	"chronic_unmet_need_silently_endured":
		"repaired_chronic_need_surfaced_with_duration_and_descriptor",
	"retried_arrival_duplicating_citizen":
		"repaired_retry_idempotent_under_citizen_identity",
	"death_leaving_jobs_and_rooms_still_owned":
		"repaired_cleanup_set_cancels_job_and_releases_room",
	"partial_cleanup_dangling_references_invisibly":
		"repaired_dangling_set_named_and_forward_repaired",
	"insanity_treated_as_recoverable":
		"faithful_preserved_insanity_permanent_no_recovery",
	"cleanup_failure_silently_swallowed":
		"repaired_every_swallow_named_with_justification",
}

var citizens: Dictionary = {}
var retry_keys: Dictionary = {}
var surfaced: Array = []


static func _possible(surface: String, form: String) -> bool:
	return (POSSIBLE.get(surface, []) as Array).has(form)


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for surface in SURFACES:
		for form in FAILURE_FORMS:
			rows += 1
			if _possible(surface, form):
				possible += 1
	return {
		"surfaces": SURFACES.size(),
		"failure_forms": FAILURE_FORMS.size(),
		"failure_points": FAILURE_POINTS.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
		"breakdown_kinds": BREAKDOWN_KINDS.size(),
		"insanity_kinds": INSANITY_KINDS.size(),
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FAILURE_FORMS.has(form):
		return {}
	var possible := _possible(surface, form)
	return {
		"surface": surface,
		"failure_form": form,
		"failure_points": FAILURE_POINTS.duplicate(),
		"possible": possible,
		"operation_failure_classes":
			surface + "_failure_before_during_after_atomicity_unit"
			if possible else "impossible",
		"atomicity_observable_intermediates":
			"citizen_present_possessions_placed_memberships_granted_counts_updated_each_named"
			if possible else "impossible",
		"persisted_versus_undone":
			"persisted_and_undone_sub_effects_named_never_inferred_from_happy_path"
			if possible else "impossible",
		"rollback_versus_forward_repair":
			"forward_repair_to_completion_death_and_insanity_never_rolled_back"
			if possible else "impossible",
		"retry_idempotence":
			"idempotent_under_citizen_identity_retry_bound_3_loop_named"
			if possible else "impossible",
		"degraded_operation_bounds":
			"focus_penalty_bounded_50_percent_breakdown_cancels_job_insanity_no_job"
			if possible else "impossible",
		"corruption_detection":
			"counted_but_absent_and_present_but_uncounted_detected_and_surfaced"
			if possible else "impossible",
		"error_surfacing_silent_swallow":
			"chronic_need_and_dangling_cleanup_surfaced_duplicate_retry_swallow_justified"
			if possible else "impossible",
		"recovery_invariant":
			"need_refresh_400_immediate_stress_gradual_insanity_and_death_never_recovered"
			if possible else "impossible",
		"identities_levels_counts":
			"citizen_need_mood_job_room_squad_burrow_identities_need_level_membership_counts"
			if possible else "impossible",
		"save_load_retire_mode_survival":
			"degraded_failure_retry_and_cleanup_state_as_saved_no_recount_of_departed_or_dead"
			if possible else "impossible",
		"template_cited": TEMPLATE_CITED,
		"host_cited": HOST_CITED,
		"neighbours_cited": NEIGHBOURS_CITED.duplicate(),
		"registers_cited": REGISTERS_CITED.duplicate(),
		"verify": VRF_IDS.duplicate(),
		"interim": true,
		"interim_label": INTERIM_LABEL,
	}


static func validate() -> Array[String]:
	var problems: Array[String] = []
	var c := census()
	if int(c["rows"]) != 32 or int(c["possible_rows"]) != 29 \
			or int(c["impossible_rows"]) != 3:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in FAILURE_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["persisted_versus_undone"]) == "" \
					or str(r["recovery_invariant"]) == "":
				problems.append("row_" + surface)
				return problems
	if _possible("needs_mood", "atomicity_unit") \
			or _possible("death_cleanup", "degraded_operation") \
			or _possible("migration_arrival_departure",
				"degraded_operation") \
			or not _possible("squad_burrow_membership",
				"degraded_operation"):
		problems.append("failure_forms_distinct")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"unmeetable_need_degrades_surfaces_then_recovers",
			"interrupted_arrival_before_during_after_retry_idempotent",
			"death_with_job_room_memberships_partial_cleanup_forward_repair",
			"departure_cleanup_no_live_owner_assigns_or_counts",
			"membership_failure_degrades_prior_unassigned_or_partial",
			"corrupt_counted_absent_present_uncounted_and_already_recovered"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"chronic_unmet_need_never_silently_endured",
				"retried_arrival_never_duplicates_citizen",
				"death_never_leaves_job_or_room_owned",
				"partial_cleanup_never_dangles_invisibly",
				"insanity_never_recovered_or_rolled_back",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


## Genuine fulfilment descriptor for a need value.
static func need_descriptor(value: int) -> String:
	if value >= 300:
		return "unfettered"
	if value >= 200:
		return "level_headed"
	if value >= 100:
		return "untroubled"
	if value >= -999:
		return "not_distracted"
	if value >= -9999:
		return "unfocused"
	if value >= -99999:
		return "distracted"
	return "badly_distracted"


func add_citizen(id: String) -> Dictionary:
	if id == "" or citizens.has(id):
		return {"standing": "refused_citizen"}
	citizens[id] = {
		"present": true, "counted": true, "alive": true,
		"needs": {}, "stress": 0, "job": "", "room": "",
		"squad": "", "burrows": [], "possessions": [],
		"spouse": "", "tomb_assigned": false,
		"breakdown": "", "insanity": "",
		"possessions_fate": "", "ghost_risk": false,
		"dangling": [],
	}
	return {"standing": "recorded", "population": population()}


func population() -> int:
	var total := 0
	for id in citizens:
		if bool(citizens[id]["present"]) \
				and bool(citizens[id]["counted"]) \
				and bool(citizens[id]["alive"]):
			total += 1
	return total


## Unmet need degradation: value and unmet duration are
## recorded, the genuine descriptor is derived, focus
## penalty is bounded at 50 percent, and a chronic need
## (unfocused or worse) is surfaced with its duration
## rather than silently endured. Interim penalty steps
## and stress step are project-chosen.
func record_unmet_need(id: String, need: String,
		value: int, ticks_unmet: int) -> Dictionary:
	if not citizens.has(id) or need == "" or ticks_unmet < 0:
		return {"standing": "refused_need"}
	var descriptor := need_descriptor(value)
	var penalty := 0
	match descriptor:
		"unfocused":
			penalty = 10
		"distracted":
			penalty = 30
		"badly_distracted":
			penalty = FOCUS_PENALTY_MAX_PERCENT
	var chronic := penalty > 0
	citizens[id]["needs"][need] = {
		"value": value, "ticks_unmet": ticks_unmet,
		"descriptor": descriptor,
	}
	if chronic:
		citizens[id]["stress"] = int(citizens[id]["stress"]) + 1
		surfaced.append({
			"channel": "thoughts_and_preferences",
			"citizen": id, "need": need,
			"descriptor": descriptor,
			"ticks_unmet": ticks_unmet,
			"thought": "bad_thought_unmet_need",
		})
	return {
		"standing": "recorded", "descriptor": descriptor,
		"focus_penalty_percent": penalty,
		"chronic": chronic, "surfaced": chronic,
		"ticks_unmet": ticks_unmet,
		"stress": int(citizens[id]["stress"]),
		"degraded_bounds":
			"slower_poorer_work_penalty_at_most_50_percent",
	}


## Recovery when the need becomes satisfiable: the need
## value refreshes to 400 immediately and focus damage
## from that need ends, stress recovers only gradually
## (1 step per satisfaction here, interim), and any
## breakdown or insanity already reached is not undone.
func satisfy_need(id: String, need: String) -> Dictionary:
	if not citizens.has(id) \
			or not citizens[id]["needs"].has(need):
		return {"standing": "refused_satisfy"}
	var before_stress := int(citizens[id]["stress"])
	citizens[id]["needs"][need] = {
		"value": NEED_MAXIMUM, "ticks_unmet": 0,
		"descriptor": need_descriptor(NEED_MAXIMUM),
	}
	citizens[id]["stress"] = maxi(0, before_stress - 1)
	return {
		"standing": "recovered", "value": NEED_MAXIMUM,
		"descriptor": "unfettered",
		"restores_immediately": "need_value_and_focus",
		"recovers_gradually": "stress",
		"stress_before": before_stress,
		"stress_after": int(citizens[id]["stress"]),
		"damage_persists":
			"breakdown_history_and_insanity_never_undone",
		"thought": "good_thought_need_satisfied",
	}


## Temporary breakdown cancels the current job; ending
## it restores composure but never auto-restores the
## cancelled job. Insanity is permanent: no sleep, eat,
## drink, orders or job, and recovery is refused.
func start_breakdown(id: String, kind: String) -> Dictionary:
	if not citizens.has(id) or not BREAKDOWN_KINDS.has(kind) \
			or str(citizens[id]["insanity"]) != "":
		return {"standing": "refused_breakdown"}
	var cancelled := str(citizens[id]["job"])
	citizens[id]["job"] = ""
	citizens[id]["breakdown"] = kind
	return {
		"standing": "breakdown", "kind": kind,
		"job_cancelled": cancelled, "temporary": true,
	}


func end_breakdown(id: String) -> Dictionary:
	if not citizens.has(id) \
			or str(citizens[id]["breakdown"]) == "":
		return {"standing": "refused_end_breakdown"}
	citizens[id]["breakdown"] = ""
	return {
		"standing": "recovered", "composure": "regained",
		"job_auto_restored": false,
	}


func start_insanity(id: String, kind: String) -> Dictionary:
	if not citizens.has(id) or not INSANITY_KINDS.has(kind):
		return {"standing": "refused_insanity"}
	var cancelled := str(citizens[id]["job"])
	citizens[id]["job"] = ""
	citizens[id]["breakdown"] = ""
	citizens[id]["insanity"] = kind
	if kind == "stark_raving_mad":
		citizens[id]["possessions"] = []
	return {
		"standing": "insane", "kind": kind,
		"job_cancelled": cancelled, "permanent": true,
		"can_sleep_eat_drink_follow_orders_or_work": false,
		"enemy_to_civilization": kind == "berserk",
		"possessions_dropped": kind == "stark_raving_mad",
	}


func recover_insanity(id: String) -> Dictionary:
	if not citizens.has(id) \
			or str(citizens[id]["insanity"]) == "":
		return {"standing": "refused_recovery"}
	return {
		"standing": "refused_insanity_permanent",
		"kind": str(citizens[id]["insanity"]),
	}


## Arrival atomicity unit, interim: citizen present,
## possessions placed, memberships granted, counts
## updated. Failure before persists nothing; during
## persists citizen and possessions with memberships
## and count undone and named; after persists all.
## Retry under the same citizen identity completes the
## undone sub-effects exactly once and never duplicates
## the citizen; a further retry is a justified silent
## swallow (already recovered, nothing to surface).
func arrive(id: String, possessions: Array,
		squad: String, burrows: Array,
		fail_point: String = "") -> Dictionary:
	if id == "" or fail_point not in ["", "before",
			"during", "after"]:
		return {"standing": "refused_arrival"}
	if citizens.has(id) and bool(citizens[id]["counted"]):
		return {
			"standing": "already_arrived_no_duplicate",
			"population": population(),
			"silent_swallow_justification":
				"already_recovered_retry_nothing_changed",
		}
	var attempts := int(retry_keys.get(id, 0)) + 1
	retry_keys[id] = attempts
	if attempts > RETRY_BOUND:
		surfaced.append({
			"channel": "announcement", "citizen": id,
			"failure": "arrival_retry_bound_exceeded",
		})
		return {
			"standing": "refused_retry_bound",
			"attempts": attempts, "bound": RETRY_BOUND,
		}
	if fail_point == "before":
		return {
			"standing": "failed_before",
			"persisted": [],
			"undone": ["citizen_present", "possessions_placed",
				"memberships_granted", "counts_updated"],
			"population": population(),
		}
	if not citizens.has(id):
		add_citizen(id)
		citizens[id]["counted"] = false
	citizens[id]["present"] = true
	citizens[id]["alive"] = true
	citizens[id]["possessions"] = possessions.duplicate()
	if fail_point == "during":
		surfaced.append({
			"channel": "announcement", "citizen": id,
			"failure": "arrival_partial_memberships_and_count_undone",
		})
		return {
			"standing": "failed_during",
			"persisted": ["citizen_present", "possessions_placed"],
			"undone": ["memberships_granted", "counts_updated"],
			"population": population(),
		}
	citizens[id]["squad"] = squad
	citizens[id]["burrows"] = burrows.duplicate()
	citizens[id]["counted"] = true
	return {
		"standing": "arrived",
		"persisted": ["citizen_present", "possessions_placed",
			"memberships_granted", "counts_updated"],
		"undone": [],
		"population": population(),
		"announcement": "some_migrants_have_arrived",
	}


## Death and departure cleanup set: job cancelled, room
## released, squad and burrow memberships removed,
## possessions to tomb, spouse or unowned at death,
## references cleared, count removed. Partial cleanup
## names its dangling set and forward-repairs to
## completion; death is never rolled back. Retry of a
## completed cleanup is idempotent. The invariant is
## that no live system still owns, assigns or counts
## the departed or dead citizen.
func cleanup_exit(id: String, mode: String,
		fail_during: bool = false) -> Dictionary:
	if not citizens.has(id) or mode not in ["death", "departure"]:
		return {"standing": "refused_cleanup"}
	if not bool(citizens[id]["present"]) \
			and not bool(citizens[id]["counted"]) \
			and (citizens[id]["dangling"] as Array).is_empty():
		return {
			"standing": "already_cleaned_no_duplicate",
			"population": population(),
			"silent_swallow_justification":
				"already_recovered_retry_nothing_changed",
		}
	var citizen: Dictionary = citizens[id]
	var dangling: Array = []
	if fail_during:
		# Job cancelled and count removed persist; room,
		# memberships and possessions dangle, named.
		citizen["job"] = ""
		citizen["counted"] = false
		if str(citizen["room"]) != "":
			dangling.append("room:" + str(citizen["room"]))
		if str(citizen["squad"]) != "":
			dangling.append("squad:" + str(citizen["squad"]))
		for burrow in citizen["burrows"]:
			dangling.append("burrow:" + str(burrow))
		if not (citizen["possessions"] as Array).is_empty():
			dangling.append("possessions_unplaced")
		citizen["dangling"] = dangling.duplicate()
		surfaced.append({
			"channel": "announcement", "citizen": id,
			"failure": "partial_cleanup_dangling_named",
			"dangling": dangling.duplicate(),
		})
		return {
			"standing": "partial_cleanup",
			"mode": mode,
			"persisted": ["job_cancelled", "counts_updated"],
			"undone": dangling.duplicate(),
			"dangling": dangling.duplicate(),
			"repair": "forward_repair_to_completion_no_rollback",
			"population": population(),
		}
	var fate := "carried_away_by_departed"
	if mode == "death":
		if bool(citizen["tomb_assigned"]):
			fate = "retained_in_assigned_tomb"
		elif str(citizen["spouse"]) != "":
			fate = "inherited_by_spouse"
		else:
			fate = "became_unowned"
	citizen["job"] = ""
	citizen["room"] = ""
	citizen["squad"] = ""
	citizen["burrows"] = []
	citizen["possessions"] = []
	citizen["possessions_fate"] = fate
	citizen["present"] = false
	citizen["counted"] = false
	citizen["alive"] = mode != "death"
	citizen["dangling"] = []
	citizen["ghost_risk"] = mode == "death"
	return {
		"standing": "cleaned", "mode": mode,
		"persisted": ["job_cancelled", "room_released",
			"memberships_removed", "possessions_placed",
			"references_cleared", "counts_updated"],
		"undone": [], "dangling": [],
		"possessions_fate": fate,
		"ghost_risk_without_burial_or_memorial":
			bool(citizen["ghost_risk"]),
		"invariant_no_live_owner_assigns_or_counts":
			invariant_holds(id),
		"population": population(),
	}


func invariant_holds(id: String) -> bool:
	if not citizens.has(id):
		return true
	var citizen: Dictionary = citizens[id]
	return str(citizen["job"]) == "" \
		and str(citizen["room"]) == "" \
		and str(citizen["squad"]) == "" \
		and (citizen["burrows"] as Array).is_empty() \
		and not bool(citizen["counted"]) \
		and (citizen["dangling"] as Array).is_empty()


## Membership failure degrades in the open: a failed
## squad move keeps the prior squad, a failed first
## assignment leaves the citizen unassigned, and a
## partial burrow grant keeps only the granted burrows
## with the refused ones named. Every form surfaces.
func assign_membership(id: String, squad: String,
		burrows: Array, fail: String = "") -> Dictionary:
	if not citizens.has(id) or fail not in ["", "squad",
			"partial_burrows"]:
		return {"standing": "refused_membership"}
	var citizen: Dictionary = citizens[id]
	if fail == "squad":
		var degraded := "prior_membership_kept" \
			if str(citizen["squad"]) != "" else "unassigned"
		surfaced.append({
			"channel": "announcement", "citizen": id,
			"failure": "squad_assignment_failed_" + degraded,
		})
		return {
			"standing": "degraded", "degraded_to": degraded,
			"squad": str(citizen["squad"]),
			"burrows": (citizen["burrows"] as Array).duplicate(),
			"surfaced": true,
		}
	if fail == "partial_burrows":
		var granted: Array = []
		var refused: Array = []
		for index in burrows.size():
			if index == 0:
				granted.append(burrows[index])
			else:
				refused.append(burrows[index])
		citizen["burrows"] = granted.duplicate()
		surfaced.append({
			"channel": "announcement", "citizen": id,
			"failure": "burrow_assignment_partial",
			"refused": refused.duplicate(),
		})
		return {
			"standing": "degraded",
			"degraded_to": "bounded_partial_membership",
			"squad": str(citizen["squad"]),
			"burrows": granted.duplicate(),
			"refused_burrows": refused.duplicate(),
			"surfaced": true,
		}
	citizen["squad"] = squad
	citizen["burrows"] = burrows.duplicate()
	return {
		"standing": "assigned", "squad": squad,
		"burrows": burrows.duplicate(),
	}


## Corruption detection, interim point and method: a
## census reconciliation naming citizens counted but
## absent and present but uncounted, surfaced, then
## forward-repaired by removing the false count or
## counting the present citizen. Never swallowed.
func corruption_check(repair: bool = false) -> Dictionary:
	var counted_absent: Array = []
	var present_uncounted: Array = []
	for id in citizens:
		var citizen: Dictionary = citizens[id]
		if bool(citizen["counted"]) \
				and not bool(citizen["present"]):
			counted_absent.append(id)
		if bool(citizen["present"]) and bool(citizen["alive"]) \
				and not bool(citizen["counted"]) \
				and (citizen["dangling"] as Array).is_empty():
			present_uncounted.append(id)
	var found := counted_absent.size() + present_uncounted.size()
	if found > 0:
		surfaced.append({
			"channel": "announcement",
			"failure": "citizen_count_corruption_detected",
			"counted_but_absent": counted_absent.duplicate(),
			"present_but_uncounted": present_uncounted.duplicate(),
		})
	if repair:
		for id in counted_absent:
			citizens[id]["counted"] = false
		for id in present_uncounted:
			citizens[id]["counted"] = true
	return {
		"standing": "checked",
		"counted_but_absent": counted_absent,
		"present_but_uncounted": present_uncounted,
		"corrupt": found, "surfaced": found > 0,
		"repaired": repair and found > 0,
		"population": population(),
	}


func save_state() -> Dictionary:
	return {
		"citizens": citizens.duplicate(true),
		"retry_keys": retry_keys.duplicate(true),
		"surfaced": surfaced.duplicate(true),
	}


## Reload preserves degraded, failure, retry and
## cleanup state as saved, without recounting the
## departed or dead or re-firing a surfaced failure.
func load_state(state: Dictionary) -> void:
	citizens = (state.get("citizens", {}) as Dictionary) \
		.duplicate(true)
	retry_keys = (state.get("retry_keys", {}) as Dictionary) \
		.duplicate(true)
	surfaced = (state.get("surfaced", []) as Array) \
		.duplicate(true)
