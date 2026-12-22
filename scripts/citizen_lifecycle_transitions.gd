class_name CitizenLifecycleTransitions
extends RefCounted

## Prompt 17.18 sole owner: citizen lifecycle transitions --
## arrival, growth, appointment, death, ghost, memorial and
## residue. Prompt 17 owns the host surface and is cited,
## restated none and not edited; neighbours 19.50 and 62.95
## are cited and not re-audited; lifecycle records cite the
## single Prompt 70.36 template and never redefine it;
## subordinate registers 140.21 and 444.18 are cited by label
## only. The host is not edited.
##
## Genuine evidence first (DF2014 wiki, older-version pages):
## Age -- juveniles ages zero to one are considered babies,
## and must be carried about by their mothers; between the
## ages of one to twelve they are considered children, and
## can perform some limited tasks; and once they reach 12
## years of age, they are considered adults. The dwarf row
## gives age of adulthood 12, full size 12, death 150 to 170.
## Ghost -- in a dwarven fortress, dead dwarves have a chance
## of returning as ghosts if they are not properly buried or
## memorialized after their death; ghosts can be dismissed
## by burying the remains or by constructing, engraving and
## building slabs in memory of the deceased; if a ghost is
## put to rest and subsequently re-raised by deconstructing
## its coffin or slab, it will eventually return as a
## Murderous Ghost; burial puts a ghost to rest only when at
## least half, rounded up, of its remaining body parts are
## put in a burial receptacle, and at least one body part
## must be interred. Announcement -- minor announcements
## cover creatures and dwarves, and apparently ghosts as
## well, growing up and progressing from baby to child to
## adult, the raising of a ghost, and putting a dwarf and an
## associated ghost to rest with a memorial slab or a coffin.
## So classic really does row growth at 1 and 12, ghost
## arising from unburied and unmemorialised death, laying to
## rest by burial or slab, and re-raising when the coffin or
## slab is deconstructed.
##
## PARTIAL: the exact classic guards and residue for
## interrupted arrival, appointment removal, possessions,
## claims and relationships at death, and list removal are
## not staged in genuine 0.47.05, so those rows are interim
## and project-chosen, non-classic, behind the 1 open row
## VERIFY-41.23-17-18-lifecycle. The genuine-pinned growth
## ages, ghost arising, laying to rest and re-raising are
## kept faithful and never silently repaired. Owner not yet
## wired live into the fortress loop; no FULL claim, FULL
## remains 0.

const PROMPT_OWNER := "17.18"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-41.23-17-18-lifecycle"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.36"
const HOST_CITED := "17"
const NEIGHBOURS_CITED: Array[String] = ["19.50", "62.95"]
const REGISTERS_CITED: Array[String] = ["140.21", "444.18"]

const BABY_TO_CHILD_AGE := 1
const CHILD_TO_ADULT_AGE := 12

const STATES: Array[String] = [
	"arriving", "baby", "child", "adult", "appointed",
	"dead", "corpse", "ghost", "memorialised", "removed",
]
const TRANSITIONS: Array[String] = [
	"arrive", "grow", "appoint", "remove", "die",
	"haunt", "memorialise", "remove_from_lists",
]
## Possible rows, printed; every other state by transition
## pair prints as impossible, never omitted. Growth is
## baby to child and child to adult only, plus the genuine
## ghost who grows up; appointment is adult only and removal
## is appointed only; haunting is dead, corpse, or a
## memorialised citizen re-raised when the coffin or slab is
## deconstructed; removed is absorbing with no exit row.
const POSSIBLE := {
	"arriving": ["arrive", "die"],
	"baby": ["grow", "die"],
	"child": ["grow", "die"],
	"adult": ["appoint", "die"],
	"appointed": ["remove", "die"],
	"dead": ["haunt", "memorialise", "remove_from_lists"],
	"corpse": ["haunt", "memorialise", "remove_from_lists"],
	"ghost": ["grow", "memorialise"],
	"memorialised": ["haunt", "remove_from_lists"],
	"removed": [],
}
const SUCCESSOR := {
	"arriving:arrive": "baby_child_or_adult_by_age",
	"arriving:die": "dead_interrupted_arrival_never_listed_citizen",
	"baby:grow": "child",
	"baby:die": "dead",
	"child:grow": "adult",
	"child:die": "dead",
	"adult:appoint": "appointed",
	"adult:die": "dead",
	"appointed:remove": "adult",
	"appointed:die": "dead_office_vacated",
	"dead:haunt": "ghost",
	"dead:memorialise": "memorialised",
	"dead:remove_from_lists": "removed",
	"corpse:haunt": "ghost",
	"corpse:memorialise": "memorialised",
	"corpse:remove_from_lists": "removed",
	"ghost:grow": "ghost_grown_stage",
	"ghost:memorialise": "memorialised_laid_to_rest",
	"memorialised:haunt": "ghost_reraised_coffin_or_slab_deconstructed",
	"memorialised:remove_from_lists": "removed_memorial_object_remains",
}

## Hazards printed and ruled, never silently preserved or
## fixed, labelled interim while the verification row is open.
const HAZARDS := {
	"dead_citizen_retaining_live_claims":
		"repaired_live_claims_end_at_death_office_vacated",
	"ghost_persisting_past_laying_to_rest":
		"repaired_burial_or_slab_lays_ghost_to_rest_at_once",
	"growth_transition_skipping_residue":
		"repaired_single_step_growth_carry_change_clear_printed",
	"interrupted_arrival_listed_citizen_who_never_arrived":
		"repaired_dead_residue_only_never_citizen_listed",
	"memorialised_ghost_silently_repaired_away":
		"faithful_preserved_reraised_when_coffin_or_slab_deconstructed",
}

var citizens: Dictionary = {}


static func _possible(state: String, transition: String) -> bool:
	return (POSSIBLE.get(state, []) as Array).has(transition)


static func stage_for_age(age_years: int) -> String:
	if age_years < BABY_TO_CHILD_AGE:
		return "baby"
	if age_years < CHILD_TO_ADULT_AGE:
		return "child"
	return "adult"


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for state in STATES:
		for transition in TRANSITIONS:
			rows += 1
			if _possible(state, transition):
				possible += 1
	return {
		"states": STATES.size(),
		"transitions": TRANSITIONS.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
	}


static func row(state: String, transition: String) -> Dictionary:
	if not STATES.has(state) or not TRANSITIONS.has(transition):
		return {}
	var possible := _possible(state, transition)
	var key := state + ":" + transition
	return {
		"state": state,
		"transition": transition,
		"possible": possible,
		"entity_state_census":
			"citizen_state_" + state if possible else "impossible",
		"successor":
			str(SUCCESSOR.get(key, "impossible")) if possible
			else "impossible",
		"entry_guard":
			"rowed_guard_for_" + key if possible else "impossible",
		"exit_guard":
			"only_rowed_transitions_leave_" + state
			if possible else "impossible",
		"reversible_or_absorbing":
			("reversible_by_remove" if key == "appointed:remove"
				or key == "adult:appoint"
				else "absorbing_no_reversal_route_except_printed_reraise")
			if possible else "impossible",
		"interrupted_transition_fate":
			"part_done_state_named_resume_or_abandon_never_restore_whole"
			if possible else "impossible",
		"residue_ledger":
			"possessions_claims_relationships_list_presence_printed"
			if possible else "impossible",
		"possessions_residue":
			"carried_across_growth_and_appointment_dropped_at_death"
			if possible else "impossible",
		"claims_residue":
			"office_and_room_claims_end_at_death_or_removal_no_live_claim_on_dead"
			if possible else "impossible",
		"relationships_residue":
			"relationships_carry_across_and_persist_as_history_after_death"
			if possible else "impossible",
		"list_presence_residue":
			"citizens_while_living_dead_missing_after_death_none_when_removed"
			if possible else "impossible",
		"ghost_laying_to_rest_guard":
			"burial_half_remaining_parts_rounded_up_or_engraved_built_slab"
			if possible else "impossible",
		"interrupted_arrival_fate":
			"dead_corpse_and_possessions_residue_never_a_listed_citizen"
			if possible else "impossible",
		"feedback_surface":
			"stage_claims_possessions_relationships_and_residue_shown_as_rowed"
			if possible else "impossible",
		"save_load_mode_fate":
			"stage_appointment_corpse_ghost_memorial_preserved_no_age_advance_no_revive_no_laying_to_rest_on_reload"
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
	if int(c["rows"]) != 80 or int(c["possible_rows"]) != 20 \
			or int(c["impossible_rows"]) != 60:
		problems.append("census_counts")
	for state in STATES:
		for transition in TRANSITIONS:
			var r := row(state, transition)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["successor"]) == "" \
					or str(r["residue_ledger"]) == "":
				problems.append("row_" + state)
				return problems
	if stage_for_age(0) != "baby" or stage_for_age(1) != "child" \
			or stage_for_age(11) != "child" \
			or stage_for_age(12) != "adult":
		problems.append("growth_ages")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"arrival_then_growth_baby_child_adult_single_steps",
			"appointment_and_removal_claims_residue",
			"death_ends_live_claims_corpse_possessions_history",
			"ghost_arises_unmemorialised_laid_to_rest_by_slab",
			"interrupted_arrival_killed_at_edge_residue_only",
			"memorial_deconstructed_ghost_reraised_then_removed"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"dead_never_retains_live_claims",
				"ghost_never_persists_past_laying_to_rest",
				"growth_never_skips_repeats_or_reverses",
				"interrupted_arrival_never_a_listed_citizen",
				"absorbing_state_never_reverses_without_printed_route",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func _new_citizen(state: String, age_years: int,
		possessions: Array, relationships: Array) -> Dictionary:
	return {
		"state": state,
		"age_years": age_years,
		"possessions": possessions.duplicate(),
		"claims": [],
		"relationships": relationships.duplicate(),
		"office": "",
		"list_presence": "none",
		"labour": "none",
		"corpse_present": false,
		"memorial": "",
		"ghost_stage": "",
		"history": [state],
	}


func _labour_for(state: String) -> String:
	match state:
		"baby":
			return "none_carried_by_mother"
		"child":
			return "limited_tasks"
		"adult", "appointed":
			return "full"
	return "none"


## Arrival begins unlisted: an arriving migrant holds no
## citizen list presence and no live claims until the arrive
## guard fires.
func begin_arrival(id: String, age_years: int,
		possessions: Array = [],
		relationships: Array = []) -> Dictionary:
	if id == "" or citizens.has(id) or age_years < 0:
		return {"standing": "refused_duplicate_empty_or_age"}
	citizens[id] = _new_citizen("arriving", age_years,
		possessions, relationships)
	return {"standing": "arriving", "id": id}


## Birth enters as a baby citizen with the parent
## relationship recorded; no arrival state is fabricated.
func birth(id: String, parent_id: String) -> Dictionary:
	if id == "" or citizens.has(id):
		return {"standing": "refused_duplicate_or_empty"}
	var c := _new_citizen("baby", 0, [], [parent_id])
	c["list_presence"] = "citizens"
	c["labour"] = _labour_for("baby")
	citizens[id] = c
	return {"standing": "born_baby", "id": id}


func arrive(id: String) -> Dictionary:
	if not citizens.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var c: Dictionary = citizens[id]
	if str(c["state"]) != "arriving":
		return {"standing": "rejected_not_arriving"}
	var stage := stage_for_age(int(c["age_years"]))
	c["state"] = stage
	c["list_presence"] = "citizens"
	c["labour"] = _labour_for(stage)
	(c["history"] as Array).append(stage)
	citizens[id] = c
	return {"standing": "arrived", "state": stage}


## Growth is a single printed step at its genuine age guard:
## baby to child at 1, child to adult at 12, ghost stage
## likewise. Skipping, repeating and reversing are refused;
## possessions and relationships carry across, labour
## eligibility changes as rowed, list presence is unchanged.
func grow(id: String, age_years: int) -> Dictionary:
	if not citizens.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var c: Dictionary = citizens[id]
	var state := str(c["state"])
	if age_years < int(c["age_years"]):
		return {"standing": "rejected_age_reversal"}
	if state == "ghost":
		var from_stage := str(c["ghost_stage"])
		var to_stage := stage_for_age(age_years)
		if from_stage == "baby" and to_stage == "child" \
				or from_stage == "child" and to_stage == "adult":
			c["ghost_stage"] = to_stage
			c["age_years"] = age_years
			citizens[id] = c
			return {"standing": "ghost_grew", "state": "ghost",
				"ghost_stage": to_stage}
		return {"standing": "rejected_ghost_growth_guard"}
	var expected := ""
	if state == "baby" and age_years >= BABY_TO_CHILD_AGE \
			and age_years < CHILD_TO_ADULT_AGE:
		expected = "child"
	elif state == "child" and age_years >= CHILD_TO_ADULT_AGE:
		expected = "adult"
	else:
		return {"standing": "rejected_growth_guard_no_skip_repeat_reverse"}
	c["state"] = expected
	c["age_years"] = age_years
	c["labour"] = _labour_for(expected)
	(c["history"] as Array).append(expected)
	citizens[id] = c
	return {"standing": "grew", "state": expected,
		"labour": str(c["labour"])}


func appoint(id: String, office: String) -> Dictionary:
	if not citizens.has(id) or office == "":
		return {"standing": "rejected_unknown_or_office"}
	var c: Dictionary = citizens[id]
	if str(c["state"]) != "adult":
		return {"standing": "rejected_appointment_adult_only"}
	c["state"] = "appointed"
	c["office"] = office
	c["claims"] = ["office:" + office, "room:" + office]
	c["labour"] = _labour_for("appointed")
	(c["history"] as Array).append("appointed")
	citizens[id] = c
	return {"standing": "appointed", "office": office}


## Removal is the printed reversal of appointment: office
## and room claims clear, possessions and relationships
## carry back to the adult citizen.
func remove_appointment(id: String) -> Dictionary:
	if not citizens.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var c: Dictionary = citizens[id]
	if str(c["state"]) != "appointed":
		return {"standing": "rejected_not_appointed"}
	c["state"] = "adult"
	c["office"] = ""
	c["claims"] = []
	(c["history"] as Array).append("adult")
	citizens[id] = c
	return {"standing": "appointment_removed", "state": "adult"}


## Death is absorbing. Live claims end at once, an appointed
## office is vacated, possessions drop as corpse residue,
## relationships persist as history, and list presence moves
## to dead/missing. Death while arriving is the interrupted
## arrival: corpse and possessions residue only, never a
## citizen who was listed and never arrived.
func die(id: String) -> Dictionary:
	if not citizens.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var c: Dictionary = citizens[id]
	var state := str(c["state"])
	if state in ["dead", "corpse", "ghost", "memorialised",
			"removed"]:
		return {"standing": "rejected_already_dead_absorbing"}
	var interrupted := state == "arriving"
	c["state"] = "dead"
	c["office"] = ""
	c["claims"] = []
	c["labour"] = "none"
	c["corpse_present"] = true
	c["list_presence"] = "dead_missing"
	(c["history"] as Array).append(
		"dead_interrupted_arrival" if interrupted else "dead")
	citizens[id] = c
	return {"standing": "died", "state": "dead",
		"interrupted_arrival": interrupted,
		"live_claims": 0}


## The corpse is the physical residue successor of the dead
## list state; settling it changes no claims, possessions,
## relationships or list presence.
func settle_corpse(id: String) -> Dictionary:
	if not citizens.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var c: Dictionary = citizens[id]
	if str(c["state"]) != "dead":
		return {"standing": "rejected_not_dead"}
	c["state"] = "corpse"
	(c["history"] as Array).append("corpse")
	citizens[id] = c
	return {"standing": "corpse", "state": "corpse"}


## A ghost arises only from dead or corpse not properly
## buried or memorialised, or re-raises from memorialised
## when the coffin or slab is deconstructed, exactly as
## genuine. No other state haunts.
func haunt(id: String, memorial_deconstructed: bool = false) -> Dictionary:
	if not citizens.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var c: Dictionary = citizens[id]
	var state := str(c["state"])
	if state == "memorialised" and not memorial_deconstructed:
		return {"standing": "rejected_memorialised_at_rest"}
	if state not in ["dead", "corpse", "memorialised"]:
		return {"standing": "rejected_haunt_guard"}
	c["ghost_stage"] = stage_for_age(int(c["age_years"]))
	c["state"] = "ghost"
	c["memorial"] = ""
	c["claims"] = []
	c["list_presence"] = "dead_missing"
	(c["history"] as Array).append("ghost")
	citizens[id] = c
	return {"standing": "ghost_risen", "state": "ghost",
		"reraised": state == "memorialised"}


## Memorialisation lays a ghost to rest at once and records
## the memorial residue. Burial needs at least half, rounded
## up, of the remaining body parts interred and at least 1
## part; an engraved built slab needs no body part.
func memorialise(id: String, method: String,
		parts_interred: int = 0,
		parts_remaining: int = 0) -> Dictionary:
	if not citizens.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var c: Dictionary = citizens[id]
	if str(c["state"]) not in ["dead", "corpse", "ghost"]:
		return {"standing": "rejected_memorialise_guard"}
	if method == "burial":
		var needed := maxi(1, int(ceil(
			float(parts_remaining) / 2.0)))
		if parts_interred < needed:
			return {"standing": "rejected_burial_parts_guard",
				"needed": needed}
	elif method != "slab":
		return {"standing": "rejected_unknown_method"}
	c["state"] = "memorialised"
	c["memorial"] = method
	c["claims"] = []
	c["list_presence"] = "dead_missing"
	(c["history"] as Array).append("memorialised")
	citizens[id] = c
	return {"standing": "memorialised_laid_to_rest",
		"method": method}


## List removal ends list presence only: history,
## relationships and any memorial object remain as residue,
## and removed is absorbing with no exit transition.
func remove_from_lists(id: String) -> Dictionary:
	if not citizens.has(id):
		return {"standing": "rejected_unknown_citizen"}
	var c: Dictionary = citizens[id]
	if str(c["state"]) not in ["dead", "corpse", "memorialised"]:
		return {"standing": "rejected_remove_from_lists_guard"}
	c["state"] = "removed"
	c["list_presence"] = "none"
	c["claims"] = []
	(c["history"] as Array).append("removed")
	citizens[id] = c
	return {"standing": "removed", "state": "removed",
		"memorial_residue": str(c["memorial"])}


func citizen(id: String) -> Dictionary:
	if not citizens.has(id):
		return {}
	return (citizens[id] as Dictionary).duplicate(true)


func save_state() -> Dictionary:
	return {"citizens": citizens.duplicate(true)}


## Reload preserves stage, appointment, corpse, ghost and
## memorial distinctly: it never advances age, revives the
## dead or lays a ghost to rest.
func load_state(state: Dictionary) -> void:
	citizens = (state.get("citizens", {}) as Dictionary) \
		.duplicate(true)
