class_name DeadMissingAttribution
extends RefCounted

## Prompt 17.19 sole owner: dead/missing attribution --
## listed cause, no-cause missing state and rediscovery
## correction. Prompt 17.18 owns the host surface and is
## cited, restated none and not edited; neighbours 17.13,
## 17.15 and 13.25 are cited and not re-audited; causality
## records cite the single Prompt 70.37 template and never
## redefine it; subordinate registers 140.22 and 444.19
## are cited by label only. The host is not edited.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Unit list -- the final list/screen is the
## Dead/Missing list, which keeps tabs on everything that
## entered the map and did not leave; as a dead or missing
## list, it reports either Deceased or Missing; the missing
## status will be tacked on the moment a dwarf goes
## missing, not a week later as with the announcement.
## Announcement -- minor announcements cover the
## announcement of the missing (after one week) or dead
## (after a dwarf sees their corpse) status of a dwarf or
## tame creature. Kill list -- a kill is attributed to a
## dwarf when they deal the final killing blow to anything
## they are fighting, stored in a kill list detailing the
## name, creature type and date of the kill. So classic
## really does show only Deceased or Missing on the list
## itself, with no cause column invented here, labels
## Missing at disappearance while the announcement waits
## 1 week, announces dead only when a corpse is seen, and
## credits a kill to the final blow, never to the last
## toucher, the owner or a nearby bystander.
##
## PARTIAL: the exact classic chain cutoff, indirect and
## shared-credit splits, environmental and counterfactual
## forms, explicit no-cause versus unknown marking, and
## correction, relationship and decay fates on rediscovery
## are not staged in genuine 0.47.05, so those rows are
## interim and project-chosen, non-classic, behind the 1
## open row VERIFY-42.23-17-19-causality. The genuine-
## pinned Deceased-or-Missing list surface, Missing at
## disappearance, 1 week missing announcement, corpse-seen
## dead announcement and final-blow kill credit are kept
## faithful and never silently repaired. Owner not yet
## wired live into the fortress loop; no FULL claim, FULL
## remains 0.

const PROMPT_OWNER := "17.19"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-42.23-17-19-causality"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.37"
const HOST_CITED := "17.18"
const NEIGHBOURS_CITED: Array[String] = ["17.13", "17.15", "13.25"]
const REGISTERS_CITED: Array[String] = ["140.22", "444.19"]

const MISSING_ANNOUNCEMENT_DAYS := 7
const CHAIN_CUTOFF := 3

const LIST_STATES: Array[String] = [
	"dead", "missing", "rediscovered_dead",
	"rediscovered_alive",
]
const CAUSE_FORMS: Array[String] = [
	"direct_killer", "indirect_orderer", "environmental",
	"shared_multi_cause", "counterfactual",
	"explicit_no_cause", "unknown_cause",
	"missing_no_cause",
]
## Possible rows, printed; every other state by cause pair
## prints as impossible, never omitted. A missing citizen
## carries only the explicit missing no-cause state, never
## killer blame; a citizen found alive carries explicit
## no cause, with any suspicion withdrawn; dead and
## rediscovered-dead rows carry every death cause form
## except the missing form.
const POSSIBLE := {
	"dead": [
		"direct_killer", "indirect_orderer", "environmental",
		"shared_multi_cause", "counterfactual",
		"explicit_no_cause", "unknown_cause",
	],
	"missing": ["missing_no_cause"],
	"rediscovered_dead": [
		"direct_killer", "indirect_orderer", "environmental",
		"shared_multi_cause", "counterfactual",
		"explicit_no_cause", "unknown_cause",
	],
	"rediscovered_alive": ["explicit_no_cause"],
}

## Hazards printed and ruled, never silently preserved or
## fixed, labelled interim while the verification row is
## open, except the genuine final-blow credit.
const HAZARDS := {
	"missing_citizen_carrying_killer_blame":
		"repaired_missing_is_explicit_no_cause_no_blame",
	"rediscovery_failing_to_correct_attribution":
		"repaired_supersession_by_true_record_history_kept",
	"interim_blame_left_standing_found_alive":
		"repaired_suspicion_withdrawn_corrected_grudge_only",
	"last_toucher_credit":
		"faithful_preserved_final_killing_blow_credited",
	"owner_blamed_for_environmental_harm":
		"repaired_environmental_cause_blames_no_owner",
	"immortal_attribution":
		"repaired_correction_supersedes_decay_rowed",
}

var records: Dictionary = {}


static func _possible(state: String, cause: String) -> bool:
	return (POSSIBLE.get(state, []) as Array).has(cause)


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for state in LIST_STATES:
		for cause in CAUSE_FORMS:
			rows += 1
			if _possible(state, cause):
				possible += 1
	return {
		"list_states": LIST_STATES.size(),
		"cause_forms": CAUSE_FORMS.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
	}


static func row(state: String, cause: String) -> Dictionary:
	if not LIST_STATES.has(state) or not CAUSE_FORMS.has(cause):
		return {}
	var possible := _possible(state, cause)
	return {
		"list_state": state,
		"cause_form": cause,
		"possible": possible,
		"effect_class":
			"dead_missing_list_attribution" if possible
			else "impossible",
		"direct_cause":
			"final_killing_blow_agent" if cause == "direct_killer"
			and possible else ("none" if possible else "impossible"),
		"indirect_orderer_builder_handler_causes":
			"rowed_recipients_only_within_cutoff" if possible
			else "impossible",
		"environmental_cause":
			"environment_named_no_owner_blame"
			if cause == "environmental" and possible
			else ("none" if possible else "impossible"),
		"intervening_agents_chain_break":
			"breaks_shares_or_passes_only_as_rowed" if possible
			else "impossible",
		"chain_length_and_cutoff":
			"cutoff_3_interim" if possible else "impossible",
		"counterfactual_and_shared_credit":
			"every_recipient_named_split_sums_100" if possible
			else "impossible",
		"explicit_no_cause_unknown_marking":
			"missing_no_cause_distinct_from_unknown_and_no_data"
			if possible else "impossible",
		"credit_blame_liability_recipients_and_split":
			"rowed_recipients_only_no_suspicion_blame" if possible
			else "impossible",
		"attribution_persistence_correction_decay":
			"persists_until_superseded_corrected_grudge_decayed"
			if possible else "impossible",
		"cause_shown":
			"list_shows_deceased_or_missing_only_record_holds_cause"
			if possible else "impossible",
		"blamed_agent_or_none":
			"none_missing_no_cause" if state == "missing"
			and possible else ("rowed_or_none" if possible
			else "impossible"),
		"missing_duration":
			"recorded_from_disappearance_announcement_after_7_days"
			if possible else "impossible",
		"rediscovery_correction_form":
			"supersession_interim_period_retained_as_history"
			if possible else "impossible",
		"interim_relationship_blame_fate":
			"suspicion_only_cleared_on_found_alive" if possible
			else "impossible",
		"feedback_surface":
			"deceased_or_missing_only_no_cause_column" if possible
			else "impossible",
		"save_load_retire_mode_survival":
			"as_of_saved_moment_no_chain_extension_no_revival"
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
	if int(c["rows"]) != 32 or int(c["possible_rows"]) != 16 \
			or int(c["impossible_rows"]) != 16:
		problems.append("census_counts")
	for state in LIST_STATES:
		for cause in CAUSE_FORMS:
			var r := row(state, cause)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["cause_shown"]) == "" \
					or str(r["explicit_no_cause_unknown_marking"]) == "":
				problems.append("row_" + state)
				return problems
	if _possible("missing", "direct_killer") \
			or not _possible("missing", "missing_no_cause") \
			or _possible("rediscovered_alive", "direct_killer"):
		problems.append("missing_no_blame")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"dead_direct_killer_final_blow_list_deceased_only",
			"missing_no_cause_no_blame_announcement_7_days",
			"rediscovered_dead_supersedes_missing_history_kept",
			"rediscovered_alive_suspicion_withdrawn_grudge_corrected",
			"environmental_and_shared_split_no_owner_blame",
			"explicit_no_cause_vs_unknown_vs_missing_data"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"missing_never_carries_killer_blame",
				"rediscovery_never_leaves_attribution_uncorrected",
				"found_alive_never_leaves_interim_blame_standing",
				"list_never_shows_a_cause_it_does_not_hold",
				"no_cause_never_collapses_with_unknown_or_no_data",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func _new_record(state: String, cause: String, blamed: Array,
		tick: int) -> Dictionary:
	return {
		"list_state": state,
		"cause_form": cause,
		"blamed": blamed.duplicate(),
		"split": {},
		"chain": [],
		"missing_since_day": -1,
		"missing_duration_days": 0,
		"suspicion": [],
		"relationship_blame_strength": 0,
		"corrected_grudge": false,
		"history": [state + ":" + cause],
		"recorded_tick": tick,
		"announcement": "",
	}


## A dead citizen: the list shows Deceased only, exactly as
## genuine; the attribution record holds the cause form and
## rowed recipients. Direct credit is the final killing
## blow. Environmental and explicit-no-cause and unknown
## rows blame nobody; shared rows name every recipient and
## the split must sum to 100. Empty cause is missing data,
## refused, never read as no cause.
func record_dead(id: String, cause: String, blamed: Array,
		tick: int = 0, split: Dictionary = {},
		chain: Array = []) -> Dictionary:
	if id == "" or records.has(id):
		return {"standing": "refused_duplicate_or_empty"}
	if cause == "":
		return {"standing": "refused_missing_data_not_no_cause"}
	if not _possible("dead", cause):
		return {"standing": "rejected_cause_form_for_dead"}
	if cause in ["environmental", "explicit_no_cause",
			"unknown_cause"] and not blamed.is_empty():
		return {"standing": "rejected_no_blame_for_this_cause"}
	if cause in ["direct_killer", "indirect_orderer"] \
			and blamed.size() != 1:
		return {"standing": "rejected_exactly_1_recipient"}
	if cause == "shared_multi_cause":
		var total := 0
		for k in split:
			total += int(split[k])
		if blamed.size() < 2 or total != 100:
			return {"standing": "rejected_shared_split_must_sum_100"}
	if chain.size() > CHAIN_CUTOFF:
		return {"standing": "rejected_chain_exceeds_cutoff_3"}
	var r := _new_record("dead", cause, blamed, tick)
	r["split"] = split.duplicate(true)
	r["chain"] = chain.duplicate()
	records[id] = r
	return {"standing": "recorded_dead", "list_label": "Deceased",
		"cause_form": cause, "blamed": blamed.duplicate()}


## Missing is the explicit no-cause state: the list labels
## Missing at the moment of disappearance, genuine, while
## the announcement waits 1 week. Last-seen company and a
## nearby enemy are suspicion only, never attribution, and
## no killer is blamed however long the citizen is missing.
func mark_missing(id: String, day: int,
		suspicion: Array = []) -> Dictionary:
	if id == "" or records.has(id) or day < 0:
		return {"standing": "refused_duplicate_empty_or_day"}
	var r := _new_record("missing", "missing_no_cause", [], day)
	r["missing_since_day"] = day
	r["suspicion"] = suspicion.duplicate()
	records[id] = r
	return {"standing": "marked_missing", "list_label": "Missing",
		"cause_form": "missing_no_cause", "blamed": [],
		"announcement_day": day + MISSING_ANNOUNCEMENT_DAYS}


## Duration is recorded without converting suspicion into
## blame, and the missing announcement fires only at 7
## days, never at disappearance.
func advance_missing(id: String, day: int) -> Dictionary:
	if not records.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var r: Dictionary = records[id]
	if str(r["list_state"]) != "missing":
		return {"standing": "rejected_not_missing"}
	var duration: int = maxi(0, day - int(r["missing_since_day"]))
	r["missing_duration_days"] = duration
	r["announcement"] = "missing_announced" \
		if duration >= MISSING_ANNOUNCEMENT_DAYS else ""
	records[id] = r
	return {"standing": "missing_advanced",
		"missing_duration_days": duration,
		"announcement": str(r["announcement"]),
		"blamed": [], "cause_form": "missing_no_cause"}


## Found dead: the missing entry is superseded by the death
## attribution with its true cause, the interim no-cause
## period and its duration are retained as history, and the
## dead announcement follows the corpse being seen.
func rediscover_dead(id: String, cause: String, blamed: Array,
		day: int, corpse_seen: bool = true) -> Dictionary:
	if not records.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var r: Dictionary = records[id]
	if str(r["list_state"]) != "missing":
		return {"standing": "rejected_not_missing"}
	if cause == "":
		return {"standing": "refused_missing_data_not_no_cause"}
	if not _possible("rediscovered_dead", cause):
		return {"standing": "rejected_cause_form_for_dead"}
	if cause in ["environmental", "explicit_no_cause",
			"unknown_cause"] and not blamed.is_empty():
		return {"standing": "rejected_no_blame_for_this_cause"}
	var duration: int = maxi(0, day - int(r["missing_since_day"]))
	r["missing_duration_days"] = duration
	(r["history"] as Array).append(
		"interim_missing_no_cause_%d_days" % duration)
	r["list_state"] = "rediscovered_dead"
	r["cause_form"] = cause
	r["blamed"] = blamed.duplicate()
	r["suspicion"] = []
	r["announcement"] = "found_dead_announced" if corpse_seen else ""
	(r["history"] as Array).append("rediscovered_dead:" + cause)
	records[id] = r
	return {"standing": "rediscovered_dead",
		"list_label": "Deceased", "cause_form": cause,
		"blamed": blamed.duplicate(),
		"interim_no_cause_days": duration,
		"announcement": str(r["announcement"])}


## Found alive: suspicion is withdrawn by named correction,
## relationship blame was never permitted to stand, and a
## corrected grudge remains as history at strength 0, never
## silently left at full strength. The interim recipients
## and duration stay auditable in history.
func rediscover_alive(id: String, day: int) -> Dictionary:
	if not records.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var r: Dictionary = records[id]
	if str(r["list_state"]) != "missing":
		return {"standing": "rejected_not_missing"}
	var duration: int = maxi(0, day - int(r["missing_since_day"]))
	var interim_recipients: Array = (r["suspicion"] as Array).duplicate()
	r["missing_duration_days"] = duration
	(r["history"] as Array).append(
		"interim_suspicion_%s_%d_days_withdrawn"
		% [",".join(interim_recipients), duration])
	r["list_state"] = "rediscovered_alive"
	r["cause_form"] = "explicit_no_cause"
	r["blamed"] = []
	r["suspicion"] = []
	r["relationship_blame_strength"] = 0
	r["corrected_grudge"] = not interim_recipients.is_empty()
	r["announcement"] = "found_alive_correction"
	(r["history"] as Array).append("rediscovered_alive:no_cause")
	records[id] = r
	return {"standing": "rediscovered_alive",
		"list_label": "none_citizen_restored",
		"cause_form": "explicit_no_cause", "blamed": [],
		"interim_suspicion_recipients": interim_recipients,
		"interim_days": duration,
		"relationship_blame_strength": 0,
		"corrected_grudge": bool(r["corrected_grudge"])}


## Chain discipline is rowed, not reconstructed: length
## stops at the interim cutoff of 3, and an intervening
## agent breaks, shares or passes attribution only as its
## row states, never collapsing to the last toucher.
func attribute_chain(chain: Array, intervening_index: int,
		mode: String) -> Dictionary:
	if chain.is_empty() or chain.size() > CHAIN_CUTOFF:
		return {"standing": "rejected_chain_exceeds_cutoff_3"}
	if mode not in ["breaks", "shares", "passes"]:
		return {"standing": "rejected_unknown_intervening_mode"}
	if intervening_index < 0 or intervening_index >= chain.size():
		return {"standing": "attributed", "recipients": chain.duplicate()}
	match mode:
		"breaks":
			return {"standing": "attributed_chain_broken",
				"recipients": [chain[intervening_index]]}
		"shares":
			return {"standing": "attributed_shared",
				"recipients": chain.duplicate()}
		_:
			return {"standing": "attributed_passed",
				"recipients": [chain[chain.size() - 1]]}


## The list surface itself, genuine: Deceased or Missing
## only, no cause column. Lists, reports and legends read
## the same corrected record behind that surface.
func surface(id: String) -> Dictionary:
	if not records.has(id):
		return {}
	var r: Dictionary = records[id]
	var state := str(r["list_state"])
	var label := "Missing" if state == "missing" else (
		"none_citizen_restored" if state == "rediscovered_alive"
		else "Deceased")
	return {
		"list_label": label,
		"cause_shown_on_list": "none_deceased_or_missing_only",
		"record_cause_form": str(r["cause_form"]),
		"blamed": (r["blamed"] as Array).duplicate(),
		"missing_duration_days": int(r["missing_duration_days"]),
		"announcement": str(r["announcement"]),
	}


func record(id: String) -> Dictionary:
	if not records.has(id):
		return {}
	return (records[id] as Dictionary).duplicate(true)


func save_state() -> Dictionary:
	return {"records": records.duplicate(true)}


## Reload preserves attribution as of the saved moment: it
## never extends a chain, revives withdrawn suspicion or
## decayed blame, or drops a no-cause marking.
func load_state(state: Dictionary) -> void:
	records = (state.get("records", {}) as Dictionary) \
		.duplicate(true)
