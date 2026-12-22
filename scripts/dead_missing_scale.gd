class_name DeadMissingScale
extends RefCounted

## Prompt 17.13 sole owner: the scale layer of dead/missing lists
## -- counted populations mixed with named individuals. Row exits
## are cited from Prompt 17.11 and status rights from 17.12, both
## restated none; scale-tier fields are cited from the Prompt
## 70.26 template and never redefined here, and no cadence is
## re-derived.
##
## Genuine evidence first (DF2014 wiki, older-version pages):
## Unit list -- the Dead/Missing list keeps tabs on everything
## that entered the map and did not leave, reports Deceased or
## Missing per named row (missing shown in the list at once, not
## a week later as with the announcement), and can run to
## hundreds or thousands of rows. Historical figure -- most
## population numbers are treated abstractly and only a small
## percentage is tracked explicitly as historical figures; all
## fortress citizens become historical figures as they appear,
## caravans and invasions can instantiate non-historical
## populations who may become historical on site, and wildlife
## is abstracted away unless named. Advanced world generation --
## culling unimportant historical figures (early deaths, no
## offspring, no named kills) makes Legends refer to them only
## as an unknown creature. So classic itself mixes 3 grains:
## named on-map rows, counted abstract populations, and culled
## figures with no name at all; no classic surface shows an
## abstract casualty as an invented named row.
##
## PARTIAL: exact promotion sampling, identity assignment when
## an abstract casualty materialises, and list/legends/pool
## reconciliation timing are not staged in genuine 0.47.05, so
## those rows are interim and project-chosen, non-classic,
## behind the 1 open row VERIFY-34.10-scale. Owner not yet wired
## live into the fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.13"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-34.10-scale"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.26"
const HOST_CITED := "17.11"

const CLASSES: Array[String] = [
	"on_map", "off_map_abstract", "historical", "culled",
]
const TRANSITIONS: Array[String] = [
	"counted_entry", "named_entry", "corpse_discovery",
	"ghost_manifestation", "memorialisation", "final_removal",
]
const REPRESENTATIONS: Array[String] = [
	"count", "named_individuals", "full_individuals",
	"pooled_quantity", "absent",
]

## Census: "class|transition" ->
## [possible, representation_before, representation_after,
##  list_entry_form, promotion_trigger, identity_source,
##  remainder_fate, detail_ceiling]
## Impossible rows print as impossible, never omitted. No class
## inherits another class's grain by default.
const ROWS := {
	# On-map deaths: everything that entered the map gets its own
	# named row; there is no counted on-map entry in classic.
	"on_map|counted_entry": [false, "absent", "absent",
		"none", "none", "none", "not_applicable", "none"],
	"on_map|named_entry": [true, "full_individuals",
		"named_individuals", "dead_missing_row", "entered_map",
		"the_unit_itself", "not_applicable", "individual"],
	"on_map|corpse_discovery": [true, "named_individuals",
		"named_individuals", "dead_missing_row_converted",
		"corpse_found_cited_17_11", "the_unit_itself",
		"not_applicable", "individual"],
	"on_map|ghost_manifestation": [true, "named_individuals",
		"named_individuals", "dead_missing_row_converted",
		"ghost_manifested_cited_17_11", "the_unit_itself",
		"not_applicable", "individual"],
	"on_map|memorialisation": [true, "named_individuals",
		"named_individuals", "memorial_record",
		"slab_or_burial_cited_17_11", "the_unit_itself",
		"not_applicable", "individual"],
	"on_map|final_removal": [true, "named_individuals", "absent",
		"none", "final_removal_cited_17_11", "the_unit_itself",
		"removed_count_retained", "none"],
	# Off-map abstract deaths: counted only. A named row needs a
	# pre-existing identity; invented identity is refused.
	"off_map_abstract|counted_entry": [true, "absent", "count",
		"count_line_only", "abstract_casualty_report",
		"none_counted", "retained_as_count", "count"],
	"off_map_abstract|named_entry": [false, "count", "count",
		"count_line_only", "none_without_identity",
		"none_invented_identity_refused", "retained_as_count",
		"count"],
	"off_map_abstract|corpse_discovery": [false, "count", "count",
		"count_line_only", "none_off_map_no_corpse",
		"none_counted", "retained_as_count", "count"],
	"off_map_abstract|ghost_manifestation": [false, "count",
		"count", "count_line_only", "none_off_map_no_ghost",
		"none_counted", "retained_as_count", "count"],
	"off_map_abstract|memorialisation": [false, "count", "count",
		"count_line_only", "none_no_named_subject",
		"none_counted", "retained_as_count", "count"],
	"off_map_abstract|final_removal": [true, "count", "absent",
		"none", "pool_retired", "none_counted",
		"removed_count_retained", "none"],
	# Historical deaths: explicitly tracked individuals, named in
	# legends; the counted remainder of their population belongs
	# to the abstract class, never double-counted here.
	"historical|counted_entry": [false, "absent", "absent",
		"none", "none", "none", "not_applicable", "none"],
	"historical|named_entry": [true, "full_individuals",
		"named_individuals", "legends_named_record",
		"became_historical_figure", "historical_figure_id",
		"not_applicable", "individual"],
	"historical|corpse_discovery": [true, "named_individuals",
		"named_individuals", "legends_named_record",
		"corpse_found_cited_17_11", "historical_figure_id",
		"not_applicable", "individual"],
	"historical|ghost_manifestation": [true, "named_individuals",
		"named_individuals", "legends_named_record",
		"ghost_manifested_cited_17_11", "historical_figure_id",
		"not_applicable", "individual"],
	"historical|memorialisation": [true, "named_individuals",
		"named_individuals", "memorial_record",
		"slab_or_burial_cited_17_11", "historical_figure_id",
		"not_applicable", "individual"],
	"historical|final_removal": [true, "named_individuals",
		"absent", "none", "final_removal_cited_17_11",
		"historical_figure_id", "removed_count_retained", "none"],
	# Culled deaths: identity destroyed by culling; legends can
	# say only an unknown creature. Nothing re-names them.
	"culled|counted_entry": [true, "named_individuals", "count",
		"unknown_creature_only", "culled_unimportant_figure",
		"destroyed_by_culling", "retained_as_count", "count"],
	"culled|named_entry": [false, "count", "count",
		"unknown_creature_only", "none_identity_destroyed",
		"destroyed_by_culling", "retained_as_count", "count"],
	"culled|corpse_discovery": [false, "count", "count",
		"unknown_creature_only", "none_identity_destroyed",
		"destroyed_by_culling", "retained_as_count", "count"],
	"culled|ghost_manifestation": [false, "count", "count",
		"unknown_creature_only", "none_identity_destroyed",
		"destroyed_by_culling", "retained_as_count", "count"],
	"culled|memorialisation": [false, "count", "count",
		"unknown_creature_only", "none_no_named_subject",
		"destroyed_by_culling", "retained_as_count", "count"],
	"culled|final_removal": [true, "count", "absent",
		"none", "pool_retired", "destroyed_by_culling",
		"removed_count_retained", "none"],
}

## Hazard rulings, candidate interim project-chosen non-classic:
## each hazard is repaired by refusal, never silently preserved.
const HAZARDS := {
	"abstract_death_as_invented_named_row": "repaired_refused",
	"double_counting_list_legends_pools": "repaired_refused",
	"promotion_changing_totals": "repaired_refused",
	"observation_minting_facts": "repaired_refused",
}

var pools: Dictionary = {} # class -> counted remainder (int)
var named: Dictionary = {} # identity -> {class, state}
var removed: Dictionary = {} # class -> finally removed (int)
var starting: Dictionary = {} # class -> total ever entered


static func row(cls: String, transition: String) -> Dictionary:
	var key := cls + "|" + transition
	if not ROWS.has(key):
		return {}
	var r: Array = ROWS[key]
	return {
		"class": cls, "transition": transition,
		"possible": bool(r[0]),
		"representation_before": str(r[1]),
		"representation_after": str(r[2]),
		"list_entry_form": str(r[3]),
		"promotion_trigger": str(r[4]),
		"identity_source": str(r[5]),
		"remainder_fate": str(r[6]),
		"detail_ceiling": str(r[7]),
		# Full scale-tier tuple, fields cited from Prompt 70.26,
		# never redefined; cadence cited, never re-derived.
		"grain": str(r[2]),
		"cadence_tier": "cited_from_70.26",
		"materialisation_trigger": str(r[4]),
		"dematerialisation_trigger":
			"final_removal" if transition == "final_removal"
			else "none_this_transition",
		"loss_ledger": _loss_ledger(cls, transition),
		"count_vs_individual_boundary": str(r[5]),
		"conservation_equation":
			"named + counted_remainder + removed = starting",
		"reconciliation": "list_legends_pools_share_one_ledger",
		"template_cited": TEMPLATE_CITED,
		"host_cited": HOST_CITED,
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID],
	}


static func _loss_ledger(cls: String, transition: String) -> String:
	if cls == "culled" and transition == "counted_entry":
		return "name, family, kill list and history destroyed; " \
			+ "only the count and unknown-creature form survive"
	if transition == "counted_entry":
		return "identity never existed at this grain; " \
			+ "no field is degraded, none may be invented"
	if transition == "final_removal":
		return "row removed; removed count retained so totals " \
			+ "still reconcile"
	return "no field destroyed; identity carried through"


static func census() -> Dictionary:
	var possible := 0
	for key in ROWS:
		if bool(ROWS[key][0]):
			possible += 1
	return {
		"classes": CLASSES.size(),
		"transitions": TRANSITIONS.size(),
		"rows": ROWS.size(), "possible_rows": possible,
		"impossible_rows": ROWS.size() - possible,
		"hazards": HAZARDS.size(), "vrf_rows": 1,
		"fixture_legs": 6,
	}


func _bump(d: Dictionary, cls: String, n: int) -> void:
	d[cls] = int(d.get(cls, 0)) + n


## Counted entry: abstract or culled casualties enter as a count
## only. On-map and historical counted entry is impossible.
func add_counted(cls: String, count: int) -> Dictionary:
	if not row(cls, "counted_entry").get("possible", false):
		return {"standing": "rejected_counted_entry_impossible"}
	if count <= 0:
		return {"standing": "rejected_nonpositive_count"}
	_bump(pools, cls, count)
	_bump(starting, cls, count)
	return {"standing": "counted", "class": cls,
		"remainder": int(pools[cls])}


## Named entry: one pre-existing identity, once only. A second
## row for the same identity is double-counting and is refused.
func add_named(cls: String, identity: String) -> Dictionary:
	if not row(cls, "named_entry").get("possible", false):
		return {"standing": "rejected_named_entry_impossible"}
	if identity.is_empty():
		return {"standing": "rejected_no_identity"}
	if named.has(identity):
		return {"standing": "rejected_duplicate_identity"}
	named[identity] = {"class": cls, "state": "listed"}
	_bump(starting, cls, 1)
	return {"standing": "named", "identity": identity}


## Promotion: counted casualties become named rows only against
## pre-existing identities (for example historical figure ids
## materialising on site). The pool falls by exactly the number
## promoted, so totals never change; invented or empty identity
## lists promote nothing.
func promote(cls: String, identities: Array) -> Dictionary:
	if cls != "off_map_abstract":
		return {"standing": "rejected_promotion_class"}
	if identities.is_empty():
		return {"standing": "rejected_no_identity_source"}
	for identity in identities:
		if str(identity).is_empty() or named.has(str(identity)):
			return {"standing": "rejected_duplicate_identity"}
	if identities.size() > int(pools.get(cls, 0)):
		return {"standing": "rejected_exceeds_remainder"}
	pools[cls] = int(pools[cls]) - identities.size()
	for identity in identities:
		named[str(identity)] = {"class": "historical",
			"state": "listed", "promoted_from": cls}
		# The member moves class ledger with the row: abstract
		# starting falls, historical starting rises, grand total
		# is conserved exactly.
		_bump(starting, cls, -1)
		_bump(starting, "historical", 1)
	return {"standing": "promoted", "count": identities.size(),
		"remainder": int(pools[cls])}


## Named-row transitions cited from Prompt 17.11: corpse found,
## ghost manifested, memorialised, finally removed. Counted
## members have no row to transition; that is refused, not
## silently promoted.
func transition_named(identity: String,
		transition: String) -> Dictionary:
	if not named.has(identity):
		return {"standing": "rejected_no_named_row"}
	var cls := str(named[identity]["class"])
	if not row(cls, transition).get("possible", false):
		return {"standing": "rejected_transition_impossible"}
	if transition == "final_removal":
		named.erase(identity)
		_bump(removed, cls, 1)
		return {"standing": "removed", "identity": identity}
	named[identity]["state"] = transition
	return {"standing": "converted", "identity": identity,
		"state": transition}


## Observation mints nothing: reading the surfaces returns a
## snapshot and changes no total, pool or row.
func observe() -> Dictionary:
	return totals()


func totals() -> Dictionary:
	var out := {}
	var grand := {"named": 0, "remainder": 0, "removed": 0,
		"starting": 0}
	for cls in CLASSES:
		var n := 0
		for identity in named:
			if str(named[identity]["class"]) == cls:
				n += 1
		var entry := {
			"named": n,
			"remainder": int(pools.get(cls, 0)),
			"removed": int(removed.get(cls, 0)),
			"starting": int(starting.get(cls, 0)),
		}
		entry["conserved"] = entry["named"] + entry["remainder"] \
			+ entry["removed"] == entry["starting"]
		out[cls] = entry
		for k in grand:
			grand[k] += int(entry[k])
	grand["conserved"] = grand["named"] + grand["remainder"] \
		+ grand["removed"] == grand["starting"]
	out["grand"] = grand
	return out


## Detail ceiling: a count-resolved surface shows counts only,
## never names finer than the grain that produced it.
func surface(cls: String) -> Dictionary:
	var t: Dictionary = totals()[cls]
	var names: Array[String] = []
	if cls in ["on_map", "historical"]:
		for identity in named:
			if str(named[identity]["class"]) == cls:
				names.append(str(identity))
	return {"class": cls, "named_rows": names,
		"count_line": int(t["remainder"]),
		"unknown_creature_only": cls == "culled"}


func save_state() -> Dictionary:
	return {"pools": pools.duplicate(), "named": named.duplicate(true),
		"removed": removed.duplicate(),
		"starting": starting.duplicate()}


func load_state(data: Dictionary) -> void:
	pools = (data.get("pools", {}) as Dictionary).duplicate()
	named = (data.get("named", {}) as Dictionary).duplicate(true)
	removed = (data.get("removed", {}) as Dictionary).duplicate()
	starting = (data.get("starting", {}) as Dictionary).duplicate()


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in ["counted_entry", "named_entry", "promotion",
			"corpse_ghost_memorial", "final_removal",
			"observation_no_mint"]:
		legs.append({
			"leg": leg, "fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"abstract death never an invented named row",
				"same identity never counted twice",
				"promotion never changes the grand total",
				"observation never mints a row or count",
				"culled figure never re-named",
				"count surface never shows names",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if ROWS.size() != CLASSES.size() * TRANSITIONS.size():
		errs.append("census %d" % ROWS.size())
	for cls in CLASSES:
		for transition in TRANSITIONS:
			var r := row(cls, transition)
			if r.is_empty():
				errs.append("missing %s|%s" % [cls, transition])
				continue
			for field in ["grain", "cadence_tier",
					"materialisation_trigger",
					"dematerialisation_trigger", "loss_ledger",
					"count_vs_individual_boundary",
					"conservation_equation", "list_entry_form",
					"identity_source", "remainder_fate",
					"detail_ceiling", "reconciliation"]:
				if str(r.get(field, "")).is_empty():
					errs.append("%s|%s missing %s"
						% [cls, transition, field])
			if not REPRESENTATIONS.has(
					str(r["representation_before"])) \
					or not REPRESENTATIONS.has(
						str(r["representation_after"])):
				errs.append("%s|%s representation"
					% [cls, transition])
	var c := census()
	if int(c["possible_rows"]) != 14 \
			or int(c["impossible_rows"]) != 10:
		errs.append("possible split %s" % str(c))
	return errs
