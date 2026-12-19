extends RefCounted
## Prompt 19: status (z) and stocks screen shells, sole owner.
## Exact evidence ref45: tabs Animals Kitchen Stone Stocks Justice
## (no A-J letters, no Health tab in capture); ref49 stocks flat
## alphabetical list, count + red forbidden count, footer
## Tab: Mode / z: Zoom / v: View / m: Melt f: Forbid d: Dump h: Hide.
## Spec A-J/E Health/F Justice letter scheme struck, not shipped;
## 19.5/19.6/19.7/19.8 own conditionality and screen strings.
## Counts computed from real item instances; bookkeeper precision
## interim behind VRF-19-status-stocks-shell.
const TABS := ["animals", "kitchen", "stone", "stocks", "justice"]
const TAB_LABELS := ["Animals", "Kitchen", "Stone", "Stocks", "Justice"]
const FLAGS := {"f": "forbidden", "d": "dump", "m": "melt", "h": "hide"}
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const CATEGORIES = Stocks19.CATEGORIES
static func validate() -> Array:
	var e := []
	if TABS.size() != 5: e.append("tabs")
	var seen := {}
	for c in CATEGORIES:
		if seen.has(c[0]): e.append("dup " + str(c[0]))
		seen[c[0]] = true
	return e
static func _qty(it: Dictionary) -> int:
	return maxi(1, int(it.get("stack_count", it.get("count", 1))))
static func count_display(n: int, precision: int = 0) -> String:
	# 19.7 owner table; precision 0..4 = bookkeeper level 1..5.
	return Stocks19.count_display(n, precision + 1)
static func _kind(it: Dictionary) -> String:
	return str(it.get("kind", it.get("type", ""))).to_lower()
static func stocks_rows(items: Array, precision: int = 0) -> Array:
	# 19.12 aggregation owner: single primary category, white/red.
	const Agg19 = preload("res://scripts/stocks_aggregation.gd")
	var rows := []
	for r in Agg19.aggregate(items)["rows"]:
		var total := int(r["white"])
		var forb := int(r["red"])
		rows.append({"label": r["label"], "count": total,
			"display": count_display(total, precision),
			"forbidden_count": forb,
			"forbidden_display": count_display(forb, precision) if forb > 0 else "",
			"item_ids": r["item_ids"]})
	return rows
static func expand_row(row: Dictionary, items: Array) -> Array:
	var out := []
	for it in items:
		if int(it.get("id", 0)) in row.get("item_ids", []):
			out.append(it)
	return out
static func apply_flag(items: Array, item_id: int, key: String) -> Dictionary:
	if not FLAGS.has(key): return {"ok": false, "reason": "bad_key"}
	for it in items:
		if int(it.get("id", 0)) == item_id:
			var f: String = FLAGS[key]
			it[f] = not bool(it.get(f, false))
			return {"ok": true, "flag": f, "value": bool(it[f]),
				"item_id": item_id}
	return {"ok": false, "reason": "no_item"}
static func food_summary(items: Array, precision: int = 0) -> Dictionary:
	const Food19 = preload("res://scripts/status_food_stores.gd")
	return Food19.summary(items, precision + 1)
static func wealth(items: Array, creatures: Array) -> Dictionary:
	var has_broker := false
	for c in creatures:
		if str(c.get("profession", "")) in ["Broker"] \
				or int(c.get("appraisal_skill", 0)) > 0:
			has_broker = true
	if not has_broker:
		return {"known": false,
			"message": "You need a broker with the appraisal skill."}
	# 19.37 measurement owner: integer milliunits, appraisal
	# rounds once per unit value, display floors once,
	# residue owned by total; scope admission cites 19.16.
	const Scope19 = preload("res://scripts/stocks_scope_staleness.gd")
	const Wealth19 = preload("res://scripts/status_wealth_measurement.gd")
	var a: Dictionary = Wealth19.appraise(
		Scope19.appraisal_items(items))
	if not bool(a.get("ok", false)):
		return {"known": false, "message": str(a.get("reason", ""))}
	return {"known": true, "created": int(a["created"]),
		"imported": int(a["imported"]),
		"exported": int(a["exported"]),
		"created_milli": int(a["created_milli"]),
		"imported_milli": int(a["imported_milli"]),
		"exported_milli": int(a["exported_milli"]),
		"total_milli": int(a["total_milli"]),
		"total_display": int(a["total_display"]),
		"rounding_residue": int(a["rounding_residue"])}
static func population(creatures: Array) -> int:
	var n := 0
	for c in creatures:
		if str(c.get("species", "")) == "dwarf" \
				and str(c.get("faction", "")) == "fortress" \
				and not bool(c.get("dead", false)):
			n += 1
	return n
