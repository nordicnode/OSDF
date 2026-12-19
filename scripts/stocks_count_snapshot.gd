extends RefCounted
## Prompt 19.44 sole owner: stocks count snapshot point
## (as-of phase, in-transit ownership, category/total
## consistency). Host 19.16 owns what is counted and how
## old the count is, cited never restated; 19.20, 14.1
## and 14.3 cited, not re-audited. Concurrency rows use
## the single template owned by Prompt 70.31 (operation
## or reader and host, actors, processing-order key, read
## basis per step, atomic unit and observable
## intermediates, claim winner and loser fate, queue
## timing and chain bound, exactly-once scope,
## permutation invariance or stated order-dependence,
## VERIFY ID and interim label), cited never redefined;
## registers 140.19/444.16 cited by label only. Built
## before 70.31 lands: labelled interim, PARTIAL naming
## 70.31 and VERIFY-39.01-19-44-concurrency; every row
## candidate interim project-chosen non-classic while
## open. No remembered classic tick order is baked in.
##
## Exact-DF evidence first (genuine 0.47.05): the stocks
## surface (19.7/19.11 captures, ref49) shows category
## rows with a count column and red unusable column and
## no as-of stamp, snapshot marker or in-transit owner
## marker, so none is invented; 19.16 established counts
## are live at bookkeeper precision with no stale ledger.
## No genuine staging pins the snapshot point inside the
## tick, claim winner, atomicity or refresh timing, so
## those cells stay interim behind the VERIFY row.
const REGISTER_IDS := ["VERIFY-39.01-19-44-concurrency"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.31"
const LABEL := "candidate interim project-chosen non-classic"
const SURFACES := ["total", "category", "expanded_row"]
const EVENTS := ["production", "consumption",
	"hauling_pickup", "hauling_delivery",
	"trade_handover", "destruction",
	"refresh_while_open", "half_applied_read"]
# Interim processing-order ranks inside one tick; the
# full key is (tick, rank, actor_id, item_id), so list
# scan order never decides an outcome.
const WRITER_RANK := {"production": 0,
	"hauling_pickup": 1, "hauling_delivery": 2,
	"consumption": 3, "destruction": 4,
	"trade_handover": 5}
const HAZARDS := [
	"a category sum differing from the printed total: " \
		+ "repaired interim (total is derived as the sum " \
		+ "of the same snapshot's categories, never read " \
		+ "separately; gate asserts the invariant at every " \
		+ "phase boundary)",
	"an in-transit item counted twice or nowhere: " \
		+ "repaired interim (exactly one counted owner at " \
		+ "every phase boundary, transferring at the " \
		+ "pickup step to the hauler and at the delivery " \
		+ "step to the destination stockpile, at no other " \
		+ "moment)",
	"counts changing mid-screen without a rowed refresh " \
		+ "moment: repaired interim (an open presentation " \
		+ "is one snapshot; it changes only whole, at the " \
		+ "tick-boundary refresh or on reopen, with no " \
		+ "visible marker invented)",
]
static func _impossible(surface: String,
		event: String) -> String:
	if event == "half_applied_read":
		return "impossible: a half-applied writer is never " \
			+ "observable, pausable, savable or exportable; " \
			+ "the " + surface + " surface reads the last " \
			+ "committed snapshot instead"
	return ""
static func tuple_for(surface: String,
		event: String) -> Dictionary:
	var imp := _impossible(surface, event)
	return {
		"operation_reader": surface + " surface read " \
			+ "against " + event,
		"host": "19.16 stocks count (cited, restated none)",
		"actors": "reader (stocks screen), writer actor " \
			+ "named in the writer payload, hauler where " \
			+ "the event is a haul step",
		"processing_order_key": "(tick, writer rank " \
			+ str(int(WRITER_RANK.get(event, 9))) \
			+ ", actor_id, item_id); refresh after all " \
			+ "writers of the tick",
		"read_basis": "one snapshot only: every total, " \
			+ "category and expanded row in one presentation " \
			+ "derives from the same as-of phase",
		"atomic_unit": "one writer application; a " \
			+ "presentation swap at refresh",
		"observable_intermediates": "none: half-applied " \
			+ "writer states are not observable, pausable, " \
			+ "savable or exportable",
		"claim_winner": "lowest actor_id under the " \
			+ "processing-order key; no competing claim " \
			+ "where the event names one actor",
		"loser_fate": "losing claim refused with notice, " \
			+ "item and count unchanged, no queue",
		"queue_timing": "refresh requested during writers " \
			+ "queues to the tick boundary; writers never " \
			+ "queue behind a reader",
		"chain_bound": "1 queued refresh, further requests " \
			+ "coalesce into it",
		"exactly_once_scope": "each writer applies once " \
			+ "per tick key; each item counted once per " \
			+ "snapshot",
		"permutation": "permutation invariant: permuting " \
			+ "stockpile, job or hauler list order changes " \
			+ "no count, total or owner; consumption of an " \
			+ "item produced in the same tick is the one " \
			+ "stated order-dependence, resolved by writer " \
			+ "rank, never scan order",
		"snapshot_point": "screen-open live at a phase " \
			+ "boundary; opened during writers it reads the " \
			+ "tick-start committed snapshot, so production " \
			+ "and consumption in one tick are both inside " \
			+ "or both outside",
		"in_transit_owner": "source stockpile before " \
			+ "pickup, the hauler from the pickup step, " \
			+ "destination stockpile from the delivery step; " \
			+ "exactly one counted owner throughout",
		"sum_invariant": "category counts sum to the total " \
			+ "in every presentation, by derivation",
		"refresh_moment": "tick boundary while open, or " \
			+ "reopen; never category by category",
		"refresh_marker": "none visible: no as-of stamp or " \
			+ "refresh marker exists on the classic surface " \
			+ "and none is invented",
		"visible_surface": "counts only, at bookkeeper " \
			+ "precision owned by 19.16/19.7 cited; owner " \
			+ "and as-of phase are internal",
		"internal_state": "as-of tick and phase, owner map, " \
			+ "queued refresh flag",
		"impossible": imp,
		"verify_row": REGISTER_IDS[0],
		"label": LABEL,
		"template_owner": TEMPLATE_OWNER,
	}
static func census() -> Array:
	var out := []
	for surface in SURFACES:
		for event in EVENTS:
			out.append(tuple_for(surface, event))
	return out
static func validate() -> Array:
	var bad := []
	var seen := {}
	for row in census():
		var key := str(row["operation_reader"])
		if seen.has(key):
			bad.append("duplicate row " + key)
		seen[key] = true
		for k in row.keys():
			if k != "impossible" and str(row[k]) == "":
				bad.append("empty " + k + " in " + key)
	return bad
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS,
		"template_owner": TEMPLATE_OWNER, "label": LABEL,
		"hazards": HAZARDS}
# --- mechanical model ---------------------------------
static func _copy_items(items: Dictionary) -> Dictionary:
	var out := {}
	for id in items.keys():
		out[id] = (items[id] as Dictionary).duplicate(true)
	return out
static func new_state(items: Array, tick: int = 0) -> Dictionary:
	var by_id := {}
	for it in items:
		by_id[str(int(it["id"]))] = {
			"id": int(it["id"]),
			"category": str(it["category"]),
			"qty": int(it.get("qty", 1)),
			"owner": str(it.get("owner", "stockpile:source")),
			"counted": bool(it.get("counted", true))}
	return {"tick": tick, "phase": "tick_boundary",
		"items": by_id, "committed": _copy_items(by_id),
		"presentation": {}, "refresh_queued": false,
		"refresh_count": 0}
static func _snapshot(items: Dictionary, tick: int,
		phase: String) -> Dictionary:
	var categories := {}
	var owners := {}
	var expanded := {}
	var ids := items.keys()
	ids.sort_custom(func(a, b): return int(a) < int(b))
	for id in ids:
		var it: Dictionary = items[id]
		owners[id] = str(it["owner"])
		if not bool(it["counted"]):
			continue
		var cat := str(it["category"])
		categories[cat] = int(categories.get(cat, 0)) \
			+ int(it["qty"])
		if not expanded.has(cat):
			expanded[cat] = []
		(expanded[cat] as Array).append(int(id))
	var total := 0
	for cat in categories.keys():
		total += int(categories[cat])
	return {"as_of_tick": tick, "as_of_phase": phase,
		"categories": categories, "total": total,
		"owners": owners, "expanded": expanded}
static func open_stocks(state: Dictionary) -> Dictionary:
	var s := state.duplicate(true)
	if str(s["phase"]) == "writers":
		s["presentation"] = _snapshot(s["committed"],
			int(s["tick"]), "tick_start_committed")
	else:
		s["presentation"] = _snapshot(s["items"],
			int(s["tick"]), "screen_open_live")
	return {"ok": true, "state": s,
		"presentation": s["presentation"]}
static func begin_writers(state: Dictionary) -> Dictionary:
	var s := state.duplicate(true)
	if str(s["phase"]) != "tick_boundary":
		return {"ok": false, "reason": "not_at_boundary",
			"state": s}
	s["committed"] = _copy_items(s["items"])
	s["phase"] = "writers"
	return {"ok": true, "state": s}
static func _writer_key(w: Dictionary) -> Array:
	return [int(WRITER_RANK.get(str(w["kind"]), 9)),
		int(w.get("actor_id", 0)), int(w.get("item_id", 0))]
static func apply_tick(state: Dictionary,
		writers: Array) -> Dictionary:
	# Writers of one tick apply in processing-order key
	# order regardless of input list order. Competing
	# pickup claims: lowest actor_id wins, losers refused
	# with notice, item counted once throughout.
	var s := state.duplicate(true)
	if str(s["phase"]) != "writers":
		return {"ok": false, "reason": "not_in_writers",
			"state": s}
	var ordered := writers.duplicate()
	ordered.sort_custom(func(a, b):
		var ka := _writer_key(a)
		var kb := _writer_key(b)
		for i in 3:
			if int(ka[i]) != int(kb[i]):
				return int(ka[i]) < int(kb[i])
		return false)
	var results := []
	var claimed := {}
	for w in ordered:
		var kind := str(w["kind"])
		var id := str(int(w.get("item_id", 0)))
		var items: Dictionary = s["items"]
		var ok := true
		var reason := ""
		match kind:
			"production":
				if items.has(id):
					ok = false; reason = "id_exists"
				else:
					items[id] = {"id": int(id),
						"category": str(w["category"]),
						"qty": int(w.get("qty", 1)),
						"owner": str(w.get("owner",
							"stockpile:source")),
						"counted": true}
			"consumption", "destruction":
				if not items.has(id):
					ok = false; reason = "no_such_item"
				else:
					var q := int(items[id]["qty"]) \
						- int(w.get("qty", 1))
					if q < 0:
						ok = false; reason = "insufficient"
					elif q == 0:
						items.erase(id)
					else:
						items[id]["qty"] = q
			"hauling_pickup":
				if claimed.has(id):
					ok = false
					reason = "claim_lost_to_actor_" \
						+ str(int(claimed[id]))
				elif not items.has(id):
					ok = false; reason = "no_such_item"
				elif str(items[id]["owner"]).begins_with(
						"hauler:"):
					ok = false; reason = "already_carried"
				else:
					claimed[id] = int(w.get("actor_id", 0))
					items[id]["owner"] = "hauler:" \
						+ str(int(w.get("actor_id", 0)))
			"hauling_delivery":
				if not items.has(id) or not str(
						items[id]["owner"]).begins_with(
						"hauler:"):
					ok = false; reason = "not_in_transit"
				else:
					items[id]["owner"] = str(w.get(
						"owner", "stockpile:destination"))
			"trade_handover":
				if not items.has(id):
					ok = false; reason = "no_such_item"
				else:
					items[id]["owner"] = "merchant"
			_:
				ok = false; reason = "unknown_writer"
		results.append({"kind": kind, "item_id": int(id),
			"actor_id": int(w.get("actor_id", 0)),
			"ok": ok, "reason": reason})
	return {"ok": true, "state": s, "results": results}
static func request_refresh(state: Dictionary) -> Dictionary:
	var s := state.duplicate(true)
	if str(s["phase"]) == "writers":
		var coalesced := bool(s["refresh_queued"])
		s["refresh_queued"] = true
		return {"ok": true, "queued": true,
			"coalesced": coalesced, "state": s}
	s["presentation"] = _snapshot(s["items"],
		int(s["tick"]), "tick_boundary_refresh")
	s["refresh_count"] = int(s["refresh_count"]) + 1
	return {"ok": true, "queued": false, "state": s,
		"presentation": s["presentation"]}
static func end_tick(state: Dictionary) -> Dictionary:
	var s := state.duplicate(true)
	if str(s["phase"]) != "writers":
		return {"ok": false, "reason": "not_in_writers",
			"state": s}
	s["phase"] = "tick_boundary"
	s["tick"] = int(s["tick"]) + 1
	s["committed"] = _copy_items(s["items"])
	var refreshed := false
	if bool(s["refresh_queued"]) \
			and not (s["presentation"] as Dictionary).is_empty():
		s["refresh_queued"] = false
		s["presentation"] = _snapshot(s["items"],
			int(s["tick"]), "tick_boundary_refresh")
		s["refresh_count"] = int(s["refresh_count"]) + 1
		refreshed = true
	return {"ok": true, "state": s, "refreshed": refreshed}
static func save_at(state: Dictionary) -> Dictionary:
	if str(state["phase"]) == "writers":
		return {"ok": false,
			"reason": "half_applied_not_savable"}
	return {"ok": true,
		"saved": JSON.stringify(state)}
static func _ints(v):
	if typeof(v) == TYPE_FLOAT and v == floorf(v):
		return int(v)
	if typeof(v) == TYPE_DICTIONARY:
		var out := {}
		for k in v.keys():
			out[k] = _ints(v[k])
		return out
	if typeof(v) == TYPE_ARRAY:
		var arr := []
		for e in v:
			arr.append(_ints(e))
		return arr
	return v
static func load_saved(saved: String) -> Dictionary:
	var parsed = JSON.parse_string(saved)
	if typeof(parsed) != TYPE_DICTIONARY:
		return {"ok": false, "reason": "bad_save"}
	return {"ok": true, "state": _ints(parsed)}
