class_name TileFieldRegistry
extends RefCounted
## Prompt 2.1 sole owner: frozen tile-field inventory anchored to shipped SimWorld schema (pre-insert).
## Look-mode names interim candidate/project-chosen/non-classic behind VRF-2.1 rows; look surface = Prompt 15.
const IDS := ["VRF-2.1-carried-verify-1","VRF-2.1-carried-verify-2","VRF-2.1-carried-verify-3","VRF-2.1-carried-verify-4","VRF-2.1-deadline-self-1"]
# field|stored|player action|render|pathing|look interim|class(mutated/fixture/open)
const ROWS := [
["shape","byte 0-7","dig/channel/build","glyph","passable/blocked","shape_name","mutated"],
["material","byte 0-51","dig/build","glyph colour","none","material_name","mutated"],
["flora","byte 0-26","chop/grow sim","glyph","tree blocks","flora_name","mutated"],
["designation","bitmask","designate","highlight","job route","designation_names","mutated"],
["fluid_type","byte 0-3","flood sim","glyph","swim/block","fluid_name","fixture"],
["fluid_depth","byte 0-7","flood sim","depth glyph","depth cost","fluid_depth","fixture"],
["temperature","int U 0-60000 cite 2.2","burn/freeze sim","none interim","none","temperature","fixture"],
["biome_id","byte 0-14","none worldgen","grass tint","none","biome_name","fixture"],
["region_id","byte","none worldgen","none","none","region_id","open"],
["tile_flags","bitmask revealed/outside/lit/constructed/cleared","reveal/build","hidden black","unrevealed blocked","revealed/outside/lit","mutated"],
["traffic_cost","int 1/2/5/25 cite 2.2","paint traffic","none","route repriced","traffic_label","mutated"],
["smoothing","byte 0-2","smooth/engrave","glyph","none","smoothing_name","mutated"],
["stockpile","byte 0-4","paint stockpile","glyph","haul route","stockpile_name","mutated"],
["tile_engravings","sparse dict quality/text","engrave","none interim","none","engraving_text","fixture"],
["tile_contaminants","sparse list type/amount/color","spill sim","tint","none","contaminants","fixture"],
["tile_vapors","sparse kind/density","steam sim","glyph","none","vapor","fixture"],
["designation_priority","sparse int 1-7 default4","designate priority","none","job order","designation_priority","mutated"],
["tile_items","derived occupant list item ids","drop/haul","glyph","none","items","mutated"],
["tile_creatures","derived occupant list creature ids","move","glyph","occupancy","creatures","mutated"],
["tile_buildings","derived occupant list building ids","build","glyph","blocked/passable","buildings","mutated"],
]
static func anchor_hash() -> String:
	var s := ""
	for r in ROWS: s += "|".join(r) + "\n"
	return s.sha256_text()
static func counts() -> Dictionary:
	var c := {"mutated":0,"fixture":0,"open":0}
	for r in ROWS: c[r[6]] += 1
	c["total"] = ROWS.size(); return c
## Occupant lists derived-from entity records; never serialised second truth (r10-a-C3).
static func rebuild_occupants(entities: Dictionary, w) -> Dictionary:
	var out := {"tile_items":{},"tile_creatures":{},"tile_buildings":{}}
	for cls in out:
		for id in entities.get(cls, {}):
			var e: Dictionary = entities[cls][id]
			var i: int = w.idx(int(e["x"]), int(e["y"]), int(e["z"]))
			if not out[cls].has(i): out[cls][i] = []
			out[cls][i].append(int(id))
	return out
static func validate_occupants(lists: Dictionary, entities: Dictionary, w) -> Dictionary:
	# invariant: exactly own tile, no dup/missing/foreign; failure fails load cleanly by class, no silent repair/drop/crash (20.6/445.2 cite)
	for cls in ["tile_items","tile_creatures","tile_buildings"]:
		var seen := {}
		for i in lists.get(cls, {}):
			for id in lists[cls][i]:
				if seen.has(id): return {"ok":false,"class":cls,"error":"duplicate occupant %d" % id}
				seen[id] = i
				var e = entities.get(cls, {}).get(id)
				if e == null: return {"ok":false,"class":cls,"error":"foreign occupant %d" % id}
				if w.idx(int(e["x"]),int(e["y"]),int(e["z"])) != i: return {"ok":false,"class":cls,"error":"occupant %d wrong tile" % id}
		for id in entities.get(cls, {}):
			if not seen.has(id): return {"ok":false,"class":cls,"error":"missing occupant %d" % id}
	return {"ok":true}
