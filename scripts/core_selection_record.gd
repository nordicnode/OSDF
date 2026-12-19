extends RefCounted

## Prompt 1.14 sole owner: core selection record.
## Host Prompt 1.13 cited, restated none. Template owner
## Prompt 70.45 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.45 and
## VERIFY-50.15-1-14-selection. Registers 140.30/444.27
## cited by label only. Genuine 0.47.05 init/interface
## text checked 2026-12-19 names selection only in UI
## binds (SETUP_NOTES_CHANGE_SYMBOL_SELECTION,
## D_BURROWS_CHANGE_SELECTION, D_NOTE_CHANGE_SELECTION,
## NOBLELIST_VIEW_CANDIDATE) and embark site selection
## warning text; no candidate-pool, eligibility, ranking,
## tie-break, exclusion or re-selection rule is named, so
## no classic selection rule is claimed; every ruling
## below is interim, project-chosen and non-classic.
## Hazards repaired, labelled interim: no system invents
## private pool/filter/ranking vocabulary here, ineligible
## or excluded candidates are never silently taken, ties
## never break by iteration order, an empty pool invents
## no fallback, and selections neither churn where sticky
## nor stick past a rowed invalidation.
## No quirk is silently preserved or fixed.

const VERIFY_ROW := "VERIFY-50.15-1-14-selection"
const TEMPLATE_OWNER := "70.45"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entities", "items", "records_settings",
	"save_load", "mode_transitions",
	"transformation_transfer"]
const FORMS := ["pool_definition_timing",
	"eligibility_filters", "ranking_combination",
	"tie_breaking", "exclusion_kind",
	"persistence_reselection"]
const VARIANTS := ["empty_pool", "single", "tied",
	"ineligible_top_ranked", "excluded_reserved",
	"invalidation_reselection"]
const EXCLUSION_KINDS := ["deferred", "reserved",
	"claimed", "permanent"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
	"transform", "transfer", "mode_transfer"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/tie_breaking":
		"save/load itself breaks no tie; it persists or invalidates the rowed selection outcome, and any tie was broken at the selection site before saving",
	"mode_transitions/pool_definition_timing":
		"a mode transition itself defines no new candidate pool; the rowed pool carries across or the selection invalidates there, never a fresh pool by crossing",
}


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var key := "%s/%s" % [surface, form]
				var impossible: bool = IMPOSSIBLE.has(key)
				rows.append({
					"surface": surface,
					"selection_form": form,
					"variant": variant,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: surface, form and variant all named")),
					"site_chooser": "selection site and chooser named on " + surface + ", or no selection site in words",
					"pool_definition_timing": "candidate-pool definition with snapshot-versus-live timing and pool-entry/exit events named, or no candidate pool in words",
					"eligibility_filters": "eligibility filters hard/soft in application order with facts each may consult named citing round 40, or no eligibility filter/order in words; hard removes outright, soft only deprioritises",
					"ranking": "ranking criteria, direction, combination, weights and total-order status named citing rounds 36/44, or no ranking in words; ranking never confused with rule precedence",
					"tie_breaking": "tie-breaking rule named, deterministic or drawn citing round 38 for any random draw, or no tie-break in words; iteration-order accident forbidden",
					"exclusion": "exclusion kind deferred/reserved/claimed/permanent with release condition named, or no exclusion kind in words; exclusion distinct from mere ineligibility",
					"empty_pool_outcome": "empty-pool/no-eligible outcome named, or no empty-pool outcome in words; empty pool invents no fallback and stays distinct from single",
					"persistence_reselection": "sticky-versus-re-selection rule, invalidation triggers and churn bound named, or no persistence/re-selection rule in words",
					"crossing_persistence": "pool, filter order, ranking, tie-break, exclusion and outcome after save/load/retire/transform/transfer/mode-transfer stated per row, or the invalidation point printed",
					"unknown_unrankable": "unknown or unrankable candidate representation explicit, never silently ranked and distinct from ineligible",
					"distinction": "empty-pool/single, tied/clear-winner, ineligible-top-ranked/eligible, excluded-reserved/available and sticky/re-selection never merge without a row",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _candidates := {} # candidate_id -> candidate record
var _pools := {} # pool_id -> pool/selection record


# Register a candidate. Known candidates carry the facts
# filters may consult and the values ranking may read;
# unknown candidates are explicit and never ranked.
func register_candidate(candidate_id: String,
		surface: String, known: bool, facts: Dictionary,
		values: Dictionary) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if candidate_id == "" or _candidates.has(candidate_id):
		return {"ok": false,
			"reason": "duplicate or blank candidate id"}
	_candidates[candidate_id] = {
		"candidate_id": candidate_id, "surface": surface,
		"status": "known" if known else "unknown",
		"facts": facts.duplicate(true),
		"values": values.duplicate(true),
	}
	return {"ok": true, "candidate_id": candidate_id}


# Define one selection pool with its full rowed rule:
# chooser, snapshot-versus-live timing, hard/soft filters
# in application order, ranking criteria/combination,
# tie-break, persistence policy, churn bound,
# invalidation triggers and crossing persistence.
func define_pool(pool_id: String, chooser: String,
		surface: String, timing: String, members: Array,
		filters: Array, criteria: Array,
		combination: String, tie_break: String,
		persistence: String, churn_bound: int,
		invalidation_triggers: Array,
		persists_across: Array) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if pool_id == "" or _pools.has(pool_id):
		return {"ok": false, "reason": "duplicate or blank pool id"}
	if chooser == "":
		return {"ok": false, "reason": "chooser required"}
	if timing != "snapshot" and timing != "live":
		return {"ok": false,
			"reason": "snapshot-versus-live timing required"}
	for member in members:
		if not _candidates.has(String(member)):
			return {"ok": false,
				"reason": "candidate outside the rowed pool definition"}
		if String(_candidates[String(member)]["surface"]) != surface:
			return {"ok": false,
				"reason": "candidate surface does not match pool surface"}
	var seen_filters := {}
	for f in filters:
		var filt: Dictionary = f
		var fname := String(filt.get("name", ""))
		if fname == "" or seen_filters.has(fname):
			return {"ok": false,
				"reason": "filter names required and unique in order"}
		seen_filters[fname] = true
		if String(filt.get("kind", "")) != "hard" \
				and String(filt.get("kind", "")) != "soft":
			return {"ok": false,
				"reason": "hard-versus-soft filter kind required"}
		if String(filt.get("fact", "")) == "" \
				or not filt.has("required"):
			return {"ok": false,
				"reason": "filter fact and required value named"}
	if criteria.is_empty():
		return {"ok": false, "reason": "ranking criteria required"}
	if combination != "weighted_sum" \
			and combination != "lexicographic":
		return {"ok": false,
			"reason": "ranking combination required"}
	for c in criteria:
		var crit: Dictionary = c
		if String(crit.get("name", "")) == "":
			return {"ok": false, "reason": "criterion name required"}
		if String(crit.get("direction", "")) != "asc" \
				and String(crit.get("direction", "")) != "desc":
			return {"ok": false,
				"reason": "criterion direction required"}
		if combination == "weighted_sum" \
				and float(crit.get("weight", 0.0)) <= 0.0:
			return {"ok": false,
				"reason": "weighted criterion weight required"}
	if tie_break != "deterministic_id" \
			and not tie_break.begins_with("drawn:"):
		return {"ok": false,
			"reason": "tie-break rule required; iteration order forbidden"}
	if tie_break.begins_with("drawn:") \
			and tie_break.trim_prefix("drawn:") == "":
		return {"ok": false,
			"reason": "drawn tie-break seed required citing round 38"}
	if persistence != "sticky" and persistence != "rerun":
		return {"ok": false,
			"reason": "sticky-versus-re-selection policy required"}
	if churn_bound < 0:
		return {"ok": false, "reason": "churn bound required"}
	for point in persists_across:
		if not PERSISTENCE_POINTS.has(String(point)):
			return {"ok": false,
				"reason": "unrowed persistence point"}
	_pools[pool_id] = {
		"pool_id": pool_id, "chooser": chooser,
		"surface": surface, "timing": timing,
		"members": members.duplicate(),
		"filters": filters.duplicate(true),
		"criteria": criteria.duplicate(true),
		"combination": combination, "tie_break": tie_break,
		"persistence": persistence, "churn_bound": churn_bound,
		"invalidation_triggers":
			invalidation_triggers.duplicate(),
		"persists_across": persists_across.duplicate(),
		"exclusions": {}, "selection": "",
		"outcome": "not_selected", "invalidated": false,
		"invalidation_point": "", "changes": 0,
		"selections_run": 0,
	}
	return {"ok": true, "pool_id": pool_id}


# Pool entry/exit: live pools admit and release members;
# snapshot pools are frozen at definition and refuse
# entry/exit until redefined, never silently drifting.
func add_member(pool_id: String,
		candidate_id: String) -> Dictionary:
	var pool: Dictionary = _pools.get(pool_id, {})
	if pool.is_empty() or not _candidates.has(candidate_id):
		return {"ok": false, "reason": "unrowed pool or candidate"}
	if String(pool["timing"]) != "live":
		return {"ok": false,
			"reason": "snapshot pool membership is frozen"}
	if pool["members"].has(candidate_id):
		return {"ok": false, "reason": "already in pool"}
	pool["members"].append(candidate_id)
	return {"ok": true, "members": pool["members"].size()}


func remove_member(pool_id: String,
		candidate_id: String) -> Dictionary:
	var pool: Dictionary = _pools.get(pool_id, {})
	if pool.is_empty():
		return {"ok": false, "reason": "unrowed pool"}
	if String(pool["timing"]) != "live":
		return {"ok": false,
			"reason": "snapshot pool membership is frozen"}
	if not pool["members"].has(candidate_id):
		return {"ok": false, "reason": "not in pool"}
	pool["members"].erase(candidate_id)
	if String(pool["selection"]) == candidate_id:
		pool["selection"] = ""
		pool["outcome"] = "invalidated"
		pool["invalidated"] = true
		pool["invalidation_point"] = "pool_exit"
	return {"ok": true, "members": pool["members"].size()}


# Exclusion is distinct from ineligibility: deferred,
# reserved and claimed release only on their named
# condition; permanent never releases.
func exclude(pool_id: String, candidate_id: String,
		kind: String, release_condition: String) -> Dictionary:
	var pool: Dictionary = _pools.get(pool_id, {})
	if pool.is_empty() \
			or not pool["members"].has(candidate_id):
		return {"ok": false,
			"reason": "exclusion names a pool member"}
	if not EXCLUSION_KINDS.has(kind):
		return {"ok": false, "reason": "exclusion kind required"}
	if kind != "permanent" and release_condition == "":
		return {"ok": false,
			"reason": "release condition required"}
	if kind == "permanent" and release_condition != "":
		return {"ok": false,
			"reason": "permanent exclusion names no release"}
	pool["exclusions"][candidate_id] = {
		"kind": kind, "release_condition": release_condition,
	}
	if String(pool["selection"]) == candidate_id:
		pool["selection"] = ""
		pool["outcome"] = "invalidated"
		pool["invalidated"] = true
		pool["invalidation_point"] = "excluded"
	return {"ok": true, "kind": kind}


func release_exclusion(pool_id: String,
		candidate_id: String,
		condition: String) -> Dictionary:
	var pool: Dictionary = _pools.get(pool_id, {})
	if pool.is_empty() \
			or not pool["exclusions"].has(candidate_id):
		return {"ok": false, "reason": "no exclusion recorded"}
	var excl: Dictionary = pool["exclusions"][candidate_id]
	if String(excl["kind"]) == "permanent":
		return {"ok": false,
			"reason": "permanent exclusion never releases"}
	if condition != String(excl["release_condition"]):
		return {"ok": false,
			"reason": "release condition not met"}
	pool["exclusions"].erase(candidate_id)
	return {"ok": true, "released": candidate_id}


func _rank_key(pool: Dictionary,
		candidate: Dictionary) -> Array:
	# Higher key ranks first, element by element.
	var key: Array = []
	if String(pool["combination"]) == "weighted_sum":
		var total := 0.0
		for c in pool["criteria"]:
			var crit: Dictionary = c
			var v := float(candidate["values"][crit["name"]])
			if String(crit["direction"]) == "asc":
				v = -v
			total += float(crit["weight"]) * v
		key.append(total)
	else:
		for c in pool["criteria"]:
			var crit: Dictionary = c
			var v := float(candidate["values"][crit["name"]])
			if String(crit["direction"]) == "asc":
				v = -v
			key.append(v)
	return key


func _key_greater(a: Array, b: Array) -> bool:
	for i in range(mini(a.size(), b.size())):
		if float(a[i]) != float(b[i]):
			return float(a[i]) > float(b[i])
	return false


func _key_equal(a: Array, b: Array) -> bool:
	if a.size() != b.size():
		return false
	for i in range(a.size()):
		if float(a[i]) != float(b[i]):
			return false
	return true


func _tie_key(pool: Dictionary, candidate_id: String) -> String:
	# Deterministic id order, or a seeded draw citing
	# round 38. Never iteration order.
	if String(pool["tie_break"]) == "deterministic_id":
		return candidate_id
	var seed_text := String(pool["tie_break"]).trim_prefix("drawn:")
	var h := 2166136261
	var text := seed_text + "/" + candidate_id
	for i in range(text.length()):
		h = int((h ^ text.unicode_at(i)) * 16777619) & 0x7fffffff
	return "%010d/%s" % [h, candidate_id]


# Run one selection. Hard filters remove outright in
# application order, soft filters only deprioritise,
# excluded and unknown/unrankable candidates are never
# taken, ties break by the rowed rule, an empty or
# no-eligible pool invents no fallback, sticky pools
# refuse re-selection until invalidated, and re-run
# pools respect their churn bound.
func select(pool_id: String,
		force_rerun: bool = false) -> Dictionary:
	var pool: Dictionary = _pools.get(pool_id, {})
	if pool.is_empty():
		return {"ok": false,
			"reason": "unrowed selection shows no invented pool"}
	if String(pool["selection"]) != "" \
			and not bool(pool["invalidated"]):
		if String(pool["persistence"]) == "sticky":
			if force_rerun:
				return {"ok": false,
					"reason": "sticky selection refuses re-selection until invalidated"}
			return {"ok": true, "selection": pool["selection"],
				"outcome": "sticky_held",
				"pool_id": pool_id}
	var eligible: Array = []
	var filtered_out: Array = []
	var excluded_out: Array = []
	var unknown_out: Array = []
	var raw_ranked: Array = []
	for member in pool["members"]:
		var candidate_id := String(member)
		var candidate: Dictionary = _candidates[candidate_id]
		var rankable := String(candidate["status"]) == "known"
		if rankable:
			for c in pool["criteria"]:
				if not candidate["values"].has(c["name"]):
					rankable = false
		if rankable:
			raw_ranked.append(candidate_id)
		if pool["exclusions"].has(candidate_id):
			excluded_out.append(candidate_id)
			continue
		if not rankable:
			unknown_out.append(candidate_id)
			continue
		var soft_fails := 0
		var hard_failed := ""
		for f in pool["filters"]:
			var filt: Dictionary = f
			var fact_value = candidate["facts"].get(
				String(filt["fact"]), null)
			if fact_value != filt["required"]:
				if String(filt["kind"]) == "hard":
					hard_failed = String(filt["name"])
					break
				soft_fails += 1
		if hard_failed != "":
			filtered_out.append(
				{"candidate_id": candidate_id,
					"filter": hard_failed})
			continue
		eligible.append({"candidate_id": candidate_id,
			"soft_fails": soft_fails,
			"key": _rank_key(pool, candidate)})
	var result := {
		"ok": true, "pool_id": pool_id, "selection": "",
		"outcome": "", "tie_set": [],
		"filtered_out": filtered_out,
		"excluded_out": excluded_out,
		"unknown_unrankable": unknown_out,
		"ineligible_top_ranked": false,
		"filter_order": [], "label": LABEL,
	}
	for f in pool["filters"]:
		result["filter_order"].append(String(f["name"]))
	if not raw_ranked.is_empty():
		var raw_top := ""
		var raw_top_key: Array = []
		for candidate_id in raw_ranked:
			var k := _rank_key(pool, _candidates[candidate_id])
			if raw_top == "" or _key_greater(k, raw_top_key):
				raw_top = candidate_id
				raw_top_key = k
		var top_eligible := false
		for e in eligible:
			if String(e["candidate_id"]) == raw_top:
				top_eligible = true
		result["ineligible_top_ranked"] = not top_eligible
		result["raw_top"] = raw_top
	if pool["members"].is_empty():
		result["outcome"] = "empty_pool_no_selection"
	elif eligible.is_empty():
		result["outcome"] = "no_eligible_no_selection"
	else:
		eligible.sort_custom(func(a: Dictionary,
				b: Dictionary) -> bool:
			if int(a["soft_fails"]) != int(b["soft_fails"]):
				return int(a["soft_fails"]) \
					< int(b["soft_fails"])
			if not _key_equal(a["key"], b["key"]):
				return _key_greater(a["key"], b["key"])
			return _tie_key(pool, String(a["candidate_id"])) \
				< _tie_key(pool, String(b["candidate_id"])))
		var winner := String(eligible[0]["candidate_id"])
		var tie_set: Array = []
		for e in eligible:
			if int(e["soft_fails"]) \
					== int(eligible[0]["soft_fails"]) \
					and _key_equal(e["key"], eligible[0]["key"]):
				tie_set.append(String(e["candidate_id"]))
		result["tie_set"] = tie_set
		if eligible.size() == 1:
			result["outcome"] = "single"
		elif tie_set.size() > 1:
			result["outcome"] = "tied_then_tiebreak"
		else:
			result["outcome"] = "clear_winner"
		# Churn bound: a re-run that would change the
		# selection past the bound holds the prior one.
		if String(pool["selection"]) != "" \
				and winner != String(pool["selection"]) \
				and int(pool["changes"]) \
					>= int(pool["churn_bound"]):
			result["selection"] = pool["selection"]
			result["outcome"] = "churn_bound_held"
			pool["selections_run"] = \
				int(pool["selections_run"]) + 1
			return result
		if String(pool["selection"]) != "" \
				and winner != String(pool["selection"]):
			pool["changes"] = int(pool["changes"]) + 1
		result["selection"] = winner
		pool["selection"] = winner
		pool["outcome"] = result["outcome"]
		pool["invalidated"] = false
		pool["invalidation_point"] = ""
	pool["selections_run"] = int(pool["selections_run"]) + 1
	if result["selection"] == "":
		pool["selection"] = ""
		pool["outcome"] = result["outcome"]
	return result


# Invalidation only on a rowed trigger; afterwards the
# next selection re-runs even in a sticky pool.
func invalidate(pool_id: String,
		trigger: String) -> Dictionary:
	var pool: Dictionary = _pools.get(pool_id, {})
	if pool.is_empty():
		return {"ok": false, "reason": "unrowed pool"}
	if not pool["invalidation_triggers"].has(trigger):
		return {"ok": false,
			"reason": "unrowed invalidation trigger"}
	pool["selection"] = ""
	pool["outcome"] = "invalidated"
	pool["invalidated"] = true
	pool["invalidation_point"] = trigger
	return {"ok": true, "invalidated_by": trigger}


# Crossing points: rowed persistence persists; every
# other pool invalidates at the point, printed, never
# sticking past invalidation without a row.
func cross_point(pool_id: String,
		point: String) -> Dictionary:
	var pool: Dictionary = _pools.get(pool_id, {})
	if pool.is_empty():
		return {"ok": false, "reason": "unrowed pool"}
	if point != "retire" and point != "transform" \
			and point != "transfer" \
			and point != "mode_transfer":
		return {"ok": false, "reason": "unrowed crossing point"}
	if pool["persists_across"].has(point):
		return {"ok": true, "persisted": true,
			"selection": pool["selection"]}
	pool["selection"] = ""
	pool["outcome"] = "invalidated"
	pool["invalidated"] = true
	pool["invalidation_point"] = point
	return {"ok": true, "persisted": false,
		"invalidated_at": point}


func display(pool_id: String) -> Dictionary:
	var pool: Dictionary = _pools.get(pool_id, {})
	if pool.is_empty():
		return {"ok": false,
			"reason": "unrowed selection shows no invented pool"}
	return {"ok": true, "pool": pool.duplicate(true),
		"label": LABEL}


func serialize() -> Dictionary:
	return {
		"candidates": _candidates.duplicate(true),
		"pools": _pools.duplicate(true),
		"candidate_count": _candidates.size(),
		"pool_count": _pools.size(),
	}


# Load refuses forged records: truncated sets, selection
# outside the pool, excluded or unknown selection,
# iteration-order tie-break, unnamed chooser/filters/
# ranking, negative churn bound and permanent exclusion
# carrying a release condition.
func deserialize(data: Dictionary) -> Dictionary:
	var candidates: Dictionary = data.get("candidates", {})
	var pools: Dictionary = data.get("pools", {})
	if candidates.size() \
			!= int(data.get("candidate_count", -1)) \
			or pools.size() != int(data.get("pool_count", -1)):
		return {"ok": false,
			"reason": "silently truncated selection record refused"}
	for id in candidates:
		if not SURFACES.has(
				String(candidates[id].get("surface", ""))):
			return {"ok": false, "reason": "unrowed surface in save"}
	for id in pools:
		var pool: Dictionary = pools[id]
		if String(pool.get("chooser", "")) == "" \
				or not SURFACES.has(
					String(pool.get("surface", ""))):
			return {"ok": false,
				"reason": "selection without chooser or surface refused"}
		if String(pool.get("timing", "")) != "snapshot" \
				and String(pool.get("timing", "")) != "live":
			return {"ok": false,
				"reason": "pool without timing refused"}
		if String(pool.get("tie_break", "")) \
				!= "deterministic_id" \
				and not String(pool.get("tie_break", "")) \
					.begins_with("drawn:"):
			return {"ok": false,
				"reason": "iteration-order tie-break refused"}
		if pool.get("criteria", []).is_empty():
			return {"ok": false,
				"reason": "ranking without criteria refused"}
		if int(pool.get("churn_bound", -1)) < 0:
			return {"ok": false,
				"reason": "negative churn bound refused"}
		for member in pool.get("members", []):
			if not candidates.has(String(member)):
				return {"ok": false,
					"reason": "pool member outside candidates refused"}
		for candidate_id in pool.get("exclusions", {}):
			var excl: Dictionary = \
				pool["exclusions"][candidate_id]
			if not EXCLUSION_KINDS.has(
					String(excl.get("kind", ""))):
				return {"ok": false,
					"reason": "unrowed exclusion kind refused"}
			if String(excl.get("kind", "")) == "permanent" \
					and String(excl.get(
						"release_condition", "")) != "":
				return {"ok": false,
					"reason": "permanent exclusion with release refused"}
		var selection := String(pool.get("selection", ""))
		if selection != "":
			if not pool.get("members", []).has(selection):
				return {"ok": false,
					"reason": "selection outside the rowed pool refused"}
			if pool.get("exclusions", {}).has(selection):
				return {"ok": false,
					"reason": "excluded selection refused"}
			if String(candidates[selection].get(
					"status", "")) != "known":
				return {"ok": false,
					"reason": "unknown selection refused"}
	_candidates = candidates.duplicate(true)
	_pools = pools.duplicate(true)
	return {"ok": true, "candidates": _candidates.size(),
		"pools": _pools.size()}
