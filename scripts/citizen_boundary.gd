class_name CitizenBoundary
extends RefCounted

## Prompt 17.22 sole owner: citizen boundary forms --
## population trigger thresholds, migrant caps and
## exact-count inclusion edges. Prompt 17.21 owns the
## host surface and is cited, restated none and not
## edited; neighbours 17.20 and 17.21 are cited and not
## re-audited; boundary records cite the single Prompt
## 70.40 template and never redefine it; subordinate
## registers 140.25 and 444.22 are cited by label only.
## The host is not edited.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Immigration -- in v0.40.05 and above the
## d_init.txt POPULATION_CAP setting immediately
## prevents further immigration once the desired number
## is achieved, bypassing the two hardcoded migrant
## waves; STRICT_POPULATION_CAP prevents both
## immigration and babies when reached, although both
## can be violated by a few special cases such as the
## arrival of a monarch; population must be at least 80
## to get a king and 100 to obtain the current game
## features; the number of migrants is affected by how
## far below the population cap the fortress is, and
## one dwarf short of the cap receives a single migrant
## if any; the first two migrant waves have a minimum
## size of 1 and a maximum size of 10, unaffected by
## fortress wealth; a minimum population of 20 is
## needed before strange moods; a mountainhome receives
## an additional migration wave regardless of cap.
## Noble and Mayor -- Pop Req is the minimum population
## required for a position to become available, Mayor
## 50 and Captain of the Guard 50, Baron, Count and
## Duke 20 with created and exported wealth and, since
## v0.44.11, holdings 1, 4 and 9; a mayor is elected
## once the population reaches 50. Fortress titles --
## Hamlet 20, Village 50, Town 80, City 110 and
## Metropolis 140 population, each also requiring jobs
## or wealth. Siege -- enemy civilizations begin to
## send sieges once population reaches 80 members,
## undead excepted. So classic edges are inclusive
## minimums: at least and reaches mean the exact count
## itself qualifies, never count plus 1, and a cap is
## reached exactly when immigration stops.
##
## PARTIAL: whether falling back below a count revokes,
## suspends or latches a noble, title or feature, any
## hysteresis dead band on oscillation, the deferred
## versus refused fate of migrants past a cap, and
## counted-set membership at the exact moment are not
## staged in genuine 0.47.05, so those rows are interim
## and project-chosen, non-classic, behind the 1 open
## row VERIFY-45.23-17-22-boundary. The genuine-pinned
## inclusive minimums 20, 50, 80, 100, 110 and 140, cap
## and strict cap behaviour, hardcoded wave maximum 10
## and the monarch and mountainhome cap exceptions are
## kept faithful and never silently repaired. Owner not
## yet wired live into the fortress loop; no FULL claim,
## FULL remains 0.

const PROMPT_OWNER := "17.22"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-45.23-17-22-boundary"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.40"
const HOST_CITED := "17.21"
const NEIGHBOURS_CITED: Array[String] = ["17.20", "17.21"]
const REGISTERS_CITED: Array[String] = ["140.25", "444.22"]

const SURFACES: Array[String] = [
	"population_trigger", "migrant_wave",
	"noble_requirement", "feature_unlock",
]
const BOUNDARY_FORMS: Array[String] = [
	"inclusive_exclusive_count_edge", "cap",
	"saturation", "hysteresis_dead_band", "latch",
]
## Possible rows, printed; every other surface by form
## pair prints as impossible, never omitted. Triggers
## have an inclusive edge, oscillation handling and a
## fired latch; waves have a cap and a saturation fate;
## nobles and features have an inclusive requirement
## and a latch, nobles also an oscillation band row.
const POSSIBLE := {
	"population_trigger": [
		"inclusive_exclusive_count_edge",
		"hysteresis_dead_band", "latch",
	],
	"migrant_wave": ["cap", "saturation"],
	"noble_requirement": [
		"inclusive_exclusive_count_edge",
		"hysteresis_dead_band", "latch",
	],
	"feature_unlock": [
		"inclusive_exclusive_count_edge", "latch",
	],
}
## Genuine inclusive minimum population thresholds.
## The exact count qualifies; count minus 1 never does.
const THRESHOLDS := {
	"strange_mood": 20,
	"hamlet_title": 20,
	"landholder_population": 20,
	"mayor": 50,
	"captain_of_the_guard": 50,
	"village_title": 50,
	"siege_eligibility": 80,
	"king": 80,
	"town_title": 80,
	"current_game_features": 100,
	"city_title": 110,
	"metropolis_title": 140,
}
const HARDCODED_WAVE_MIN := 1
const HARDCODED_WAVE_MAX := 10
## Interim oscillation ruling: no dead band is invented.
## Eligibility surfaces reset below the threshold and
## every recrossing re-fires eligibility; granted
## nobles, titles and features latch and are never
## revoked by a dip. Both halves are project-chosen
## until staged genuine evidence pins them.
const RESET_BELOW := [
	"siege_eligibility", "strange_mood",
]
const LATCHED := [
	"mayor", "captain_of_the_guard", "king",
	"hamlet_title", "village_title", "town_title",
	"city_title", "metropolis_title",
	"current_game_features", "landholder_population",
]

const HAZARDS := {
	"trigger_firing_at_count_minus_1":
		"repaired_inclusive_minimum_exact_count_only",
	"exact_count_excluded_off_by_one":
		"faithful_preserved_at_least_and_reaches_include_exact",
	"oscillation_refiring_without_a_row":
		"repaired_no_dead_band_eligibility_resets_grants_latch",
	"migrant_wave_exceeding_cap_silently":
		"faithful_preserved_cap_stops_immigration_excess_named",
	"cap_overflow_fate_unstated":
		"repaired_deferred_quantity_named_never_wraparound",
	"falling_below_revoking_granted_noble_or_feature":
		"repaired_latched_grant_retained_interim",
}

var fired: Dictionary = {}
var population := 0
var population_cap := 200
var strict_population_cap := 220
var deferred_migrants := 0
var fire_counts: Dictionary = {}


static func _possible(surface: String, form: String) -> bool:
	return (POSSIBLE.get(surface, []) as Array).has(form)


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for surface in SURFACES:
		for form in BOUNDARY_FORMS:
			rows += 1
			if _possible(surface, form):
				possible += 1
	return {
		"surfaces": SURFACES.size(),
		"boundary_forms": BOUNDARY_FORMS.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
		"thresholds": THRESHOLDS.size(),
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not BOUNDARY_FORMS.has(form):
		return {}
	var possible := _possible(surface, form)
	return {
		"surface": surface,
		"boundary_form": form,
		"possible": possible,
		"subject_value_class":
			surface if possible else "impossible",
		"threshold_value_unit":
			"citizens_inclusive_minimum_or_cap"
			if possible else "impossible",
		"behaviour_below":
			"not_qualified_or_wave_admitted_below_cap"
			if possible else "impossible",
		"behaviour_exactly_at":
			"exact_count_qualifies_or_cap_reached_stops"
			if possible else "impossible",
		"behaviour_above":
			"qualified_or_excess_deferred_named"
			if possible else "impossible",
		"approach_from_below":
			"growth_birth_migration_return_fires_at_exact"
			if possible else "impossible",
		"approach_from_above":
			"loss_death_departure_eligibility_resets_grant_latches"
			if possible else "impossible",
		"boundary_ownership":
			"single_owner_citizen_boundary"
			if possible else "impossible",
		"overflow_fate_discarded_quantity":
			"deferred_quantity_named_no_wraparound_no_truncation"
			if possible else "impossible",
		"rounding_percentage_ratio":
			"no_rounding_integer_citizen_counts"
			if possible else "impossible",
		"hysteresis_dead_band":
			"no_dead_band_in_words_reset_value_is_threshold"
			if possible else "impossible",
		"feedback_surface":
			"fired_latched_or_reset_with_exact_count_shown"
			if possible else "impossible",
		"save_load_retire_mode_survival":
			"fired_latched_reset_and_deferred_as_saved_no_refire_on_load"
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
	if int(c["rows"]) != 20 or int(c["possible_rows"]) != 10 \
			or int(c["impossible_rows"]) != 10:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in BOUNDARY_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["behaviour_exactly_at"]) == "" \
					or str(r["overflow_fate_discarded_quantity"]) == "":
				problems.append("row_" + surface)
				return problems
	for name in THRESHOLDS:
		if int(THRESHOLDS[name]) <= 0:
			problems.append("threshold_" + name)
	if _possible("migrant_wave", "latch") \
			or _possible("feature_unlock", "cap") \
			or _possible("population_trigger", "saturation"):
		problems.append("boundary_forms_distinct")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"trigger_at_threshold_minus_1_exact_and_plus_1",
			"approach_by_growth_and_by_loss_both_ruled",
			"oscillation_recrossing_eligibility_and_latch",
			"migrant_wave_at_cap_minus_1_cap_and_cap_plus_1",
			"strict_cap_babies_and_monarch_exception",
			"unlock_falling_back_below_count_latched"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"trigger_never_fires_at_count_minus_1",
				"exact_count_never_excluded_unrowed",
				"wave_never_exceeds_cap_without_named_exception",
				"overflow_never_wraparound_or_silent_truncation",
				"load_never_refires_or_revives_a_trigger",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


## Pure edge reading: below, exactly at and above are
## 3 separate answers; the exact inclusive count
## qualifies and count minus 1 never does.
static func edge_reading(name: String, count: int) -> Dictionary:
	if not THRESHOLDS.has(name):
		return {"standing": "refused_unknown_threshold"}
	var threshold := int(THRESHOLDS[name])
	return {
		"standing": "read",
		"threshold": threshold,
		"count": count,
		"position": "below" if count < threshold else (
			"exactly_at" if count == threshold else "above"),
		"qualifies": count >= threshold,
		"inclusive": true,
	}


## Set population and evaluate every threshold. Growth
## to the exact count fires; falling below resets
## eligibility surfaces with no dead band, so a later
## recrossing re-fires, while granted nobles, titles
## and features latch and survive the dip. Approach
## direction is recorded per firing.
func set_population(count: int, approach: String) -> Dictionary:
	if count < 0 or approach not in [
			"growth_birth", "growth_migration",
			"growth_return", "loss_death",
			"loss_departure", "initial"]:
		return {"standing": "refused_count_or_approach"}
	var previous := population
	population = count
	var newly_fired: Array = []
	var reset: Array = []
	for name in THRESHOLDS:
		var threshold := int(THRESHOLDS[name])
		if count >= threshold and not bool(fired.get(name, false)):
			fired[name] = true
			fire_counts[name] = int(fire_counts.get(name, 0)) + 1
			newly_fired.append(name)
		elif count < threshold and bool(fired.get(name, false)) \
				and RESET_BELOW.has(name):
			fired[name] = false
			reset.append(name)
	return {
		"standing": "recorded",
		"previous": previous,
		"population": population,
		"approach": approach,
		"newly_fired": newly_fired,
		"reset": reset,
		"latched_retained": _latched_below(count),
		"dead_band": "none_no_dead_band_reset_at_threshold",
	}


func _latched_below(count: int) -> Array:
	var retained: Array = []
	for name in LATCHED:
		if bool(fired.get(name, false)) \
				and count < int(THRESHOLDS[name]):
			retained.append(name)
	return retained


func trigger_state(name: String) -> Dictionary:
	if not THRESHOLDS.has(name):
		return {"standing": "refused_unknown_threshold"}
	return {
		"standing": "read",
		"threshold": int(THRESHOLDS[name]),
		"population": population,
		"fired": bool(fired.get(name, false)),
		"fire_count": int(fire_counts.get(name, 0)),
		"form": "latched_grant" if LATCHED.has(name)
			else "eligibility_resets_below_no_dead_band",
	}


## Migrant wave against the cap. At the cap immigration
## stops entirely, hardcoded waves included; 1 short of
## the cap admits a single migrant; excess past the cap
## is deferred with its quantity named, never admitted
## silently, truncated without a count or wrapped
## around. Monarch arrival and the mountainhome wave
## are the genuine named cap exceptions.
func admit_wave(wave_size: int, exception: String = "") -> Dictionary:
	if wave_size < 0:
		return {"standing": "refused_negative_wave"}
	if exception not in ["", "monarch_arrival",
			"mountainhome_wave"]:
		return {"standing": "refused_unknown_exception"}
	var room := maxi(0, population_cap - population)
	var admitted := wave_size if exception != "" \
		else mini(wave_size, room)
	var deferred := wave_size - admitted
	deferred_migrants += deferred
	population += admitted
	return {
		"standing": "admitted" if deferred == 0
			else "partially_deferred_at_cap",
		"wave_size": wave_size,
		"admitted": admitted,
		"deferred": deferred,
		"deferred_total": deferred_migrants,
		"population": population,
		"population_cap": population_cap,
		"exception": exception if exception != ""
			else "none_cap_applies",
		"overflow_fate":
			"deferred_to_later_wave_quantity_named",
	}


## Hardcoded first waves: minimum 1, maximum 10,
## unaffected by wealth, but still stopped by the cap.
func hardcoded_wave(requested: int) -> Dictionary:
	if requested < HARDCODED_WAVE_MIN:
		return {"standing": "refused_below_hardcoded_minimum",
			"minimum": HARDCODED_WAVE_MIN}
	var clamped := mini(requested, HARDCODED_WAVE_MAX)
	var result := admit_wave(clamped)
	result["hardcoded_maximum"] = HARDCODED_WAVE_MAX
	result["clamped_from"] = requested
	return result


## Births: POPULATION_CAP alone never blocks babies;
## only STRICT_POPULATION_CAP does, at its exact count.
func birth_permitted() -> Dictionary:
	return {
		"standing": "read",
		"population": population,
		"population_cap_blocks_babies": false,
		"strict_population_cap": strict_population_cap,
		"permitted": population < strict_population_cap,
	}


func save_state() -> Dictionary:
	return {
		"population": population,
		"population_cap": population_cap,
		"strict_population_cap": strict_population_cap,
		"fired": fired.duplicate(true),
		"fire_counts": fire_counts.duplicate(true),
		"deferred_migrants": deferred_migrants,
	}


## Reload preserves fired, latched and reset state and
## the deferred quantity as saved, without re-firing a
## trigger on load or recounting across the edge.
func load_state(state: Dictionary) -> void:
	population = int(state.get("population", 0))
	population_cap = int(state.get("population_cap", 200))
	strict_population_cap = int(
		state.get("strict_population_cap", 220))
	fired = (state.get("fired", {}) as Dictionary).duplicate(true)
	fire_counts = (state.get("fire_counts", {}) as Dictionary) \
		.duplicate(true)
	deferred_migrants = int(state.get("deferred_migrants", 0))
