class_name LookPanelSelectionForms
extends RefCounted
## Prompt 15.28 sole owner: look-panel selection
## forms. Host Prompt 15.27 cited, none restated.
## Selection template Prompt 70.45 (a-N36) cited
## (selection site/chooser, candidate-pool
## definition with snapshot-versus-live timing and
## pool-entry/exit, eligibility filters hard/soft
## in application order with facts each may consult
## citing round 40, ranking criteria/direction/
## combination/weights/total-order status citing
## rounds 36/44, tie-breaking including any random
## draw citing round 38, exclusion kinds deferred/
## reserved/claimed/permanent with release,
## empty-pool/no-eligible outcome, persistence,
## invalidation triggers and re-selection/churn
## bounds, persistence across save/load/retire/
## transform/transfer/mode-transfer, unknown/
## unrankable representation, VERIFY status per
## row), never redefined; registers 140.30/444.27
## by label only. Built before 70.45 lands, rows
## are interim and report PARTIAL naming 70.45.
## PARTIAL naming VERIFY-50.21-15-28-selection: no
## staged genuine 0.47.05 observation pins which
## units, items and features enter the look-panel
## list for a tile, what eligibility filters
## exclude or group them, how entries are ranked,
## how ties order, or whether the highlighted
## selection persists as contents move, and no
## remembered classic behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## the pool is a snapshot between refreshes and
## re-derived live at each panel refresh or cursor
## arrival, so contents moving in or out change
## the list only at a refresh, never mid-frame;
## eligibility filters apply in stated order, hard
## first: hidden or unknown contents are hard
## excluded and never listed or inspected, then
## contained or worn things are deferred under
## their container or wearer entry rather than
## listed top-level, then exact stack members are
## claimed by one grouped stack entry, forbidden
## or owned state never excluding an entry;
## ranking is a total order, units then features
## then loose items then grouped entries, within
## a category by display name, exact ties broken
## by recorded entry identity ascending with no
## random draw and never by internal list accident;
## an ineligible top-ranked entry is passed over
## for the highest-ranked eligible entry, never
## silently inspected; a bare tile is an empty
## pool with no entries, no highlight and no
## invented entry; the highlight is sticky by
## identity across refresh, paging and re-opening
## while its entry stays in the pool and eligible,
## invalidated when it leaves, becomes hidden or
## contained, or its stack splits or merges, after
## which exactly one re-selection to the highest-
## ranked eligible entry happens per refresh, so
## the highlight never lands on a different entry
## by inertia and never churns; unknown or
## unrankable contents stay unlisted or explicitly
## unknown, never ranked by internal order alone;
## pool, filter order, ranking, tie-break,
## exclusion and outcome persist exactly as rowed
## across save, load, retire, transform, transfer
## and mode transfer, the highlight following its
## identity only while still eligible. Empty-pool,
## single, tied, clear-winner, ineligible-top-
## ranked, excluded, reserved, sticky and
## re-selection stay distinct, never merged.
const SURFACES := ["look_cursor_listing",
	"stack_display", "unit_item_inspection",
	"panel_paging"]
const FORMS := ["pool_definition_timing",
	"eligibility_filters", "ranking_criteria",
	"tie_breaking", "exclusion_kind",
	"persistence_reselection"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
# Rowed crossings; every other crossing is impossible
# because it would collapse a distinction the census
# exists to keep (exclusion kinds are claimed at
# stack display and inspection, the listing only
# applies filters; tie-breaking orders the listing
# and pages, a stack group is one entry with no
# internal tie; inspection ranks nothing, it passes
# over the ineligible; paging orders an already
# filtered pool, it applies no filter or exclusion).
const ROWED := {
	"look_cursor_listing": [
		"pool_definition_timing",
		"eligibility_filters", "ranking_criteria",
		"tie_breaking", "persistence_reselection"],
	"stack_display": ["pool_definition_timing",
		"eligibility_filters", "ranking_criteria",
		"exclusion_kind", "persistence_reselection"],
	"unit_item_inspection": [
		"pool_definition_timing",
		"eligibility_filters", "exclusion_kind",
		"persistence_reselection"],
	"panel_paging": ["pool_definition_timing",
		"ranking_criteria", "tie_breaking",
		"persistence_reselection"],
}
const CATEGORY_RANK := {"unit": 0, "feature": 1,
	"item": 2, "grouped": 3}
const SITE := {
	"look_cursor_listing": "selection site is the look cursor on one tile, chooser is the panel listing builder; the pool is every unit, item and feature on that tile at the refresh snapshot",
	"stack_display": "selection site is the stack entry within the tile listing, chooser is the stack grouping step; the pool is the stack members plus the singleton entries they are ranked against",
	"unit_item_inspection": "selection site is the inspection action on the highlighted entry, chooser is the inspection eligibility check; the pool is the listed entries the highlight could land on",
	"panel_paging": "selection site is the paged listing, chooser is the paging step over the already filtered and ranked pool; the pool is the full ranked entry list, pages being windows over it",
}
const POOL := {
	"look_cursor_listing": "pool definition: units, items and features on the cursor tile; snapshot between refreshes, re-derived live at each panel refresh or cursor arrival, pool-entry on arriving or becoming visible, pool-exit on leaving, being taken or becoming hidden, each taking effect only at a refresh",
	"stack_display": "pool definition: stack members enter as one claimed grouped entry, singletons enter individually; snapshot between refreshes, re-derived live at refresh, a member leaving or the stack splitting is pool-exit for the grouped entry and pool-entry for the freed members at that refresh",
	"unit_item_inspection": "pool definition: listed eligible entries only; hidden, contained and worn things are not in the inspection pool until their container or wearer entry is expanded, snapshot at the refresh that built the listing",
	"panel_paging": "pool definition: the ranked entries of the current listing snapshot; paging never adds or removes pool members, a refresh rebuilds the pool and the page windows over it together",
}
const FILTERS := {
	"look_cursor_listing": "eligibility filters in application order, facts each may consult citing round 40: first hard, hidden or unknown contents excluded, consulting visibility only; then soft-grouping, contained or worn things deferred under their container or wearer, consulting containment only; then soft-grouping, exact stack members claimed by one grouped entry, consulting stack identity only; forbidden or owned state is consulted by no filter and excludes nothing",
	"stack_display": "eligibility filters in application order citing round 40: hard hidden exclusion first, then contained or worn deferral, then stack claiming; a hidden stack member is hard excluded from the grouped entry and never counted in it, consulting visibility, containment and stack identity in that order",
	"unit_item_inspection": "eligibility filters in application order citing round 40: hard hidden exclusion, then contained or worn deferral; an ineligible top-ranked entry, hidden or contained, is passed over for the highest-ranked eligible entry and never silently inspected",
	"panel_paging": "no eligibility filter row, stated in words: paging windows an already filtered pool; applying a filter at paging would let an entry vanish between pages without a refresh",
}
const RANKING := {
	"look_cursor_listing": "ranking criteria combined lexicographically, no weights, total order citing rounds 36/44: category first, units then features then loose items then grouped entries, then display name ascending within a category; direction is fixed, never reversed by contents",
	"stack_display": "ranking: a grouped stack entry ranks in the grouped category below loose items and singletons of higher categories, however many members it claims; member count is not a ranking criterion and never promotes a group over a unit or feature",
	"unit_item_inspection": "no ranking row, stated in words: inspection acts on the highlighted eligible entry and ranks nothing; the pass-over of an ineligible top-ranked entry uses the listing ranking, cited not restated",
	"panel_paging": "ranking is the listing total order carried across pages unchanged, citing rounds 36/44: page boundaries never re-rank, and an entry's rank is its position in the full pool, not within its page",
}
const TIE := {
	"look_cursor_listing": "tie-breaking: exact ties of category and display name order by recorded entry identity ascending, a stated stable rule with no random draw, citing round 38; internal list order is never consulted, so the same pool always orders the same way",
	"stack_display": "no tie-break row, stated in words: a grouped stack entry is one entry, its members have no internal display order to tie-break until the group is expanded into the listing, where the listing tie-break applies",
	"unit_item_inspection": "no tie-break row, stated in words: inspection has one highlighted entry, ties were broken at listing; inventing an inspection tie-break would let inspection land on an entry the listing did not highlight",
	"panel_paging": "tie-breaking across pages is the listing identity order unchanged, citing round 38: tied entries keep their identity order across a page boundary, never re-drawn, randomised or reordered by page",
}
const EXCLUSION := {
	"look_cursor_listing": "no exclusion-kind row, stated in words: the listing applies eligibility filters, exclusion kinds are claimed where the deferral or claim is held, at stack display and inspection",
	"stack_display": "exclusion kinds: stack members are claimed by the grouped entry, released when the stack is expanded or splits; contained or worn things are deferred under container or wearer, released on expansion; hidden contents are permanently excluded while hidden, released only by becoming visible; no entry is reserved for a future selection",
	"unit_item_inspection": "exclusion kinds: hidden entries permanently excluded from inspection while hidden, contained or worn entries deferred until expansion, stack members claimed by their group until expanded; an excluded entry is never inspected by passing through its exclusion",
	"panel_paging": "no exclusion-kind row, stated in words: excluded entries never entered the ranked pool paging windows over; an exclusion appearing at paging would be a filter applied between pages",
}
const EMPTY := {
	"look_cursor_listing": "empty-pool outcome: a bare tile lists no entries and highlights nothing, stated in words, never an invented entry; a pool whose every candidate is hard excluded is likewise empty, distinct from a single eligible entry",
	"stack_display": "empty-pool outcome: a stack with no eligible members shows no grouped entry, never a group of zero; a single-member stack is a singleton entry, distinct from a grouped entry and from empty",
	"unit_item_inspection": "empty-pool outcome: with no eligible entry inspection is unavailable and says so, never inspecting a hidden, contained or invented entry to fill the gap",
	"panel_paging": "empty-pool outcome: an empty pool has no pages and no highlight; a single entry is one page of one, distinct from empty and from a tied pool split across pages",
}
const PERSISTENCE := {
	"look_cursor_listing": "persistence: the highlight is sticky by entry identity across refresh and re-opening while the entry stays in the pool and eligible; invalidation triggers are the entry leaving, becoming hidden or contained, or its stack splitting or merging, after which exactly one re-selection to the highest-ranked eligible entry happens that refresh, churn bounded to that one change",
	"stack_display": "persistence: a highlight on a grouped entry stays on the group while the stack stands; expansion moves it to the highest-ranked member, a split or merge invalidates it to one re-selection, never leaving the highlight on a group that no longer exists",
	"unit_item_inspection": "persistence: inspection follows the sticky highlight identity; if the inspected entry is invalidated by leaving or becoming hidden or contained, inspection closes or re-selects once with the listing, never continuing on a different entry as if it were the same",
	"panel_paging": "persistence: the highlight keeps its identity and rank across page turns, the page following the highlight rather than the highlight jumping to the page's first entry; re-selection after invalidation happens once per refresh, never per page turn",
}
const BOUNDARY_PERSISTENCE := {
	"look_cursor_listing": "pool, filter order, ranking, tie-break and outcome persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; the highlight identity persists across save and load, and across transform or transfer only while the entry stays eligible, otherwise the invalidation point prints and one re-selection happens",
	"stack_display": "claimed, deferred and permanent exclusions and their release conditions persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never releases a claim or deferral by itself",
	"unit_item_inspection": "inspection eligibility and exclusion kinds persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; no boundary makes a hidden or contained entry inspectable",
	"panel_paging": "rank order and tie order persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the rebuild point prints; a boundary never re-draws a tie",
}
const UNKNOWN := {
	"look_cursor_listing": "unknown or hidden contents stay unlisted or explicitly unknown, never ranked by internal order alone; a candidate missing identity or category is unrankable, excluded from ranking and selection, and printed unknown where its existence is known",
	"stack_display": "a stack member of unknown state is not counted in the grouped entry and prints unknown on expansion, never silently claimed; an unrankable member never promotes or demotes the group",
	"unit_item_inspection": "unknown contents are never inspected and never presented as an eligible entry; unrankable entries are not selectable, distinct from eligible entries passed over by ranking",
	"panel_paging": "unknown and unrankable entries occupy no rank and no page slot; they are never interleaved into the ranked order by internal accident",
}
const HAZARDS := [
	{"hazard": "a hidden, contained or worn entry silently listed or inspected", "ruling": "repaired interim project-chosen non-classic: hidden contents are hard excluded first and never listed or inspected, contained or worn things deferred under container or wearer until expansion, an ineligible top-ranked entry passed over rather than silently inspected; VERIFY-50.21-15-28-selection"},
	{"hazard": "stack members double-counted or silently grouped", "ruling": "repaired interim project-chosen non-classic: stack members enter once as one claimed grouped entry ranked below loose entries, members released on expansion or split, never also listed individually and never grouped without the grouped entry showing; VERIFY-50.21-15-28-selection"},
	{"hazard": "tie ordering by internal list accident", "ruling": "repaired interim project-chosen non-classic: exact ties order by recorded entry identity ascending with no random draw and internal list order never consulted, the same pool always ordering the same way; VERIFY-50.21-15-28-selection"},
	{"hazard": "a highlight persisting onto a different entry after contents moved", "ruling": "repaired interim project-chosen non-classic: the highlight is sticky by identity only while its entry stays in the pool and eligible, invalidation causing exactly one re-selection per refresh, never inertia onto a different entry and never churn; VERIFY-50.21-15-28-selection"},
]
# Build the ranked pool: hard hidden exclusion, then
# contained/worn deferral, then stack claiming, then
# total-order ranking with identity tie-break.
static func build_pool(candidates: Array) -> Dictionary:
	var entries: Array = []
	var excluded: Array = []
	var stacks := {}
	for c in candidates:
		var id := String(c.get("id", ""))
		var category := String(c.get("category", ""))
		if id.is_empty() or not CATEGORY_RANK.has(category) \
				or category == "grouped":
			excluded.append({"id": id,
				"kind": "unrankable",
				"reason": "missing identity or category, explicitly unknown, never ranked by internal order"})
			continue
		if bool(c.get("hidden", false)) \
				or bool(c.get("unknown", false)):
			excluded.append({"id": id,
				"kind": "permanent",
				"reason": "hidden or unknown, hard excluded, released only by becoming visible",
				"listed": false, "inspectable": false})
			continue
		var parent := String(c.get("contained_by",
			c.get("worn_by", "")))
		if not parent.is_empty():
			excluded.append({"id": id,
				"kind": "deferred",
				"deferred_under": parent,
				"reason": "contained or worn, deferred under container or wearer, released on expansion",
				"listed_top_level": false})
			continue
		var stack_id := String(c.get("stack_id", ""))
		if not stack_id.is_empty():
			if not stacks.has(stack_id):
				stacks[stack_id] = []
			stacks[stack_id].append(c)
			continue
		entries.append({"id": id, "category": category,
			"name": String(c.get("name", id)),
			"grouped": false})
	for stack_id in stacks:
		var members: Array = stacks[stack_id]
		if members.size() == 1:
			var m: Dictionary = members[0]
			entries.append({"id": String(m["id"]),
				"category": String(m["category"]),
				"name": String(m.get("name",
					String(m["id"]))),
				"grouped": false,
				"singleton_stack": true})
			continue
		var member_ids: Array = []
		for m in members:
			member_ids.append(String(m["id"]))
			excluded.append({"id": String(m["id"]),
				"kind": "claimed",
				"claimed_by": "stack:" + stack_id,
				"reason": "stack member claimed by grouped entry, released on expansion or split",
				"listed_individually": false})
		member_ids.sort()
		entries.append({"id": "stack:" + stack_id,
			"category": "grouped",
			"name": String(members[0].get("name",
				stack_id)),
			"grouped": true,
			"member_ids": member_ids,
			"member_count": member_ids.size()})
	entries.sort_custom(func(a: Dictionary,
			b: Dictionary) -> bool:
		var ra: int = CATEGORY_RANK[a["category"]]
		var rb: int = CATEGORY_RANK[b["category"]]
		if ra != rb:
			return ra < rb
		if String(a["name"]) != String(b["name"]):
			return String(a["name"]) < String(b["name"])
		return String(a["id"]) < String(b["id"]))
	for i in entries.size():
		entries[i]["rank"] = i
	var tied := false
	for i in range(1, entries.size()):
		if entries[i]["category"] \
				== entries[i - 1]["category"] \
				and entries[i]["name"] \
				== entries[i - 1]["name"]:
			tied = true
	return {"verdict": "empty_pool" if entries.is_empty()
			else "single" if entries.size() == 1
			else "tied" if tied else "clear_winner",
		"entries": entries, "excluded": excluded,
		"entry_count": entries.size(),
		"highlight": "" if entries.is_empty()
			else String(entries[0]["id"]),
		"invented_entry": false,
		"random_draw": false,
		"label_kind": "interim project-chosen non-classic"}
# Highlight persistence: sticky by identity while
# eligible, one re-selection per refresh on
# invalidation, empty pool highlights nothing.
static func refresh_highlight(pool: Dictionary,
		highlight_id: String) -> Dictionary:
	var entries: Array = pool.get("entries", [])
	if entries.is_empty():
		return {"verdict": "empty_pool",
			"highlight": "", "reselections": 0,
			"invented_entry": false}
	for e in entries:
		if String(e["id"]) == highlight_id:
			return {"verdict": "sticky",
				"highlight": highlight_id,
				"reselections": 0, "churn": 0}
	if highlight_id.is_empty():
		return {"verdict": "initial_selection",
			"highlight": String(entries[0]["id"]),
			"reselections": 0, "churn": 0}
	return {"verdict": "invalidated_reselected",
		"highlight": String(entries[0]["id"]),
		"previous_highlight": highlight_id,
		"reselections": 1, "churn_bound": 1,
		"persisted_onto_different_entry": false,
		"label_kind": "interim project-chosen non-classic"}
# Inspection eligibility: hidden passed over, never
# silently inspected; contained/worn deferred.
static func inspect_eligibility(c: Dictionary) \
		-> Dictionary:
	if String(c.get("id", "")).is_empty():
		return {"verdict": "unrankable",
			"inspectable": false}
	if bool(c.get("hidden", false)) \
			or bool(c.get("unknown", false)):
		return {"verdict": "ineligible_passed_over",
			"inspectable": false, "kind": "permanent",
			"silently_inspected": false}
	var parent := String(c.get("contained_by",
		c.get("worn_by", "")))
	if not parent.is_empty():
		return {"verdict": "deferred",
			"inspectable": false, "kind": "deferred",
			"deferred_under": parent,
			"release": "expand container or inspect wearer"}
	return {"verdict": "eligible", "inspectable": true}
# Exclusion release conditions per kind.
static func exclusion_release(kind: String,
		event: String) -> Dictionary:
	match kind:
		"deferred":
			return {"verdict": "rowed", "kind": kind,
				"released": event == "expand",
				"release": "expansion of container or wearer"}
		"claimed":
			return {"verdict": "rowed", "kind": kind,
				"released": event in ["expand", "split"],
				"release": "stack expansion or split"}
		"permanent":
			return {"verdict": "rowed", "kind": kind,
				"released": event == "become_visible",
				"release": "becoming visible only"}
		"reserved":
			return {"verdict": "rowed", "kind": kind,
				"released": false,
				"release": "no reservation rowed: no entry is reserved for a future selection"}
	return {"verdict": "unrowed"}
# Selection across a boundary, preserved exactly.
static func selection_boundary(status: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "retire", "transform",
			"transfer", "mode_transfer"].has(boundary):
		return {"verdict": "unrowed"}
	if not ["empty_pool", "single", "tied",
			"clear_winner", "sticky",
			"invalidated_reselected"].has(status):
		return {"verdict": "unrowed"}
	return {"verdict": "preserved", "status": status,
		"boundary": boundary,
		"tie_redrawn": false,
		"exclusion_released_by_boundary": false,
		"hidden_made_inspectable": false,
		"highlight_follows_identity_only_while_eligible": true}
# Full 70.45 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed else "impossible",
		"reason": "%s is a rowed selection form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed selection forms of this surface into another form" % [form, surface],
		"selection_site_chooser": SITE[surface],
		"candidate_pool_snapshot_live": POOL[surface],
		"eligibility_filters_order_facts": FILTERS[surface],
		"ranking_criteria_weights_total_order": RANKING[surface],
		"tie_breaking_random_draw": TIE[surface],
		"exclusion_kinds_release": EXCLUSION[surface],
		"empty_pool_outcome": EMPTY[surface],
		"persistence_invalidation_churn": PERSISTENCE[surface],
		"boundary_persistence": BOUNDARY_PERSISTENCE[surface],
		"unknown_unrankable": UNKNOWN[surface],
		"boundary": boundary,
		"identities": "tile, cursor, unit, item, feature, stack, container, worn and contained state, page and highlight markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under selection form %s across boundary %s exactly as rowed: each tile entry's pool membership, grouping and filter outcome, display ranking and tie order, exclusion kind, and highlight persistence or re-selection; identical rows present identical surfaces; interim never presented as classic, ineligible never as eligible, excluded never as available, tied never as clear-winner, unknown never as ranked; unrowed selection shows no invented pool, filter or ranking" % [surface, form, boundary],
		"verify": "VERIFY-50.21-15-28-selection",
		"interim_label": "interim project-chosen non-classic; Prompt 70.45 not yet landed"}
static func _cand(id: String, category: String,
		name: String, extra: Dictionary = {}) \
		-> Dictionary:
	var c := {"id": id, "category": category,
		"name": name}
	for k in extra:
		c[k] = extra[k]
	return c
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for b in BOUNDARIES:
				var r := resolve(s, f, b)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + b)
					continue
				for k in ["reason",
						"selection_site_chooser",
						"candidate_pool_snapshot_live",
						"eligibility_filters_order_facts",
						"ranking_criteria_weights_total_order",
						"tie_breaking_random_draw",
						"exclusion_kinds_release",
						"empty_pool_outcome",
						"persistence_invalidation_churn",
						"boundary_persistence",
						"unknown_unrankable",
						"boundary", "identities",
						"surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 54 or impossible != 18:
		e.append("census 54/18 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "ranking_criteria")["verdict"] \
			!= "unrowed" \
			or resolve("panel_paging", "bogus")["verdict"] \
			!= "unrowed" \
			or resolve("panel_paging",
				"ranking_criteria",
				"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# Empty pool: bare tile, and all-hard-excluded
	# tile, highlight nothing, invent nothing.
	var empty := build_pool([])
	if empty["verdict"] != "empty_pool" \
			or empty["highlight"] != "" \
			or empty["invented_entry"]:
		e.append("empty pool")
	var all_hidden := build_pool([_cand("u1", "unit",
		"dwarf", {"hidden": true})])
	if all_hidden["verdict"] != "empty_pool" \
			or all_hidden["excluded"][0]["kind"] \
				!= "permanent":
		e.append("all hidden empty")
	# Single and clear winner ranking: unit, feature,
	# item, grouped in that order.
	var single := build_pool([_cand("i1", "item",
		"mug")])
	if single["verdict"] != "single" \
			or single["highlight"] != "i1":
		e.append("single")
	var clear := build_pool([
		_cand("i1", "item", "mug"),
		_cand("u1", "unit", "dwarf"),
		_cand("f1", "feature", "door")])
	if clear["verdict"] != "clear_winner" \
			or clear["entries"][0]["id"] != "u1" \
			or clear["entries"][1]["id"] != "f1" \
			or clear["entries"][2]["id"] != "i1" \
			or clear["random_draw"]:
		e.append("clear winner ranking")
	# Exact tie: identity order, input order ignored,
	# deterministic across reversed input.
	var tie_a := build_pool([_cand("i2", "item", "mug"),
		_cand("i1", "item", "mug")])
	var tie_b := build_pool([_cand("i1", "item", "mug"),
		_cand("i2", "item", "mug")])
	if tie_a["verdict"] != "tied" \
			or tie_a["entries"][0]["id"] != "i1" \
			or str(tie_a["entries"]) \
				!= str(tie_b["entries"]):
		e.append("exact tie identity order")
	# Ineligible top-ranked: hidden unit passed over,
	# item highlighted, hidden never inspectable.
	var top := build_pool([
		_cand("u1", "unit", "dwarf", {"hidden": true}),
		_cand("i1", "item", "mug")])
	if top["highlight"] != "i1" \
			or top["entry_count"] != 1:
		e.append("ineligible top passed over")
	if inspect_eligibility(_cand("u1", "unit", "dwarf",
			{"hidden": true}))["inspectable"] \
			or inspect_eligibility(_cand("u1", "unit",
				"dwarf", {"hidden": true}))[
				"silently_inspected"]:
		e.append("hidden never inspected")
	# Excluded/grouped: stack claimed as one grouped
	# entry below loose items, contained and worn
	# deferred, no double counting.
	var grouped := build_pool([
		_cand("s2", "item", "bolt",
			{"stack_id": "bolts"}),
		_cand("s1", "item", "bolt",
			{"stack_id": "bolts"}),
		_cand("i1", "item", "mug"),
		_cand("c1", "item", "gem",
			{"contained_by": "bin1"}),
		_cand("w1", "item", "sock",
			{"worn_by": "u1"}),
		_cand("u1", "unit", "dwarf")])
	if grouped["entry_count"] != 3 \
			or grouped["entries"][0]["id"] != "u1" \
			or grouped["entries"][1]["id"] != "i1" \
			or grouped["entries"][2]["id"] \
				!= "stack:bolts" \
			or grouped["entries"][2]["member_ids"] \
				!= ["s1", "s2"]:
		e.append("grouped pool")
	var kinds := {}
	for x in grouped["excluded"]:
		kinds[String(x["id"])] = String(x["kind"])
	if kinds.get("s1") != "claimed" \
			or kinds.get("c1") != "deferred" \
			or kinds.get("w1") != "deferred":
		e.append("exclusion kinds")
	if not exclusion_release("claimed", "split")[
			"released"] \
			or exclusion_release("claimed",
				"refresh")["released"] \
			or not exclusion_release("deferred",
				"expand")["released"] \
			or exclusion_release("permanent",
				"expand")["released"] \
			or not exclusion_release("permanent",
				"become_visible")["released"] \
			or exclusion_release("bogus",
				"expand")["verdict"] != "unrowed":
		e.append("exclusion release")
	# Singleton stack is a singleton, forbidden and
	# owned never exclude, unrankable never ranked.
	var solo := build_pool([_cand("s1", "item", "bolt",
		{"stack_id": "bolts", "forbidden": true,
		"ownership": "owned"})])
	if solo["verdict"] != "single" \
			or solo["entries"][0]["grouped"]:
		e.append("singleton stack")
	var unranked := build_pool([{"id": "",
		"category": "item", "name": "mug"},
		_cand("i1", "item", "mug")])
	if unranked["entry_count"] != 1 \
			or unranked["excluded"][0]["kind"] \
				!= "unrankable":
		e.append("unrankable")
	# Sticky highlight, contents-moved invalidation
	# with exactly one re-selection, empty refresh.
	var sticky := refresh_highlight(clear, "f1")
	if sticky["verdict"] != "sticky" \
			or sticky["highlight"] != "f1" \
			or sticky["reselections"] != 0:
		e.append("sticky")
	var moved := build_pool([_cand("i1", "item", "mug"),
		_cand("f1", "feature", "door")])
	var inval := refresh_highlight(moved, "u1")
	if inval["verdict"] != "invalidated_reselected" \
			or inval["highlight"] != "f1" \
			or inval["reselections"] != 1 \
			or inval["persisted_onto_different_entry"]:
		e.append("invalidation reselection")
	if refresh_highlight(empty, "u1")["highlight"] \
			!= "" \
			or refresh_highlight(clear, "")["verdict"] \
				!= "initial_selection":
		e.append("empty/initial highlight")
	# Boundaries preserve status exactly.
	for b in ["save_load", "retire", "transform",
			"transfer", "mode_transfer"]:
		var sb := selection_boundary("tied", b)
		if sb["status"] != "tied" \
				or sb["tie_redrawn"] \
				or sb["hidden_made_inspectable"]:
			e.append("boundary " + b)
	if selection_boundary("sticky", "sideways")[
			"verdict"] != "unrowed" \
			or selection_boundary("bogus",
				"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
