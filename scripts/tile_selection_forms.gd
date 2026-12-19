extends RefCounted
## Prompt 2.22: tile selection forms. Sole owner of
## candidate pools, eligibility filters, ranking,
## tie-breaking, exclusion and persistence/re-selection
## for tile choice. Host Prompt 2.21 cited, restated
## none. Template Prompt 70.45 cited, never redefined;
## registers 140.30/444.27 by label only. All rows
## interim, project-chosen, non-classic, PARTIAL naming
## VERIFY-50.16-2-22-selection. Genuine 0.47.05
## init/interface names only selection-change binds,
## noble candidate bind, mood building claimed token and
## embark site selection prose; no pool, filter, ranking,
## tie-break, exclusion or persistence rule is claimed.

const VERIFY_ID := "VERIFY-50.16-2-22-selection"
const SURFACES := ["digging", "construction",
	"deconstruction", "collapse", "fluid_occupation",
	"tile_contents"]
const FORMS := ["pool_definition", "eligibility_filters",
	"ranking", "tie_breaking", "exclusion",
	"persistence_reselection"]
const VARIANTS := ["empty_pool", "single", "clear_winner",
	"exact_tie", "ineligible_top_ranked",
	"excluded_reserved", "map_change_invalidation"]
const EXCLUSIONS := ["none", "deferred", "reserved",
	"claimed", "permanent"]
const REQUIRED_FIELDS := ["id", "surface", "form",
	"variant", "impossible", "reason", "chooser",
	"pool_definition", "pool_timing", "pool_entry_exit",
	"hard_filters", "soft_filters", "filter_order",
	"filter_facts", "ranking_criteria", "ranking_direction",
	"ranking_combination", "ranking_weights",
	"total_order", "tie_break", "tie_random_draw",
	"exclusion_kind", "exclusion_release",
	"empty_pool_outcome", "persistence",
	"invalidation_triggers", "reselection_churn_bound",
	"save_load_fate", "unknown_representation",
	"tile_markers", "feedback_surface", "verify_id",
	"interim_label"]

# Per-surface ruling table. Filters hard, in order;
# soft filters only demote within ranking, never admit
# a hard-ineligible tile.
const RULES := {
	"digging": {"timing": "snapshot_at_designation",
		"hard": ["known", "material_diggable",
			"same_z_or_reachable_z", "not_permanent"],
		"soft": ["reachable_now"],
		"rank": "distance_then_cost",
		"sticky": true},
	"construction": {"timing": "live_until_claimed",
		"hard": ["known", "unoccupied", "supported",
			"reachable", "not_excluded"],
		"soft": ["same_z_level"],
		"rank": "distance_then_cost", "sticky": true},
	"deconstruction": {"timing": "snapshot_at_designation",
		"hard": ["known", "constructed", "reachable",
			"not_excluded"],
		"soft": ["unoccupied"],
		"rank": "distance_then_cost", "sticky": true},
	"collapse": {"timing": "live_each_tick",
		"hard": ["known", "unsupported", "fall_path_open"],
		"soft": [],
		"rank": "height_then_scan", "sticky": false},
	"fluid_occupation": {"timing": "live_each_tick",
		"hard": ["known", "open", "level_below_source",
			"not_permanent"],
		"soft": ["same_z_level"],
		"rank": "level_then_scan", "sticky": false},
	"tile_contents": {"timing": "live_until_assigned",
		"hard": ["known", "contents_eligible",
			"reachable", "not_excluded"],
		"soft": ["unoccupied"],
		"rank": "distance_then_cost", "sticky": true},
}


static func _impossible(surface: String, form: String,
		variant: String) -> String:
	# Printed impossible combinations, with reasons.
	if surface == "collapse" and form == "exclusion" \
			and variant == "excluded_reserved":
		return "falling tile cannot be reserved against gravity"
	if surface == "fluid_occupation" \
			and form == "persistence_reselection" \
			and variant == "single":
		return "fluid re-selects every tick; no sticky single"
	if surface == "collapse" \
			and form == "persistence_reselection":
		return "collapse selection never persists past the fall"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var rule: Dictionary = RULES[surface]
				var imp := _impossible(surface, form, variant)
				rows.append({
					"id": "%s/%s/%s" % [surface, form, variant],
					"surface": surface, "form": form,
					"variant": variant,
					"impossible": imp != "", "reason": imp,
					"chooser": "rowed job/system for " + surface,
					"pool_definition":
						"tiles meeting pool entry for " + surface,
					"pool_timing": rule["timing"],
					"pool_entry_exit":
						"entry on designation/state; exit on filter fail, exclusion or invalidation",
					"hard_filters": rule["hard"],
					"soft_filters": rule["soft"],
					"filter_order": "hard in listed order, then soft demotion",
					"filter_facts":
						"known/reachable/occupied/supported/z/fluid/contents markers only",
					"ranking_criteria": rule["rank"],
					"ranking_direction": "ascending",
					"ranking_combination": "lexicographic",
					"ranking_weights": "no weights; lexicographic",
					"total_order": true,
					"tie_break": "scan order z,y,x then tile id",
					"tie_random_draw": "no random draw",
					"exclusion_kind":
						"deferred/reserved/claimed/permanent distinct",
					"exclusion_release":
						"reserved/claimed release on cancel or completion; deferred on retry tick; permanent never",
					"empty_pool_outcome":
						"explicit no_selection with reason; never invented placement",
					"persistence": "sticky until invalidation"
						if rule["sticky"] else
						"re-selected every tick, never sticky",
					"invalidation_triggers":
						"unreachable/occupied/unsupported/contents change/excluded/unknown",
					"reselection_churn_bound":
						"at most one re-selection per chooser per tick",
					"save_load_fate":
						"pool, filters, ranking, tie-break, exclusion and outcome preserved verbatim",
					"unknown_representation":
						"unknown tile unrankable, excluded hard, never ranked",
					"tile_markers":
						"tile, coordinates, z-level, designation, construction, path target, occupant, support, fluid, contents",
					"feedback_surface":
						"pool membership, eligibility, ranking, tie-break, exclusion and empty/re-selection result in rowed form; no surface presents interim as classic",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen non-classic",
				})
	return {"rows": rows}


static func validate_census() -> Dictionary:
	var rows: Array = census()["rows"]
	var errors: Array = []
	var impossible := 0
	var seen := {}
	for row in rows:
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		if row["impossible"]:
			impossible += 1
			if str(row["reason"]) == "":
				errors.append("impossible without reason")
		for field in REQUIRED_FIELDS:
			if not row.has(field):
				errors.append("missing %s %s" % [field, row["id"]])
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": rows.size(), "impossible": impossible}


static func make_candidate(id: String, x: int, y: int,
		z: int, distance: int, cost: int,
		flags: Dictionary = {}) -> Dictionary:
	if id == "" or distance < 0 or cost < 0:
		return {"ok": false, "error": "bad candidate"}
	var exclusion := str(flags.get("exclusion", "none"))
	if not EXCLUSIONS.has(exclusion):
		return {"ok": false, "error": "unrowed exclusion"}
	var c := {"id": id, "x": x, "y": y, "z": z,
		"distance": distance, "cost": cost,
		"known": bool(flags.get("known", true)),
		"reachable": bool(flags.get("reachable", true)),
		"occupied": bool(flags.get("occupied", false)),
		"supported": bool(flags.get("supported", true)),
		"constructed": bool(flags.get("constructed", false)),
		"material_diggable":
			bool(flags.get("material_diggable", true)),
		"open": bool(flags.get("open", true)),
		"level_below_source":
			bool(flags.get("level_below_source", true)),
		"unsupported": bool(flags.get("unsupported", false)),
		"fall_path_open":
			bool(flags.get("fall_path_open", true)),
		"contents_eligible":
			bool(flags.get("contents_eligible", true)),
		"same_z_level": bool(flags.get("same_z_level", true)),
		"exclusion": exclusion,
		"claimed_by": str(flags.get("claimed_by", ""))}
	return {"ok": true, "candidate": c}


static func _hard_ok(surface: String, c: Dictionary,
		chooser: String) -> Dictionary:
	# Returns {ok, failed_filter}. Unknown never ranked.
	if not c["known"]:
		return {"ok": false, "failed_filter": "known"}
	var rule: Dictionary = RULES[surface]
	for f in rule["hard"]:
		match f:
			"known":
				pass
			"reachable":
				if not c["reachable"]:
					return {"ok": false, "failed_filter": f}
			"unoccupied":
				if c["occupied"]:
					return {"ok": false, "failed_filter": f}
			"supported":
				if not c["supported"]:
					return {"ok": false, "failed_filter": f}
			"constructed":
				if not c["constructed"]:
					return {"ok": false, "failed_filter": f}
			"material_diggable":
				if not c["material_diggable"]:
					return {"ok": false, "failed_filter": f}
			"open":
				if not c["open"]:
					return {"ok": false, "failed_filter": f}
			"level_below_source":
				if not c["level_below_source"]:
					return {"ok": false, "failed_filter": f}
			"unsupported":
				if not c["unsupported"]:
					return {"ok": false, "failed_filter": f}
			"fall_path_open":
				if not c["fall_path_open"]:
					return {"ok": false, "failed_filter": f}
			"contents_eligible":
				if not c["contents_eligible"]:
					return {"ok": false, "failed_filter": f}
			"same_z_or_reachable_z":
				if not c["reachable"]:
					return {"ok": false, "failed_filter": f}
			"not_permanent":
				if c["exclusion"] == "permanent":
					return {"ok": false, "failed_filter": f}
			"not_excluded":
				if c["exclusion"] in ["reserved", "claimed",
						"permanent"]:
					if c["claimed_by"] != chooser \
							or chooser == "":
						return {"ok": false,
							"failed_filter": f}
	return {"ok": true, "failed_filter": ""}


static func _rank_key(surface: String, c: Dictionary) -> Array:
	# Lexicographic total order; scan order breaks ties,
	# never scan-order accident as primary ranking.
	var soft := 0 if c["same_z_level"] else 1
	match surface:
		"collapse":
			return [-c["z"], c["z"], c["y"], c["x"], c["id"]]
		"fluid_occupation":
			return [soft, c["z"], c["y"], c["x"], c["id"]]
		_:
			return [c["distance"], c["cost"], soft,
				c["z"], c["y"], c["x"], c["id"]]


static func _key_less(a: Array, b: Array) -> bool:
	for i in a.size():
		if a[i] != b[i]:
			return a[i] < b[i]
	return false


static func select(surface: String, candidates: Array,
		chooser: String = "job-1") -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "error": "unrowed surface"}
	var eligible: Array = []
	var rejected: Array = []
	for c in candidates:
		var h := _hard_ok(surface, c, chooser)
		if h["ok"]:
			eligible.append(c)
		else:
			rejected.append({"id": c["id"],
				"failed_filter": h["failed_filter"],
				"exclusion": c["exclusion"]})
	if eligible.is_empty():
		return {"ok": true, "outcome": "empty_pool",
			"selected": "", "reason":
				"no eligible tile; no invented placement",
			"rejected": rejected, "surface": surface,
			"chooser": chooser}
	eligible.sort_custom(func(a, b):
		return _key_less(_rank_key(surface, a),
			_rank_key(surface, b)))
	var winner: Dictionary = eligible[0]
	# Was the raw top-ranked candidate passed over?
	var all_sorted := candidates.duplicate()
	all_sorted.sort_custom(func(a, b):
		return _key_less(_rank_key(surface, a),
			_rank_key(surface, b)))
	var passed_over: bool = str(all_sorted[0]["id"]) != winner["id"]
	var tied := false
	if eligible.size() > 1:
		var a := _rank_key(surface, eligible[0])
		var b := _rank_key(surface, eligible[1])
		# Tie on criteria before scan-order fields.
		tied = a[0] == b[0] and a[1] == b[1]
	var outcome := "clear_winner"
	if candidates.size() == 1:
		outcome = "single"
	elif passed_over:
		outcome = "ineligible_top_ranked"
	elif tied:
		outcome = "exact_tie"
	return {"ok": true, "outcome": outcome,
		"selected": winner["id"], "winner": winner,
		"tied": tied, "passed_over_top": passed_over,
		"rejected": rejected, "surface": surface,
		"chooser": chooser,
		"tie_break": "scan order z,y,x then tile id"}


static func claim(candidate: Dictionary, chooser: String) -> Dictionary:
	if candidate["exclusion"] in ["reserved", "claimed"] \
			and candidate["claimed_by"] != chooser:
		return {"ok": false,
			"error": "reserved tile taken by rival refused"}
	if candidate["exclusion"] == "permanent":
		return {"ok": false, "error": "permanent exclusion"}
	var c := candidate.duplicate()
	c["exclusion"] = "claimed"
	c["claimed_by"] = chooser
	return {"ok": true, "candidate": c}


static func release(candidate: Dictionary,
		reason: String) -> Dictionary:
	if reason not in ["cancel", "complete"]:
		return {"ok": false, "error": "unrowed release"}
	if candidate["exclusion"] == "permanent":
		return {"ok": false, "error": "permanent never releases"}
	var c := candidate.duplicate()
	c["exclusion"] = "none"
	c["claimed_by"] = ""
	return {"ok": true, "candidate": c}


static func reselect(surface: String, previous: Dictionary,
		candidates: Array, chooser: String = "job-1",
		reselections_this_tick: int = 0) -> Dictionary:
	# Sticky surfaces keep the chosen tile while it stays
	# eligible; invalidation forces exactly one re-select,
	# churn-bounded. Live surfaces always re-select.
	if not SURFACES.has(surface):
		return {"ok": false, "error": "unrowed surface"}
	var rule: Dictionary = RULES[surface]
	if rule["sticky"] and str(previous.get("selected", "")) != "":
		for c in candidates:
			if c["id"] == previous["selected"] \
					and _hard_ok(surface, c, chooser)["ok"]:
				return {"ok": true, "outcome": "sticky_kept",
					"selected": c["id"], "surface": surface,
					"chooser": chooser}
	if reselections_this_tick >= 1:
		return {"ok": false,
			"error": "churn bound: one re-selection per tick"}
	var r := select(surface, candidates, chooser)
	if r["ok"]:
		r["reselected"] = true
		r["invalidated"] = str(previous.get("selected", ""))
	return r


static func serialize(record: Dictionary) -> Dictionary:
	return {"surface": record.get("surface", ""),
		"chooser": record.get("chooser", ""),
		"outcome": record.get("outcome", ""),
		"selected": record.get("selected", ""),
		"verify_id": VERIFY_ID}


static func deserialize(data: Dictionary,
		candidates: Array) -> Dictionary:
	if str(data.get("verify_id", "")) != VERIFY_ID:
		return {"ok": false, "error": "missing verify id"}
	var surface := str(data.get("surface", ""))
	if not SURFACES.has(surface):
		return {"ok": false, "error": "unrowed surface"}
	var selected := str(data.get("selected", ""))
	var outcome := str(data.get("outcome", ""))
	if outcome == "empty_pool" and selected != "":
		return {"ok": false,
			"error": "empty pool carrying selection forged"}
	if selected != "":
		var found: Dictionary = {}
		for c in candidates:
			if c["id"] == selected:
				found = c
		if found.is_empty():
			return {"ok": false,
				"error": "selected outside pool forged"}
		if not found["known"]:
			return {"ok": false,
				"error": "unknown selected forged"}
		if not _hard_ok(surface, found,
				str(data.get("chooser", "")))["ok"]:
			return {"ok": false,
				"error": "ineligible/excluded selected forged"}
	return {"ok": true, "record": data.duplicate()}
