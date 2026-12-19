extends RefCounted
## Prompt 19.31 sole owner: stocks pooling-loss / exemplar
## contract -- the scale layer 19.12 leaves unruled. 19.12 owns
## categories/aggregation, 19.11 expansion furniture, 19.19
## aggregate identity, 19.23 material equivalence, 19.27
## retirement: cited, never restated. Scale-tier fields cite
## the Prompt 70.26 template (grain, cadence tier,
## materialisation/dematerialisation trigger, loss ledger,
## count-versus-individual boundary, conservation equation);
## no rival tier vocabulary is minted and no cadence re-derived.
## Classic surface pinned by 19.7/19.11 genuine captures:
## grouped = 91 category white/red counts only, Tab single =
## individual item rows. There is no pooled simulation state
## behind the count in this build: counts are DERIVED from
## individuals at read time (19.16 live recount), expansion
## exemplars are the individuals themselves in stable-ID order
## (19.19), and display aggregation never pools, merges or
## mutates simulated items. Every scale cell below is interim,
## candidate, project-chosen, non-classic behind
## VERIFY-34.12-scale; consumers report PARTIAL naming it.
const Agg19 = preload("res://scripts/stocks_aggregation.gd")
const Ident19 = preload("res://scripts/stocks_aggregate_identity.gd")
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const REGISTER_IDS := ["VERIFY-34.12-scale"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE := "Prompt 70.26 scale-tier template cited"
const TRANSITIONS := ["aggregation", "row_expansion", "collapse",
	"item_mutation_while_expanded", "count_refresh"]
# Distinctions grouped display collapses (display-lost only;
# simulation keeps every field on the individual).
const DISPLAY_LOST := ["quality", "wear", "ownership",
	"location", "contaminant", "material", "decoration",
	"named_artifact_identity"]
# Kept as sub-rows: the white/red split is the only grouped
# distinction (19.7); single mode splits every individual.
const KEPT_SUBROWS := ["usable_white", "unusable_red"]
const HAZARDS := [
	["count_disagrees_with_itemised_reality", "repaired",
		"count derived from individuals at read time, no maintained counter to drift; reconcile() proves equality"],
	["expansion_exemplars_unstable_between_opens", "repaired",
		"exemplars are all individuals in stable-ID order, identical every open for identical stock"],
	["display_aggregation_pools_simulated_items", "repaired",
		"aggregation is display-only and never mutates, merges or pools input items (19.12)"],
]

static func _qty(it: Dictionary) -> int:
	return maxi(1, int(it.get("stack_count", it.get("count", 1))))

static func census() -> Array:
	# 91 categories x 5 transitions; no class inherits another
	# class's grain: each row names its own category. None of
	# the five transitions is impossible for a stocks category
	# (empty categories aggregate/expand/collapse/refresh to
	# None/empty; mutation of an absent item is refused by
	# identity guard, printed in that row).
	var out: Array = []
	for c in Stocks19.CATEGORIES:
		for tr in TRANSITIONS:
			out.append(row_for(str(c[0]), tr))
	return out

static func row_for(label: String, transition: String) -> Dictionary:
	var known := false
	for c in Stocks19.CATEGORIES:
		if str(c[0]) == label:
			known = true
	if not known or not TRANSITIONS.has(transition):
		return {}
	var before := ""
	var after := ""
	var trigger := ""
	var remainder := ""
	match transition:
		"aggregation":
			before = "full_individuals"
			after = "count_white_red"
			trigger = "stocks_screen_open_or_mode_grouped_19.11"
			remainder = "retained_as_individuals_in_simulation_count_is_view_only"
		"row_expansion":
			before = "count_white_red"
			after = "named_individuals_all_members"
			trigger = "Tab_single_mode_19.11"
			remainder = "none_unexpanded_every_member_materialised_as_row"
		"collapse":
			before = "named_individuals_all_members"
			after = "count_white_red"
			trigger = "Tab_grouped_mode_19.11"
			remainder = "retained_as_individuals_in_simulation_rows_discarded_view_only"
		"item_mutation_while_expanded":
			before = "named_individuals_all_members"
			after = "named_individuals_all_members_mutated_in_place"
			trigger = "m_f_d_h_flag_or_external_mutation_19.11"
			remainder = "other_members_unchanged_absent_id_refused_no_retarget_19.19"
		"count_refresh":
			before = "count_white_red"
			after = "count_white_red_rederived"
			trigger = "screen_open_mode_toggle_precision_change_19.16"
			remainder = "retained_as_individuals_in_simulation_no_counter_carried"
	return {
		"category": label, "transition": transition,
		"representation_before": before,
		"representation_after": after,
		# Full 70.26 tuple, cited not redefined.
		"template": TEMPLATE,
		"grain": "category_count_grouped_individual_single",
		"cadence_tier": "cited_70.26_no_rate_claimed_here",
		"materialisation_trigger": trigger,
		"dematerialisation_trigger":
			"collapse_or_screen_close_view_only",
		"loss_ledger": "display_lost:" + ",".join(DISPLAY_LOST)
			+ ";simulation_lost:none",
		"count_vs_individual_boundary":
			"grouped_count_single_individual_no_pooled_quantity",
		"conservation_equation":
			"materialised_units+remainder_units+losses(0)=starting_units",
		"distinctions_kept_subrows": KEPT_SUBROWS.duplicate(),
		"distinctions_display_lost": DISPLAY_LOST.duplicate(),
		"count_source": "derived_from_individuals_at_read_19.16_no_maintained_counter",
		"reconciliation": "reconcile()_white+red=sum_member_qty",
		"exemplar_rule": "all_members_stable_id_order_19.19_no_sampling",
		"remainder_fate": remainder,
		"fields_fixed_before": ["id", "kind", "material"],
		"fields_sampled_at_transition": [],
		"sampling": "none_no_sampling_moment_or_stream",
		"fields_carried_through": ["all_simulation_fields"],
		"fields_discarded": ["view_rows_only_on_collapse"],
		"observation_changes_tuple": false,
		"observable": "grouped_white_red_count_or_single_item_rows_19.11",
		"detail_ceiling": "count_surface_counts_only_single_surface_individuals",
		"label": "candidate_interim_project_chosen_non_classic_VERIFY-34.12-scale",
	}

static func hazard_rows() -> Array:
	var out: Array = []
	for h in HAZARDS:
		out.append({"hazard": h[0], "ruling": h[1],
			"rule": h[2],
			"label": "candidate_interim_project_chosen_non_classic_VERIFY-34.12-scale"})
	return out

# Mechanical: derived count for one category + reconciliation
# against itemised reality. Input never mutated or pooled.
static func reconcile(items: Array, label: String) -> Dictionary:
	var agg: Dictionary = Agg19.aggregate(items)
	var row: Dictionary = {}
	for r in agg["rows"]:
		if str(r["label"]) == label:
			row = r
	if row.is_empty():
		return {"ok": false, "reason": "unknown_category"}
	var member_units := 0
	var members := 0
	for it in items:
		if Agg19.primary_category(it) == label:
			member_units += _qty(it)
			members += 1
	var white := int(row["white"])
	var red := int(row["red"])
	return {"ok": true, "category": label, "white": white,
		"red": red, "total": white + red,
		"member_units": member_units, "members": members,
		"losses": 0,
		"conserved": white + red + 0 == member_units,
		"count_source": "derived_from_individuals"}

# Expansion exemplars: every member, stable-ID order, same
# every open. Collapse is view-only; re-expansion identical
# unless stock actually changed.
static func expand(items: Array, label: String) -> Array:
	return Ident19.single_rows(items, label)

static func collapse(expanded: Array) -> Dictionary:
	# View rows discarded; simulation individuals untouched.
	var units := 0
	for r in expanded:
		units += int(r.get("qty", 1))
	return {"representation": "count", "units": units,
		"rows_discarded": expanded.size(),
		"simulation_mutated": false}

# Mutation while expanded: flag flips on the named individual
# only; absent ID refused, never retargeted to a neighbour.
static func mutate_expanded(items: Array, item_id: int,
		field: String, value: bool) -> Dictionary:
	if field not in ["forbidden", "dump", "melt", "hide"]:
		return {"ok": false, "reason": "unknown_field",
			"items": items}
	var out: Array = []
	var found := false
	for it in items:
		var copy: Dictionary = it.duplicate(true)
		if int(it.get("id", 0)) == item_id and item_id != 0:
			copy[field] = value
			found = true
		out.append(copy)
	if not found:
		return {"ok": false,
			"reason": "absent_id_refused_no_retarget",
			"items": items}
	return {"ok": true, "items": out, "mutated_id": item_id}

static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS.duplicate()}

static func validate() -> Array:
	var errs: Array = []
	var cs := census()
	if cs.size() != 91 * TRANSITIONS.size():
		errs.append("census_%d" % cs.size())
	var seen := {}
	for r in cs:
		var key := str(r["category"]) + "|" + str(r["transition"])
		if seen.has(key):
			errs.append("dup_" + key)
		seen[key] = true
		for f in ["grain", "cadence_tier",
				"materialisation_trigger",
				"dematerialisation_trigger", "loss_ledger",
				"count_vs_individual_boundary",
				"conservation_equation", "count_source",
				"exemplar_rule", "remainder_fate",
				"observable", "detail_ceiling"]:
			if str(r.get(f, "")) == "":
				errs.append("blank_" + f)
		if r["observation_changes_tuple"]:
			errs.append("observation_changes")
	if hazard_rows().size() != 3:
		errs.append("hazards")
	for h in hazard_rows():
		if str(h["ruling"]) not in ["faithful_preserved",
				"repaired"]:
			errs.append("hazard_ruling")
	if not row_for("Nope", "aggregation").is_empty() \
			or not row_for("Bars", "nope").is_empty():
		errs.append("unknown_not_refused")
	return errs
