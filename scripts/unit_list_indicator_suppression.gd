class_name UnitListIndicatorSuppression
extends RefCounted

## Prompt 17.14 sole owner: the suppression and recovery layer
## of the unit-list state indicator -- what happens to the
## secondary states the single indicator hides. Precedence order
## and the idle definition are cited from Prompt 17.10 and
## restated none; precedence-record fields are cited from the
## Prompt 70.27 template and never redefined here, and the
## equal-rank tie-break cites Prompt 14.5. The host is not
## edited, struck or re-ruled.
##
## Genuine evidence first (DF2014 wiki, older-version pages):
## Status icon -- status icons flash when a creature is under a
## certain effect, and when a creature has multiple status icons
## they flash in succession, so on the map no secondary state is
## hidden for its whole duration; the catalogue includes hungry,
## thirsty, drowsy, stressed and distracted down-arrows, a
## blinking exclamation point for a strange mood, distinct
## exclamation forms for tantrum, oblivious, depression and
## madness, a question mark for no job and no destination, and
## another for a job with no destination. Unit list -- the
## Citizens screen shows the current job of each dwarf
## highlighted in light blue, repeating tasks with /R, and
## joblessness as No Job, ordered by profession category then
## arrival, and a flashing name means legendary skill. Strange
## mood -- while in a mood a dwarf displays a blinking
## exclamation point and pursues the artifact to the exclusion
## of all else, not stopping to eat, drink or sleep. So classic
## itself rotates co-occurring states on the map rather than
## suppressing the losers outright, and the list carries 1 job
## string per row; no classic surface leaves a cleared winner
## showing, and none sorts a row by a state it is not showing.
##
## PARTIAL: exact classic dwell, recovery latency, transient
## exemption duration and equal-rank tie-break in the list are
## not staged in genuine 0.47.05, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-35.10-precedence. Owner not yet wired live into the
## fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.14"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-35.10-precedence"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.27"
const HOST_CITED := "17.10"
const TIE_BREAK_CITED := "14.5"

## Claimant states, in the rank order cited from Prompt 17.10
## (highest first); this insert rules only the exception
## behaviour that order leaves open.
const STATES: Array[String] = [
	"threat_response", "strange_mood", "distress",
	"military_duty", "blocked_intent", "unmet_need",
	"idle", "working",
]
## Transient emergencies: exempt from suppression by a
## persistent winner, mirroring the genuine map behaviour of
## co-occurring icons flashing in succession.
const TRANSIENT: Array[String] = ["threat_response", "distress"]
## Interim bounds, project-chosen and non-classic: a displayed
## state holds at least this many ticks against a challenger,
## but a cleared winner recovers with 0 latency so the next
## state surfaces the same tick and no stale indicator shows.
const MIN_DWELL_TICKS := 10
const RECOVERY_LATENCY_TICKS := 0
const STACKING_CEILING := 1

## Pairs that cannot co-occur on 1 unit, from the idle
## definition cited from Prompt 17.10: idle excludes a job,
## blocked intent, military duty, a strange mood and threat
## response, so idle crosses none of those. Printed as
## impossible, never omitted.
const IMPOSSIBLE_PAIRS: Array[String] = [
	"idle|working", "working|idle",
	"idle|blocked_intent", "blocked_intent|idle",
	"idle|military_duty", "military_duty|idle",
	"idle|strange_mood", "strange_mood|idle",
	"idle|threat_response", "threat_response|idle",
]

## Hazard rulings, candidate interim project-chosen
## non-classic: each hazard is repaired by rule, never
## silently preserved.
const HAZARDS := {
	"cleared_winner_stale_indicator": "repaired_zero_latency",
	"transient_emergency_hidden_whole_duration":
		"repaired_exemption_interrupts",
	"sort_follows_suppressed_state": "repaired_displayed_only",
	"suppression_alters_underlying_state": "repaired_refused",
}

var displayed := ""
var displayed_since := 0
var held: Array[String] = []


static func rank(state: String) -> int:
	return STATES.find(state)


static func is_transient(state: String) -> bool:
	return state in TRANSIENT


## Census row for 1 ordered claimant/opponent pair, with the
## full Prompt 70.27 tuple: claimant classes, rank/composition,
## exemption scope and duration, stacking ceiling, lawful
## tie-break, loser fate, evaluation order, feedback surface,
## plus suppression scope, dwell and recovery latency.
static func row(claimant: String, opponent: String) -> Dictionary:
	if claimant == opponent or rank(claimant) < 0 \
			or rank(opponent) < 0:
		return {}
	var possible := not (claimant + "|" + opponent) \
		in IMPOSSIBLE_PAIRS
	var winner := claimant if rank(claimant) < rank(opponent) \
		else opponent
	var loser := opponent if winner == claimant else claimant
	return {
		"claimant": claimant, "opponent": opponent,
		"possible": possible,
		"winner": winner if possible else "impossible",
		"loser": loser if possible else "impossible",
		"claimant_classes": [claimant, opponent],
		"rank_composition": "total_order_cited_17.10",
		"claimant_transient": is_transient(claimant),
		"opponent_transient": is_transient(opponent),
		"exemption_scope": "transient_may_interrupt_persistent",
		"exemption_duration": "while_transient_state_held",
		"stacking_ceiling": STACKING_CEILING,
		"tie_break": "earliest_onset_then_source_id_cited_14.5",
		"loser_fate":
			"retained_underlying_surfaces_on_winner_clear",
		"evaluation_order": "collect_tick_changes_resolve_once",
		"feedback_surface": "indicator_plus_panel_intent_fields",
		"suppression_scope": "indicator_only",
		"min_dwell_ticks": MIN_DWELL_TICKS,
		"recovery_latency_ticks": RECOVERY_LATENCY_TICKS,
		"sort_key": "displayed_state_rank_only",
		"filter_membership": "any_held_state_never_suppressed",
		"template_cited": TEMPLATE_CITED,
		"host_cited": HOST_CITED,
		"tie_break_cited": TIE_BREAK_CITED,
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID],
	}


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for claimant in STATES:
		for opponent in STATES:
			if claimant == opponent:
				continue
			rows += 1
			if bool(row(claimant, opponent)["possible"]):
				possible += 1
	return {
		"states": STATES.size(), "rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(), "vrf_rows": 1,
		"fixture_legs": 6,
	}


## Equal-rank tie-break, cited from Prompt 14.5: claimants of
## the same state class resolve by earliest onset tick, then
## source id; never by iteration order. Returns the winning
## claimant dictionary, or {} for an empty set.
static func resolve_claimants(claimants: Array) -> Dictionary:
	var best: Dictionary = {}
	for c in claimants:
		if best.is_empty():
			best = c
			continue
		var onset := int(c.get("onset", 0))
		var best_onset := int(best.get("onset", 0))
		if onset < best_onset or (onset == best_onset
				and str(c.get("source", ""))
					< str(best.get("source", ""))):
			best = c
	return best


## Resolve the indicator once for this tick from the full held
## set. Suppression is display only: the held set, its timers
## and every other surface are returned unchanged. A cleared
## winner recovers the same tick (0 latency, never stale); a
## transient emergency interrupts a persistent winner at once,
## inside dwell; any other challenger waits out the minimum
## dwell, then surfaces. The indicator always shows a state
## the unit actually holds, or nothing when it holds none.
func update(states: Array, tick: int) -> Dictionary:
	var next_held: Array[String] = []
	for s in states:
		var state := str(s)
		if rank(state) < 0:
			return {"standing": "rejected_unknown_state",
				"state": state}
		if state not in next_held:
			next_held.append(state)
	for a in next_held:
		for b in next_held:
			if a != b and (a + "|" + b) in IMPOSSIBLE_PAIRS:
				return {"standing": "rejected_impossible_pair",
					"pair": a + "|" + b}
	held = next_held
	if held.is_empty():
		displayed = ""
		displayed_since = tick
		return _result(tick, "none_held")
	var winner := held[0]
	for s in held:
		if rank(s) < rank(winner):
			winner = s
	if displayed.is_empty() or displayed not in held:
		# First display, or the winner cleared: recovery is
		# immediate, so no stale indicator ever shows.
		displayed = winner
		displayed_since = tick
		return _result(tick, "recovered_immediately")
	# Transient exemption: the highest-ranked transient state
	# held interrupts a persistent displayed state at once,
	# even where the cited order ranks the persistent state
	# higher (distress under a strange mood), mirroring the
	# genuine map icons flashing in succession. After the
	# dwell the persistent winner surfaces again, so the 2
	# rotate and neither is hidden for its whole duration.
	if not is_transient(displayed):
		for s in STATES:
			if s in held and is_transient(s) and s != displayed:
				displayed = s
				displayed_since = tick
				return _result(tick, "transient_exemption")
	if winner == displayed:
		return _result(tick, "winner_held")
	if tick - displayed_since >= MIN_DWELL_TICKS:
		displayed = winner
		displayed_since = tick
		return _result(tick, "dwell_satisfied")
	return _result(tick, "dwell_holding")


func _result(tick: int, how: String) -> Dictionary:
	var suppressed: Array[String] = []
	for s in held:
		if s != displayed:
			suppressed.append(s)
	return {
		"standing": "resolved", "how": how, "tick": tick,
		"displayed": displayed,
		"displayed_since": displayed_since,
		"held": held.duplicate(),
		"suppressed": suppressed,
		"loser_fate":
			"retained_underlying_surfaces_on_winner_clear",
		"sort_key_rank": rank(displayed),
		"filter_membership": held.duplicate(),
		"underlying_unchanged": true,
	}


func save_state() -> Dictionary:
	return {"displayed": displayed,
		"displayed_since": displayed_since,
		"held": held.duplicate()}


func load_state(data: Dictionary) -> void:
	displayed = str(data.get("displayed", ""))
	displayed_since = int(data.get("displayed_since", 0))
	held.clear()
	for s in data.get("held", []):
		held.append(str(s))


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in ["every_state_pair", "winner_clears_recovery",
			"transient_interrupts_persistent",
			"dwell_holds_challenger", "equal_rank_tie_break",
			"sort_filter_never_suppressed"]:
		legs.append({
			"leg": leg, "fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"cleared winner never leaves a stale indicator",
				"transient emergency never hidden whole duration",
				"sort never follows a suppressed state",
				"suppression never alters the underlying state",
				"claimants never resolve by iteration order",
				"indicator never shows a state not held",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	for claimant in STATES:
		for opponent in STATES:
			if claimant == opponent:
				continue
			var r := row(claimant, opponent)
			if r.is_empty():
				errs.append("missing %s|%s" % [claimant, opponent])
				continue
			for field in ["claimant_classes", "rank_composition",
					"exemption_scope", "exemption_duration",
					"tie_break", "loser_fate", "evaluation_order",
					"feedback_surface", "suppression_scope",
					"sort_key", "filter_membership"]:
				if str(r.get(field, "")).is_empty():
					errs.append("%s|%s missing %s"
						% [claimant, opponent, field])
			if int(r["stacking_ceiling"]) != 1 \
					or int(r["recovery_latency_ticks"]) != 0:
				errs.append("%s|%s bounds" % [claimant, opponent])
	var c := census()
	if int(c["rows"]) != 56 or int(c["possible_rows"]) != 46 \
			or int(c["impossible_rows"]) != 10:
		errs.append("census split %s" % str(c))
	return errs
