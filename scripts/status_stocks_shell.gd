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
const CATEGORIES := [
	["Ammunition", ["ammo", "bolt", "arrow"]],
	["Amulets", ["amulet"]], ["Animal traps", ["animal_trap"]],
	["Anvils", ["anvil"]], ["Armor", ["armor", "mail", "plate"]],
	["Armor stands", ["armor_stand"]], ["Backpacks", ["backpack"]],
	["Ballista arrow heads", ["ballista_arrow_head"]],
	["Ballista parts", ["ballista_part"]], ["Barrels", ["barrel"]],
	["Bars", ["bar"]], ["Beds", ["bed"]], ["Bins", ["bin"]],
	["Blocks", ["block"]], ["Body parts", ["body_part", "corpse"]],
	["Boxes and bags", ["bag", "box", "chest"]],
	["Bracelets", ["bracelet"]], ["Branches", ["branch"]],
	["Buckets", ["bucket"]], ["Cabinets", ["cabinet"]],
	["Cages", ["cage"]], ["Chains", ["chain"]],
	["Chairs", ["chair", "throne"]], ["Cloth", ["cloth"]],
	["Coins", ["coin"]], ["Crafts", ["craft", "goblet", "mug", "toy"]],
	["Crowns", ["crown"]], ["Doors", ["door"]],
	["Drink", ["drink", "ale", "beer", "wine", "mead"]],
	["Earrings", ["earring"]], ["Figurines", ["figurine"]],
	["Fish", ["fish"]], ["Floodgates", ["floodgate"]],
	["Food", ["food", "meal", "meat", "plant_food"]],
	["Furniture", ["furniture", "table"]], ["Gems", ["gem"]],
	["Goblets", ["goblet"]], ["Grates", ["grate"]],
	["Hats", ["hat", "cap", "helm"]], ["Leather", ["leather"]],
	["Logs", ["log", "wood"]], ["Mechanisms", ["mechanism"]],
	["Pants", ["pants", "trousers"]], ["Picks", ["pick"]],
	["Pipes", ["pipe"]], ["Plants", ["plant"]],
	["Quivers", ["quiver"]], ["Rings", ["ring"]],
	["Ropes", ["rope"]], ["Scepters", ["scepter"]],
	["Seeds", ["seed", "seeds"]], ["Shields", ["shield"]],
	["Shoes", ["shoe", "boot"]], ["Siege ammo", ["siege_ammo"]],
	["Skins", ["skin", "hide_item"]], ["Statues", ["statue"]],
	["Stone", ["stone", "boulder"]], ["Tables", ["table"]],
	["Thread", ["thread"]], ["Tools", ["tool"]],
	["Totems", ["totem"]], ["Trap components", ["trap_component"]],
	["Traps", ["trap"]], ["Weapons", ["weapon", "sword", "axe", "spear", "mace", "hammer", "crossbow"]],
	["Waterskins", ["waterskin"]], ["Wood", ["wood_log"]],
]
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
	# Ref45/49: exact small (10, 7, 3, 1), rounded ? large
	# (40? 50? 100? 300? 800? 1000?). Highest precision exact.
	if n <= 0: return "None"
	if precision >= 4 or n < 20: return str(n)
	var mag := 1
	while mag * 10 <= n: mag *= 10
	var rounded := int(round(float(n) / float(mag))) * mag
	if rounded == n and precision >= 2: return str(n)
	return "%d?" % maxi(mag, rounded)
static func _kind(it: Dictionary) -> String:
	return str(it.get("kind", it.get("type", ""))).to_lower()
static func stocks_rows(items: Array, precision: int = 0) -> Array:
	var rows := []
	for c in CATEGORIES:
		var ids := []
		var total := 0
		var forb := 0
		for it in items:
			if _kind(it) in c[1]:
				ids.append(int(it.get("id", 0)))
				total += _qty(it)
				if bool(it.get("forbidden", false)): forb += _qty(it)
		rows.append({"label": c[0], "count": total,
			"display": count_display(total, precision),
			"forbidden_count": forb,
			"forbidden_display": count_display(forb, precision) if forb > 0 else "",
			"item_ids": ids})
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
	var s := {"meat": 0, "fish": 0, "plant": 0, "seeds": 0,
		"drink": 0, "other": 0}
	for it in items:
		var k := _kind(it)
		var nm := str(it.get("name", "")).to_lower()
		var q := _qty(it)
		if k in ["drink", "ale", "beer", "wine", "mead"] or "ale" in nm or "beer" in nm:
			s["drink"] = int(s["drink"]) + q
		elif k in ["seed", "seeds"] or "seed" in nm:
			s["seeds"] = int(s["seeds"]) + q
		elif k == "fish" or "fish" in nm:
			s["fish"] = int(s["fish"]) + q
		elif k in ["meat"] or "meat" in nm:
			s["meat"] = int(s["meat"]) + q
		elif k in ["plant", "plant_food", "food", "meal"]:
			s["plant"] = int(s["plant"]) + q
		elif bool(it.get("edible", false)):
			s["other"] = int(s["other"]) + q
	var total := 0
	for k in s.keys(): total += int(s[k])
	s["total"] = total
	s["display"] = {}
	for k in ["meat", "fish", "plant", "seeds", "drink", "other", "total"]:
		s["display"][k] = count_display(int(s[k]), precision)
	return s
static func wealth(items: Array, creatures: Array) -> Dictionary:
	var has_broker := false
	for c in creatures:
		if str(c.get("profession", "")) in ["Broker"] \
				or int(c.get("appraisal_skill", 0)) > 0:
			has_broker = true
	if not has_broker:
		return {"known": false,
			"message": "You need a broker with the appraisal skill."}
	var created := 0
	var imported := 0
	var exported := 0
	for it in items:
		var v := int(it.get("value", 10)) * _qty(it)
		match str(it.get("origin", "created")):
			"imported": imported += v
			"exported": exported += v
			_: created += v
	return {"known": true, "created": created,
		"imported": imported, "exported": exported}
static func population(creatures: Array) -> int:
	var n := 0
	for c in creatures:
		if str(c.get("species", "")) == "dwarf" \
				and str(c.get("faction", "")) == "fortress" \
				and not bool(c.get("dead", false)):
			n += 1
	return n
