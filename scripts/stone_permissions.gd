extends RefCounted
## Prompt 19.2: stone screen economic permissions, sole owner.
## Exact ref48-status-stone: title Stone Restrictions, tabs
## Economic Stone x2 / Other Stone x21, restricted dark red,
## selected bright red, allowed green, Magma-safe red, task
## right, warning, footer Enter:Set Tab:Stone type
## 829346:Scroll ESC:Done. Spec 1-2 keys / Left-Right-only
## reaction claim struck vs ref48 Tab footer; Left/Right
## still browse reactions per spec where multiple exist.
## Defaults spec-stated: economic disallowed except layer
## stones present on map; Other allowed. Deferred D19.2-1/2
## in 19.9; PARTIAL until masonry/steel Checks cite them.
const CATEGORIES := ["Economic Stone", "Other Stone"]
const FOOTER := "Enter: Set    Tab: Stone type    829346: Scroll    ESC: Done"
# id, name, category, layer, magma_safe, reactions
const CATALOGUE := [
	["alabaster", "Alabaster", 0, false, false, ["Make plaster powder"]],
	["bismuthinite", "Bismuthinite", 0, false, false, ["Smelt ore"]],
	["bituminous_coal", "Bituminous coal", 0, false, false, ["Make coke"]],
	["calcite", "Calcite", 0, false, true, ["Flux stone"]],
	["cassiterite", "Cassiterite", 0, false, true, ["Smelt ore"]],
	["chalk", "Chalk", 0, true, false, ["Flux stone"]],
	["copper_nuggets", "Copper nuggets", 0, false, false, ["Smelt ore"]],
	["dolomite", "Dolomite", 0, false, true, ["Flux stone"]],
	["galena", "Galena", 0, false, true, ["Smelt ore"]],
	["garnierite", "Garnierite", 0, false, false, ["Smelt ore"]],
	["gold_nuggets", "Gold nuggets", 0, false, false, ["Smelt ore"]],
	["gypsum", "Gypsum", 0, false, false, ["Make plaster powder"]],
	["hematite", "Hematite", 0, false, true, ["Smelt ore"]],
	["horn_silver", "Horn silver", 0, false, false, ["Smelt ore"]],
	["kaolinite", "Kaolinite", 0, false, true, ["Make porcelain"]],
	["limestone", "Limestone", 0, true, false, ["Flux stone"]],
	["marble", "Marble", 0, true, false, ["Flux stone"]],
	["granite", "Granite", 1, true, false, ["General stone"]],
	["basalt", "Basalt", 1, true, true, ["General stone"]],
	["diorite", "Diorite", 1, true, false, ["General stone"]],
	["gabbro", "Gabbro", 1, true, true, ["General stone"]],
	["sandstone", "Sandstone", 1, true, true, ["General stone"]], # R5: 1 of 7 magma-safe layer stones
	["shale", "Shale", 1, true, false, ["General stone"]],
	["slate", "Slate", 1, true, false, ["General stone"]],
	["obsidian", "Obsidian", 1, false, true, ["General stone"]],
]
const GENERIC_JOBS := ["masonry", "make_rock_crafts", "rock_crafts",
	"make_mechanism", "mechanisms", "make_furniture", "stone_furniture",
	"construct_building_generic", "make_stone_block", "make_door",
	"make_table", "make_chair", "make_cabinet", "make_coffer"]
const NAMED_JOBS := ["smelt_ore", "make_steel", "steel_production",
	"make_coke", "make_plaster_powder", "make_porcelain",
	"make_pig_iron", "flux_reaction"]
static func definition(id: String) -> Dictionary:
	for r in CATALOGUE:
		if str(r[0]) == id:
			return {"definition_id": id, "name": str(r[1]),
				"category": int(r[2]), "layer": bool(r[3]),
				"magma_safe": bool(r[4]), "reactions": (r[5] as Array).duplicate()}
	return {}
static func default_restricted(def: Dictionary, present_layers: Array) -> bool:
	if int(def.get("category", 1)) == 1:
		return false
	if bool(def.get("layer", false)) and str(def["definition_id"]) in present_layers:
		return false
	return true
static func ensure(perms: Dictionary, id: String, present_layers: Array = []) -> Dictionary:
	if perms.has(id) and not bool((perms[id] as Dictionary).get("tombstoned", false)):
		return perms[id]
	var def := definition(id)
	if def.is_empty():
		return {}
	var e := {"definition_id": id, "name": def["name"],
		"category": def["category"],
		"restricted": default_restricted(def, present_layers),
		"tombstoned": false}
	perms[id] = e
	return e
static func rows(perms: Dictionary, cat: int, present_layers: Array = []) -> Array:
	var out: Array = []
	for r in CATALOGUE:
		if int(r[2]) != cat:
			continue
		var e := ensure(perms, str(r[0]), present_layers)
		var def := definition(str(r[0]))
		out.append({"definition_id": str(r[0]), "name": str(r[1]),
			"category": cat, "restricted": bool(e["restricted"]),
			"magma_safe": bool(r[4]), "reactions": def["reactions"]})
	return out
static func toggle(perms: Dictionary, id: String, present_layers: Array = []) -> Dictionary:
	var e := ensure(perms, id, present_layers)
	if e.is_empty() or bool(e.get("tombstoned", false)):
		return {"ok": false, "reason": "no_entry"}
	e["restricted"] = not bool(e["restricted"])
	return {"ok": true, "definition_id": id, "restricted": bool(e["restricted"])}
static func is_restricted(perms: Dictionary, id: String, present_layers: Array = []) -> bool:
	var e := ensure(perms, id, present_layers)
	return not e.is_empty() and bool(e["restricted"])
static func job_allowed(perms: Dictionary, jtype: String, extra: Dictionary, present_layers: Array = []) -> bool:
	# Named reactions always may use their stone; generic any-stone
	# jobs may not use restricted. Player-chosen construction
	# material (chosen_stone) follows classic chosen rule.
	if bool(extra.get("chosen_stone", false)):
		return true
	if jtype in NAMED_JOBS:
		return true
	if jtype in GENERIC_JOBS:
		var id := str(extra.get("stone_definition_id", ""))
		if id == "":
			return true
		return not is_restricted(perms, id, present_layers)
	return true
static func choose_generic(perms: Dictionary, candidate_ids: Array, present_layers: Array = []) -> String:
	for id in candidate_ids:
		if not is_restricted(perms, str(id), present_layers):
			return str(id)
	return "" # starvation: caller cancels honestly, never reserved
static func reaction_at(def: Dictionary, idx: int) -> String:
	var rx: Array = def.get("reactions", [])
	if rx.is_empty():
		return ""
	return str(rx[clampi(idx, 0, rx.size() - 1)])
static func transition_delta(transition: String) -> Dictionary:
	# Cite 441.2 unretire / 443.2 reclaim owners, no second catalogue.
	match transition:
		"save_load", "retire", "unretire", "reclaim":
			return {"transition": transition, "delta": "preserved",
				"owner": "441.2 unretire row" if transition == "unretire" else "443.2 reclaim row" if transition == "reclaim" else "445.1 save inventory"}
	return {"transition": transition, "delta": "unknown"}
