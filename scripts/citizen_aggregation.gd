class_name CitizenAggregation
extends RefCounted

## Prompt 17.23 sole owner: citizen aggregation forms --
## population composition, household/squad rollups and
## wealth attribution. Prompt 17.22 owns the host surface
## and is cited, restated none and not edited; neighbours
## 17.21 and 17.22 are cited and not re-audited;
## aggregation records cite the single Prompt 70.41
## template and never redefine it; subordinate registers
## 140.26 and 444.23 are cited by label only.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Status -- the population display indicates the
## number of dwarves in the fortress and their
## occupations, and only the dwarves' most skilled
## occupation counts for this screen, so the occupation
## breakdown is a single-attribution partition; military
## dwarves on the right hand side are only those
## currently active in the military. Created wealth is
## the total value of goods that currently exist in the
## fortress that you have created and have not exported,
## shown only with a broker with appraisal; imports are
## the total value of foreign made goods in the fortress
## including clothes brought in by immigrants and
## equipment dropped by dead invaders, and exports are
## the total value of fortress-made goods traded to
## other civilizations, so fortress wealth is a sum over
## goods, not a sum over citizens, and a bought item
## worth 50 made into a bag worth 100 moves imports down
## 50 and fortress wealth up 100, then exporting it moves
## fortress wealth down 100 and exports up 100. Squad --
## no more than ten can be assigned to any one squad and
## when you add a dwarf to one squad they will be removed
## from another, so squad membership is exclusive.
## Burrow -- citizens can be assigned to 0, 1, or multiple
## burrows, a citizen in multiple burrows can accept jobs
## and items from all of them, and citizens not assigned
## to any active burrow ignore burrow designations, so
## burrow subtotals overlap and need not sum to
## population. Citizenship and Visitor -- starting seven
## and migrants are citizens, visitors are listed in
## Others and labelled Guest, long-term residents are
## added to the citizens list when accepted and may apply
## for citizenship after about 2 years, rescued prisoners
## become citizens, and the visitor cap does not count
## long-term residents.
##
## PARTIAL: the counted member set at the exact moment,
## household membership overlap, shared or household
## property attribution, average-wealth denominator and
## display rounding, decomposition loss and recomposition
## fidelity, and whether any displayed total ever drifts
## from member truth are not staged in genuine 0.47.05,
## so those rows are interim and project-chosen,
## non-classic, behind the 1 open row
## VERIFY-46.23-17-23-aggregation. The genuine-pinned
## exclusive squad with maximum 10, burrow assignment to
## 0, 1 or multiple burrows, most-skilled-occupation-only
## display, created wealth as a sum over created goods
## still present with imports and exports separate, and
## visitors outside the citizens list are kept faithful
## and never silently repaired. Owner not yet wired live
## into the fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.23"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-46.23-17-23-aggregation"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.41"
const HOST_CITED := "17.22"
const NEIGHBOURS_CITED: Array[String] = ["17.21", "17.22"]
const REGISTERS_CITED: Array[String] = ["140.26", "444.23"]

const SURFACES: Array[String] = [
	"population_total", "household_composition",
	"squad_burrow_subtotals", "per_citizen_wealth_rollups",
]
const AGGREGATION_FORMS: Array[String] = [
	"whole_part_relation", "sum", "average",
	"weighted_rollup", "maximum_minimum", "count",
	"emergent_total", "shared_member_attribution",
]
## Possible rows, printed; every other surface by form
## pair prints as impossible, never omitted. Population
## is a count of a named member set with a category sum
## and shared-member attribution stated; households and
## squad/burrow wholes add average size and largest or
## smallest whole; wealth carries every form, including
## the emergent fortress figure derived from goods.
const POSSIBLE := {
	"population_total": [
		"whole_part_relation", "sum", "count",
		"shared_member_attribution",
	],
	"household_composition": [
		"whole_part_relation", "sum", "average",
		"maximum_minimum", "count",
		"shared_member_attribution",
	],
	"squad_burrow_subtotals": [
		"whole_part_relation", "sum", "average",
		"maximum_minimum", "count",
		"shared_member_attribution",
	],
	"per_citizen_wealth_rollups": [
		"whole_part_relation", "sum", "average",
		"weighted_rollup", "maximum_minimum", "count",
		"emergent_total", "shared_member_attribution",
	],
}
## Counted member set, in words: citizens, children and
## long-term residents are in; visitors, prisoners, the
## absent and the dead are out. Rescued prisoners who
## become citizens enter as citizens, never as prisoners.
const COUNTED_KINDS: Array[String] = [
	"citizen", "child", "long_term_resident",
]
const EXCLUDED_KINDS: Array[String] = [
	"visitor", "prisoner", "absent", "dead",
]
const SQUAD_MAXIMUM := 10

const HAZARDS := {
	"subtotals_each_claiming_to_sum_to_population":
		"repaired_overlap_and_remainder_printed_never_claimed",
	"citizen_in_no_whole_dropped":
		"repaired_remainder_named_in_every_breakdown",
	"average_wealth_unstated_denominator":
		"repaired_denominator_is_counted_citizens_named",
	"fortress_wealth_emergent_without_derivation":
		"faithful_preserved_sum_over_goods_divergence_derived",
	"shared_property_double_counted":
		"repaired_counted_once_in_fortress_split_by_rule",
	"display_drifting_from_member_truth":
		"repaired_display_equals_member_truth_or_divergence_printed",
}

var citizens: Dictionary = {}
var fortress_goods: Dictionary = {
	"held_worn_created": 0,
	"unclaimed_created": 0,
	"architecture_created": 0,
	"imports_foreign": 0,
	"exports_traded": 0,
}


static func _possible(surface: String, form: String) -> bool:
	return (POSSIBLE.get(surface, []) as Array).has(form)


static func census() -> Dictionary:
	var rows := 0
	var possible := 0
	for surface in SURFACES:
		for form in AGGREGATION_FORMS:
			rows += 1
			if _possible(surface, form):
				possible += 1
	return {
		"surfaces": SURFACES.size(),
		"aggregation_forms": AGGREGATION_FORMS.size(),
		"rows": rows,
		"possible_rows": possible,
		"impossible_rows": rows - possible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 6,
		"counted_kinds": COUNTED_KINDS.size(),
		"excluded_kinds": EXCLUDED_KINDS.size(),
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not AGGREGATION_FORMS.has(form):
		return {}
	var possible := _possible(surface, form)
	return {
		"surface": surface,
		"aggregation_form": form,
		"possible": possible,
		"whole_member_classes":
			surface + "_over_counted_citizens"
			if possible else "impossible",
		"member_set_exclusions":
			"citizens_children_long_term_residents_in_visitors_prisoners_absent_dead_out"
			if possible else "impossible",
		"shared_member_double_counting":
			"squad_exclusive_burrow_and_household_overlap_named_never_summed_to_population"
			if possible else "impossible",
		"attribution_entry_exit_transfer":
			"birth_death_arrival_departure_reassignment_move_count_and_wealth_exactly"
			if possible else "impossible",
		"emergent_versus_summed":
			"fortress_wealth_sum_over_goods_divergence_from_citizen_sum_derived"
			if possible else "impossible",
		"decomposition_recomposition":
			"member_decomposition_lossless_grouping_only_loss_named_recomposition_checked"
			if possible else "impossible",
		"display_versus_member_truth":
			"display_equals_member_truth_average_denominator_named_no_rounding_in_words"
			if possible else "impossible",
		"units_denominators":
			"citizens_for_counts_dwarf_bucks_for_wealth_denominator_counted_citizens"
			if possible else "impossible",
		"feedback_surface":
			"population_subtotals_overlap_remainder_and_wealth_by_form_shown"
			if possible else "impossible",
		"save_load_retire_mode_survival":
			"membership_shared_attribution_and_rollups_as_saved_no_recount_of_departed_or_dead"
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
	if int(c["rows"]) != 32 or int(c["possible_rows"]) != 24 \
			or int(c["impossible_rows"]) != 8:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in AGGREGATION_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["member_set_exclusions"]) == "" \
					or str(r["shared_member_double_counting"]) == "":
				problems.append("row_" + surface)
				return problems
	if _possible("population_total", "average") \
			or _possible("household_composition", "emergent_total") \
			or _possible("squad_burrow_subtotals", "weighted_rollup") \
			or not _possible("per_citizen_wealth_rollups", "emergent_total"):
		problems.append("aggregation_forms_distinct")
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in [
			"member_in_one_whole_composed_decomposed_recomposed",
			"member_shared_across_two_wholes_overlap_named",
			"member_in_no_whole_remainder_never_dropped",
			"visitor_prisoner_absent_excluded_from_every_total",
			"wealth_sum_average_denominator_and_emergent_derivation",
			"entry_exit_transfer_and_save_load_without_recount"]:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"subtotals_never_each_claim_to_sum_to_population",
				"citizen_in_no_whole_never_dropped",
				"average_never_shown_without_denominator",
				"emergent_wealth_never_asserted_without_derivation",
				"shared_member_never_double_counted_or_dropped_unrowed",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func add_citizen(id: String, kind: String, wealth: int,
		occupation: String = "") -> Dictionary:
	if id == "" or citizens.has(id) or wealth < 0 \
			or not (COUNTED_KINDS.has(kind)
				or EXCLUDED_KINDS.has(kind)):
		return {"standing": "refused_citizen"}
	citizens[id] = {
		"kind": kind,
		"wealth": wealth,
		"occupation": occupation,
		"households": [],
		"squad": "",
		"burrows": [],
	}
	return {
		"standing": "recorded",
		"counted": COUNTED_KINDS.has(kind),
		"population": population_total(),
	}


func _counted(id: String) -> bool:
	return citizens.has(id) \
		and COUNTED_KINDS.has(str(citizens[id]["kind"]))


func population_total() -> int:
	var total := 0
	for id in citizens:
		if _counted(id):
			total += 1
	return total


## Composition by kind over the same counted set, with
## exclusions counted separately and never folded in.
func composition() -> Dictionary:
	var by_kind: Dictionary = {}
	var excluded: Dictionary = {}
	for id in citizens:
		var kind := str(citizens[id]["kind"])
		if COUNTED_KINDS.has(kind):
			by_kind[kind] = int(by_kind.get(kind, 0)) + 1
		else:
			excluded[kind] = int(excluded.get(kind, 0)) + 1
	return {
		"population": population_total(),
		"by_kind": by_kind,
		"excluded": excluded,
		"member_set":
			"citizens_children_long_term_residents_in_visitors_prisoners_absent_dead_out",
	}


## Genuine single attribution: only the most skilled
## occupation counts, so occupation subtotals partition
## the counted population and sum to it exactly.
func occupation_counts() -> Dictionary:
	var counts: Dictionary = {}
	var unoccupied := 0
	for id in citizens:
		if not _counted(id):
			continue
		var occupation := str(citizens[id]["occupation"])
		if occupation == "":
			unoccupied += 1
		else:
			counts[occupation] = int(counts.get(occupation, 0)) + 1
	var subtotal_sum := unoccupied
	for occupation in counts:
		subtotal_sum += int(counts[occupation])
	return {
		"counts": counts,
		"no_occupation": unoccupied,
		"subtotal_sum": subtotal_sum,
		"population": population_total(),
		"sums_to_population": subtotal_sum == population_total(),
		"rule": "only_most_skilled_occupation_counts",
	}


func assign_household(id: String, household: String) -> Dictionary:
	if not citizens.has(id) or household == "":
		return {"standing": "refused_household"}
	var households: Array = citizens[id]["households"]
	if not households.has(household):
		households.append(household)
	return {"standing": "recorded", "households": households.duplicate()}


func assign_burrow(id: String, burrow: String) -> Dictionary:
	if not citizens.has(id) or burrow == "":
		return {"standing": "refused_burrow"}
	var burrows: Array = citizens[id]["burrows"]
	if not burrows.has(burrow):
		burrows.append(burrow)
	return {
		"standing": "recorded",
		"burrows": burrows.duplicate(),
		"rule": "citizens_assigned_to_0_1_or_multiple_burrows",
	}


## Genuine exclusivity: adding a dwarf to one squad
## removes them from another, and no squad holds more
## than 10. A full squad refuses without evicting.
func assign_squad(id: String, squad: String) -> Dictionary:
	if not citizens.has(id) or squad == "":
		return {"standing": "refused_squad"}
	var members := 0
	for other in citizens:
		if other != id and _counted(other) \
				and str(citizens[other]["squad"]) == squad:
			members += 1
	if members >= SQUAD_MAXIMUM:
		return {
			"standing": "refused_squad_full",
			"squad": squad,
			"maximum": SQUAD_MAXIMUM,
		}
	var previous := str(citizens[id]["squad"])
	citizens[id]["squad"] = squad
	return {
		"standing": "recorded",
		"squad": squad,
		"removed_from": previous,
		"members": members + 1,
	}


## One breakdown over the counted set. Subtotals, their
## sum, the deduplicated union, the overlap quantity and
## the in-no-whole remainder are all printed, so no
## breakdown can silently claim to sum to population
## while double-counting or dropping anyone.
func breakdown(whole_kind: String) -> Dictionary:
	if whole_kind not in ["household", "squad", "burrow"]:
		return {"standing": "refused_whole_kind"}
	var subtotals: Dictionary = {}
	var union: Dictionary = {}
	var remainder: Array = []
	for id in citizens:
		if not _counted(id):
			continue
		var wholes: Array = []
		if whole_kind == "household":
			wholes = citizens[id]["households"]
		elif whole_kind == "burrow":
			wholes = citizens[id]["burrows"]
		elif str(citizens[id]["squad"]) != "":
			wholes = [str(citizens[id]["squad"])]
		if wholes.is_empty():
			remainder.append(id)
		for whole in wholes:
			subtotals[whole] = int(subtotals.get(whole, 0)) + 1
			union[id] = true
	var subtotal_sum := 0
	var largest := 0
	var smallest := 0
	for whole in subtotals:
		subtotal_sum += int(subtotals[whole])
		largest = maxi(largest, int(subtotals[whole]))
		smallest = int(subtotals[whole]) if smallest == 0 \
			else mini(smallest, int(subtotals[whole]))
	return {
		"standing": "read",
		"whole_kind": whole_kind,
		"subtotals": subtotals,
		"subtotal_sum": subtotal_sum,
		"deduplicated": union.size(),
		"overlap": subtotal_sum - union.size(),
		"remainder_no_whole": remainder,
		"remainder_count": remainder.size(),
		"population": population_total(),
		"sums_to_population":
			subtotal_sum + remainder.size() == population_total()
			and subtotal_sum == union.size(),
		"largest_whole": largest,
		"smallest_whole": smallest,
		"average_whole_size_numerator": subtotal_sum,
		"average_whole_size_denominator": subtotals.size(),
	}


## Wealth over counted citizens only. The average keeps
## its denominator in words and as an exact fraction; an
## empty population shows no invented average figure.
func wealth_rollup() -> Dictionary:
	var total := 0
	var denominator := 0
	var maximum := 0
	var minimum := 0
	for id in citizens:
		if not _counted(id):
			continue
		var wealth := int(citizens[id]["wealth"])
		total += wealth
		denominator += 1
		maximum = maxi(maximum, wealth)
		minimum = wealth if denominator == 1 \
			else mini(minimum, wealth)
	return {
		"standing": "read",
		"citizen_wealth_sum": total,
		"denominator": denominator,
		"denominator_rule": "counted_citizens_only",
		"average_numerator": total,
		"average_denominator": denominator,
		"average_shown": denominator > 0,
		"maximum_citizen_wealth": maximum,
		"minimum_citizen_wealth": minimum,
		"unit": "dwarf_bucks",
	}


## Fortress wealth is a sum over goods, not citizens:
## created goods still present, with imports and exports
## separate. Divergence from the citizen sum is derived
## from unclaimed and architecture goods, never asserted.
func set_fortress_goods(goods: Dictionary) -> Dictionary:
	for key in goods:
		if not fortress_goods.has(key) or int(goods[key]) < 0:
			return {"standing": "refused_goods"}
	for key in goods:
		fortress_goods[key] = int(goods[key])
	return fortress_wealth()


func fortress_wealth() -> Dictionary:
	var created := int(fortress_goods["held_worn_created"]) \
		+ int(fortress_goods["unclaimed_created"]) \
		+ int(fortress_goods["architecture_created"])
	var citizen_sum := int(wealth_rollup()["citizen_wealth_sum"])
	return {
		"standing": "read",
		"created_wealth": created,
		"imports_foreign": int(fortress_goods["imports_foreign"]),
		"exports_traded": int(fortress_goods["exports_traded"]),
		"citizen_wealth_sum": citizen_sum,
		"divergence_from_citizen_sum": created - citizen_sum,
		"divergence_derivation":
			"unclaimed_created_plus_architecture_created_goods_not_held_by_citizens",
		"form": "sum_over_goods_not_sum_over_citizens",
	}


## Shared or household property is counted once in the
## fortress and split by rule across its households for
## attribution, remainder to the first household named,
## so attributed parts always recompose the whole value.
func shared_property(value: int, households: Array) -> Dictionary:
	if value < 0 or households.is_empty():
		return {"standing": "refused_shared_property"}
	var share := value / households.size()
	var attributed: Dictionary = {}
	for index in households.size():
		attributed[households[index]] = share
	attributed[households[0]] = int(attributed[households[0]]) \
		+ value - share * households.size()
	return {
		"standing": "read",
		"value": value,
		"counted_in_fortress": value,
		"attributed": attributed,
		"rule": "counted_once_split_equally_remainder_first_household",
	}


## Exit by death or departure removes every membership,
## so counts and wealth move exactly and the departed
## are never recounted by a later breakdown or load.
func remove_citizen(id: String, reason: String) -> Dictionary:
	if not citizens.has(id) \
			or reason not in ["death", "departure"]:
		return {"standing": "refused_removal"}
	var before_population := population_total()
	var before_wealth := int(wealth_rollup()["citizen_wealth_sum"])
	citizens.erase(id)
	return {
		"standing": "removed",
		"reason": reason,
		"population_before": before_population,
		"population_after": population_total(),
		"wealth_before": before_wealth,
		"wealth_after": int(wealth_rollup()["citizen_wealth_sum"]),
	}


## Decomposition to members is lossless; decomposition
## to grouping subtotals alone loses shared identity,
## and that loss is named rather than hidden.
func decompose() -> Dictionary:
	var members: Array = []
	for id in citizens:
		if _counted(id):
			members.append({
				"id": id,
				"kind": str(citizens[id]["kind"]),
				"wealth": int(citizens[id]["wealth"]),
				"occupation": str(citizens[id]["occupation"]),
				"households": (citizens[id]["households"] as Array).duplicate(),
				"squad": str(citizens[id]["squad"]),
				"burrows": (citizens[id]["burrows"] as Array).duplicate(),
			})
	return {
		"members": members,
		"population": population_total(),
		"citizen_wealth_sum": int(wealth_rollup()["citizen_wealth_sum"]),
		"member_decomposition_loss": "none_lossless_in_words",
		"grouping_only_loss":
			"shared_member_identity_lost_subtotals_alone_cannot_recompose_overlap",
	}


static func recompose(members: Array) -> Dictionary:
	var restored = load(
		"res://scripts/citizen_aggregation.gd").new()
	for member in members:
		restored.add_citizen(str(member["id"]),
			str(member["kind"]), int(member["wealth"]),
			str(member["occupation"]))
		for household in member["households"]:
			restored.assign_household(str(member["id"]), str(household))
		if str(member["squad"]) != "":
			restored.assign_squad(str(member["id"]), str(member["squad"]))
		for burrow in member["burrows"]:
			restored.assign_burrow(str(member["id"]), str(burrow))
	return {
		"population": restored.population_total(),
		"citizen_wealth_sum":
			int(restored.wealth_rollup()["citizen_wealth_sum"]),
		"household": restored.breakdown("household"),
		"squad": restored.breakdown("squad"),
		"burrow": restored.breakdown("burrow"),
		"fidelity": "totals_and_overlap_restored_from_members",
	}


func save_state() -> Dictionary:
	return {
		"citizens": citizens.duplicate(true),
		"fortress_goods": fortress_goods.duplicate(true),
	}


## Reload preserves membership, shared attribution and
## rollups as saved, without recounting the departed or
## dead, who are simply absent from the saved members.
func load_state(state: Dictionary) -> void:
	citizens = (state.get("citizens", {}) as Dictionary).duplicate(true)
	fortress_goods = (state.get("fortress_goods", fortress_goods) \
		as Dictionary).duplicate(true)
