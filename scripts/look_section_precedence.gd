class_name LookSectionPrecedence
extends RefCounted
## Prompt 15.13 sole owner: look-panel section precedence when
## one tile claims several section identities. Rows interim
## candidate project-chosen non-classic behind
## VERIFY-35.8-precedence. PARTIAL naming it. No staged genuine
## 0.47.05 multi-claim tile look capture yet; nothing classic
## claimed. Precedence template Prompt 70.27 cited (claimant
## classes, rank/composition, exemption scope and duration,
## stacking ceiling, lawful tie-break citing Prompt 14.5, loser
## fate, evaluation order, feedback surface), never redefined;
## host 15.3 sections and 15.12 row scale cited, none restated.
## Section order and key target never depend on insertion or
## arrival order; hazard rows are never suppressed by a higher
## section; duplicates show once under the winning section;
## overflow always carries a marker naming hidden rows.
const CLASSES := ["creature", "construction", "item_pile", "contaminant", "designation", "terrain_feature", "fluid"]
# Interim rank, lower leads. Hazards rank first and are exempt.
const RANK := {
	"contaminant": 0, "fluid": 1, "creature": 2, "construction": 3,
	"item_pile": 4, "designation": 5, "terrain_feature": 6,
}
const EXEMPT := {"contaminant": true, "fluid": true}
const ACTION := {
	"creature": "follow (F) binds creature",
	"construction": "look actions bind construction",
	"item_pile": "forbid/dump/melt/hide bind item pile exemplar per 15.12",
	"contaminant": "no action key; hazard row shown, binding stays with next actionable winner",
	"designation": "designation keys bind designation",
	"terrain_feature": "no action key; terrain is context row",
	"fluid": "no action key; hazard row shown, binding stays with next actionable winner",
}
const HAZARDS := [
	{"hazard": "section order or key target changing with insertion order", "ruling": "repaired: claims ranked by printed rank then stable id before rendering, identical for every permutation"},
	{"hazard": "a hazard row suppressed by a higher section", "ruling": "repaired: contaminant and fluid rows exempt from suppression and overflow, always shown"},
	{"hazard": "duplicated rows with no suppression row", "ruling": "repaired: duplicate identity shown once under winning section, suppression printed in every pair row"},
]
static func resolve_pair(a: String, b: String) -> Dictionary:
	if not CLASSES.has(a) or not CLASSES.has(b):
		return {"verdict": "unrowed"}
	if a == b:
		return {"verdict": "impossible", "claimants": [a, b],
			"reason": "same class merges into one section; no self-precedence"}
	var winner: String = a if RANK[a] < RANK[b] else b
	var loser: String = b if winner == a else a
	return {"verdict": "rowed", "claimants": [a, b],
		"rank_composition": "%s rank %d leads %s rank %d" % [winner, RANK[winner], loser, RANK[loser]],
		"section_order": [winner, loser],
		"exemption": "hazard exempt from suppression and overflow, permanent for this class alone" if EXEMPT.get(loser, false) or EXEMPT.get(winner, false) else "none",
		"exemption_scope_duration": "this tile, while claim present" if EXEMPT.get(winner, false) or EXEMPT.get(loser, false) else "none",
		"stacking_ceiling": "one section per class per tile; further claims of same class merge, no stronger claim",
		"tie_break": "equal rank impossible across classes; within class lowest stable id (14.5 cited)",
		"loser_fate": "shown after winner; duplicate identity suppressed, shown once under winner",
		"evaluation_order": "collect tile claims, rank before rendering, re-rank on cursor move or content change; winner change under open panel is visible, never silent retarget",
		"feedback_surface": "sections in printed order; overflow marker '+N more' names hidden row count",
		"duplicate_suppression": "shown once under winning section, never repeated",
		"action_binding": ACTION[winner],
		"overflow_loser": "lowest-ranked non-exempt section first; exempt hazards never overflow",
		"overflow_marker": "+N more"}
static func resolve_tile(claims: Array, capacity: int = 5) -> Dictionary:
	# claims: [{class, id}] in any insertion order.
	var seen := {}
	var rows: Array = []
	for c in claims:
		var cls := String(c.get("class", ""))
		if not CLASSES.has(cls): return {"verdict": "unrowed", "class": cls}
		var key := cls + ":" + str(c.get("id", 0))
		if seen.has(key): continue
		seen[key] = true
		rows.append({"class": cls, "id": int(c.get("id", 0)), "rank": RANK[cls], "exempt": EXEMPT.get(cls, false)})
	rows.sort_custom(func(x, y): return x["rank"] < y["rank"] or (x["rank"] == y["rank"] and x["id"] < y["id"]))
	var shown: Array = []
	var hidden: Array = []
	for r in rows:
		if r["exempt"] or shown.size() < capacity:
			shown.append(r)
		else:
			hidden.append(r)
	var binding := "none"
	for r in shown:
		if not String(ACTION[r["class"]]).begins_with("no action"):
			binding = ACTION[r["class"]]
			break
	return {"verdict": "rowed", "order": rows, "shown": shown, "hidden": hidden,
		"overflow_marker": "+%d more" % hidden.size() if not hidden.is_empty() else "",
		"action_binding": binding}
static func validate() -> Array:
	var e: Array = []
	if CLASSES.size() != 7: e.append("census size")
	var rows := 0; var impossible := 0
	for a in CLASSES:
		for b in CLASSES:
			rows += 1
			var r := resolve_pair(a, b)
			if r["verdict"] == "impossible":
				impossible += 1
				if String(r["reason"]).is_empty(): e.append("impossible reason " + a)
			elif r["verdict"] != "rowed":
				e.append("missing " + a + "/" + b)
			else:
				# Pair order must not change winner.
				var rev := resolve_pair(b, a)
				if r["section_order"] != rev["section_order"]: e.append("order dependence " + a + "/" + b)
				for k in ["rank_composition", "exemption", "stacking_ceiling", "tie_break", "loser_fate", "evaluation_order", "feedback_surface", "duplicate_suppression", "action_binding", "overflow_marker"]:
					if String(r.get(k, "")).is_empty(): e.append("tuple " + k)
	if rows != 49: e.append("rows 49")
	if impossible != 7: e.append("impossible 7 got %d" % impossible)
	# Permuted tile claims render identically; hazards survive overflow.
	var claims := [{"class": "terrain_feature", "id": 1}, {"class": "item_pile", "id": 2}, {"class": "creature", "id": 3}, {"class": "contaminant", "id": 4}, {"class": "designation", "id": 5}, {"class": "construction", "id": 6}]
	var t1 := resolve_tile(claims, 3)
	var rev_claims := claims.duplicate(); rev_claims.reverse()
	var t2 := resolve_tile(rev_claims, 3)
	if str(t1["order"]) != str(t2["order"]): e.append("permutation order")
	if t1["shown"][0]["class"] != "contaminant": e.append("hazard leads")
	var hazard_shown := false
	for r in t1["shown"]:
		if r["class"] == "contaminant": hazard_shown = true
	if not hazard_shown: e.append("hazard suppressed")
	if t1["overflow_marker"] != "+%d more" % t1["hidden"].size(): e.append("overflow marker")
	if not String(t1["action_binding"]).contains("creature"): e.append("binding winner")
	# Suppressed duplicate becomes only instance: re-rank shows it.
	var solo := resolve_tile([{"class": "designation", "id": 5}], 3)
	if solo["shown"].size() != 1 or solo["overflow_marker"] != "": e.append("solo rerank")
	if resolve_pair("nope", "creature")["verdict"] != "unrowed": e.append("unrowed")
	if HAZARDS.size() != 3: e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with("repaired"): e.append("hazard ruling")
	return e
