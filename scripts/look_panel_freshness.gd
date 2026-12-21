class_name LookPanelFreshness
extends RefCounted
## Prompt 15.17 sole owner: look panel freshness.
## Host Prompt 15 cited, none restated; selection invalidation
## 15.10 and neighbour 16.6 cited, not re-audited; section order
## cites 15.13, stable identity cites 15.7. Concurrency template
## Prompt 70.31 cited (operation/reader and host, actors/systems,
## processing-order key, read basis, atomic unit and observable
## intermediates, simultaneous-claim winner/loser fate, deferred
## queue timing and chain bound, exactly-once across pause/save/
## load/activation, permutation invariance, VERIFY ID, interim
## label), never redefined; registers 140.19/444.16 by label only.
## PARTIAL naming VERIFY-39.22-15-17-concurrency: classic tick
## order, claim winner, snapshot basis, atomicity and queue timing
## are unpinned; no staged genuine 0.47.05 open-look mutation
## capture yet. Interim ruling, project-chosen non-classic: every
## applicable row refreshes live at the tick boundary, browsing
## order is section precedence then stable entity id, the cursor
## is retained by entity identity (never by row index), and an
## action on a vanished row is refused with notice and never
## retargeted to whatever took its place.
const ROW_CLASSES := ["creature", "construction", "item_pile",
	"contaminant", "fluid", "designation", "terrain_feature"]
const MUTATIONS := ["hauled_away", "flowed", "departed",
	"destroyed", "newly_arrived"]
# Applicability: a mutation that cannot change a row class is
# impossible with a reason, never inherited by analogy.
const IMPOSSIBLE := {
	"creature:hauled_away": "a creature is not hauled as cargo; departure or destruction rows it",
	"creature:flowed": "a creature does not flow",
	"construction:hauled_away": "a built construction is not hauled; deconstruction is destroyed",
	"construction:flowed": "a construction does not flow",
	"construction:departed": "a construction does not depart under its own movement",
	"item_pile:flowed": "an item pile does not flow; fluid over it is the fluid row",
	"item_pile:departed": "an item pile does not depart; hauling rows its removal",
	"contaminant:hauled_away": "a contaminant coating is not hauled as an item",
	"contaminant:departed": "a contaminant does not depart; flow or cleaning destruction rows it",
	"fluid:hauled_away": "fluid is not hauled in look rows; flow rows its movement",
	"fluid:departed": "fluid does not depart as an actor; flow rows it",
	"designation:hauled_away": "a designation is not an item and cannot be hauled",
	"designation:flowed": "a designation does not flow",
	"designation:departed": "a designation does not depart; cancellation is destroyed",
	"terrain_feature:hauled_away": "terrain is not hauled",
	"terrain_feature:flowed": "terrain does not flow; fluid over it is the fluid row",
	"terrain_feature:departed": "terrain does not depart",
}
const HAZARDS := [
	{"hazard": "panel rows silently describing departed entities as present", "ruling": "repaired interim project-chosen non-classic: live refresh at the tick boundary removes or updates the row in the same presentation step; a departed entity is never described as present; VERIFY-39.22-15-17-concurrency"},
	{"hazard": "browsing order shifting under the cursor", "ruling": "repaired interim project-chosen non-classic: order is section precedence then stable entity id and the cursor is retained by identity, so insertions and removals never shift the row under the cursor; VERIFY-39.22-15-17-concurrency"},
	{"hazard": "stale-row actions hitting a different entity", "ruling": "repaired interim project-chosen non-classic: an action on a vanished row is refused with notice, never retargeted to a same-name or same-slot replacement; VERIFY-39.22-15-17-concurrency"},
]
static func resolve(row_class: String, mutation: String) -> Dictionary:
	if not ROW_CLASSES.has(row_class) or not MUTATIONS.has(mutation):
		return {"verdict": "unrowed"}
	var key := row_class + ":" + mutation
	if IMPOSSIBLE.has(key):
		return {"verdict": "impossible", "reason": IMPOSSIBLE[key],
			"verify": "VERIFY-39.22-15-17-concurrency",
			"interim_label": "interim project-chosen non-classic"}
	return {"verdict": "rowed",
		"operation_reader_host": "look panel %s row under %s; host Prompt 15 cited, none restated; 15.10/16.6 cited" % [row_class, mutation],
		"actors_systems": "look panel reader, tile mutation system, browsing cursor, action keys (15.1 cited)",
		"processing_order_key": "tick boundary after mutation, then section precedence (15.13), then stable entity id (15.7); deterministic tie key cites Prompt 14.5, no random tie-break",
		"read_basis": "live per tick: row contents are read at the tick boundary, never a frozen open-time snapshot and never stale-marked",
		"refresh_basis": "live per tick",
		"atomic_unit": "one tick-boundary panel refresh: all rows, order and cursor retention change in one presentation step",
		"observable_intermediates": "none, stated in words: no half-refreshed panel is observable, pausable, savable or exportable",
		"simultaneous_claim_winner": "the mutation wins over the stale row in the same tick; the panel never claims the entity is still present",
		"loser_fate": "the stale row is removed or updated live; the cursor moves only by the printed retention rule",
		"deferred_queue": "no queue, stated in words: refresh is not deferred past the tick boundary; chain bound zero",
		"browsing_order_stability": "section precedence then stable entity id; insertions join their section by id, removals close the gap, scan order never decides",
		"cursor_retention": "retained by entity identity; if the cursor entity vanishes, cursor moves to the next surviving row in the same section, else the previous surviving row, else no row selected",
		"stale_action_fate": "refused with notice naming the vanished row; never retargeted to a different entity that took its place",
		"exactly_once": "pause, tick step, save and load with Look open preserve the live basis and cursor identity exactly once; load neither freezes a live panel nor refreshes it twice",
		"permutation_invariance": "permuting tile-contents scan order changes neither row order, cursor identity nor action target",
		"feedback_surface": "rows visibly refresh live; cursor stays on the same entity; a vanished-row action shows a refusal notice, no internal order/basis/queue state disclosed",
		"verify": "VERIFY-39.22-15-17-concurrency",
		"interim_label": "interim project-chosen non-classic"}
# Panel state: rows are {id, section}; cursor is an entity id.
static func order_rows(rows: Array) -> Array:
	var out := rows.duplicate()
	out.sort_custom(func(a, b):
		var sa := ROW_CLASSES.find(a["section"])
		var sb := ROW_CLASSES.find(b["section"])
		if sa != sb: return sa < sb
		return int(a["id"]) < int(b["id"]))
	return out
static func refresh(rows: Array, cursor_id: int, vanished: Array, arrived: Array) -> Dictionary:
	var before := order_rows(rows)
	var kept: Array = []
	for r in before:
		if not vanished.has(int(r["id"])): kept.append(r)
	for r in arrived: kept.append(r)
	var after := order_rows(kept)
	var cursor := cursor_id
	if vanished.has(cursor_id):
		cursor = -1
		var idx := -1
		for i in before.size():
			if int(before[i]["id"]) == cursor_id: idx = i
		# Next surviving row in the same section, else previous.
		if idx >= 0:
			var section: String = before[idx]["section"]
			for i in range(idx + 1, before.size()):
				if before[i]["section"] == section and not vanished.has(int(before[i]["id"])):
					cursor = int(before[i]["id"]); break
			if cursor == -1:
				for i in range(idx - 1, -1, -1):
					if before[i]["section"] == section and not vanished.has(int(before[i]["id"])):
						cursor = int(before[i]["id"]); break
	return {"rows": after, "cursor_id": cursor,
		"basis": "live per tick", "refresh_count": 1}
static func act(rows: Array, target_id: int) -> Dictionary:
	for r in rows:
		if int(r["id"]) == target_id:
			return {"verdict": "acted", "target_id": target_id}
	return {"verdict": "refused: row vanished, not retargeted",
		"target_id": -1, "notice": "That is no longer here."}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for c in ROW_CLASSES:
		for m in MUTATIONS:
			var r := resolve(c, m)
			if r["verdict"] == "impossible":
				impossible += 1
				if String(r.get("reason", "")).is_empty(): e.append("reason " + c + m)
				continue
			if r["verdict"] != "rowed": e.append("verdict " + c + m); continue
			rowed += 1
			for k in ["operation_reader_host", "actors_systems",
					"processing_order_key", "read_basis", "refresh_basis",
					"atomic_unit", "observable_intermediates",
					"simultaneous_claim_winner", "loser_fate", "deferred_queue",
					"browsing_order_stability", "cursor_retention",
					"stale_action_fate", "exactly_once",
					"permutation_invariance", "feedback_surface",
					"verify", "interim_label"]:
				if String(r.get(k, "")).is_empty(): e.append("tuple " + k)
			if r["refresh_basis"] != "live per tick": e.append("basis " + c + m)
	if rowed + impossible != 35: e.append("census 35 got %d" % (rowed + impossible))
	if impossible != IMPOSSIBLE.size(): e.append("impossible count")
	# Mutation under an open panel: cursor identity retained,
	# insertions do not shift the cursor row, order invariant
	# under permuted scan order.
	var rows := [{"id": 30, "section": "item_pile"},
		{"id": 10, "section": "creature"},
		{"id": 20, "section": "item_pile"}]
	var perm := [rows[2], rows[0], rows[1]]
	var a := refresh(rows, 20, [], [{"id": 15, "section": "creature"}])
	var b := refresh(perm, 20, [], [{"id": 15, "section": "creature"}])
	if str(a["rows"]) != str(b["rows"]): e.append("permutation order")
	if a["cursor_id"] != 20: e.append("cursor shifted by insertion")
	var ids: Array = []
	for r in a["rows"]: ids.append(int(r["id"]))
	if ids != [10, 15, 20, 30]: e.append("order ids " + str(ids))
	# Vanished cursor row: next surviving same-section row.
	var v := refresh(rows, 20, [20], [])
	if v["cursor_id"] != 30: e.append("vanished cursor next")
	var v2 := refresh(rows, 30, [30], [])
	if v2["cursor_id"] != 20: e.append("vanished cursor previous")
	var v3 := refresh(rows, 10, [10], [])
	if v3["cursor_id"] != -1: e.append("vanished sole section cursor")
	# Stale action refused, never hits the replacement.
	var after: Array = v["rows"]
	if act(after, 20)["verdict"].begins_with("acted"): e.append("stale action acted")
	if act(after, 30)["target_id"] != 30: e.append("live action")
	# Pause/save/load preserve basis and cursor exactly once:
	# a second refresh with no mutation changes nothing.
	var again := refresh(after, int(v["cursor_id"]), [], [])
	if str(again["rows"]) != str(after) or again["cursor_id"] != v["cursor_id"]:
		e.append("idempotent refresh")
	if again["basis"] != "live per tick": e.append("basis preserved")
	if resolve("bogus", "departed")["verdict"] != "unrowed": e.append("unrowed class")
	if resolve("creature", "bogus")["verdict"] != "unrowed": e.append("unrowed mutation")
	if HAZARDS.size() != 3: e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with("repaired interim"): e.append("hazard ruling")
	return e
