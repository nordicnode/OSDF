extends RefCounted
## Flow type surface owner (hazards/fluids flows).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario flow-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 15/0, advance 7s,
## tick delta 617): df.flow_type has exactly 14 keys, dense
## 0..13 in the order tabled below (Miasma=0, Steam=1,
## Mist=2, MaterialDust=3, MagmaMist=4, Smoke=5,
## Dragonfire=6, Fire=7, Web=8, MaterialGas=9,
## MaterialVapor=10, OceanWave=11, SeaFoam=12,
## ItemCloud=13). Base live-flow census was total=0
## (df.global.flows empty; world.flows is not a field).
## dfhack.maps.spawnFlow staged 1 flow of each of 7 safely
## stageable types (Mist, Steam, Smoke, Miasma,
## MaterialDust, MagmaMist, Web) spaced 1 tile apart on flat
## open floor at 11..17,18,180, all density=100,
## MaterialDust mat=0/172 (granite), the other 6
## mat=-1/-1; census while paused total=7, distinct=7,
## 1 of each. A flow record's field surface was exactly
## [density, dest, expanding, guide_id, mat_index,
## mat_type, pos, reuse, type] (9 fields). Granite boulder
## (id 1378) and steel bars (id 1379) controls at the first
## citizen both survived. After the 7s advance the staged
## flows had expanded to total=2213, distinct=5, by type
## Miasma=1094, MaterialDust=662, Smoke=433, Steam=15,
## MagmaMist=9 (Mist and Web gone), citizens still 7.
##
## PARTIAL, named: OSDF now holds the exact 14-key table and
## live flow records in the genuine 9-field shape through
## Simulation.spawn_flow/flow_census, held through ticks
## and save/load, and the 5 types the existing tile_vapors
## renderer knows (Mist, Steam, Smoke, Miasma,
## MaterialDust as dust) also stamp a vapour tile at an
## interim 1..3 density banded from the genuine density
## (100 -> 3); MagmaMist and Web have no glyph yet and are
## record-only. The recorded genuine expansion
## 7 -> 2213 flows across 617 ticks is NOT simulated:
## OSDF flows neither expand, dissipate nor move yet, so
## its post-advance census stays 7 total / 7 distinct
## against genuine 2213 / 5. Natural generation is not
## wired into this store either: waterfall mist and
## water/magma steam still write tile_vapors directly, and
## fire, dragonfire, ocean waves, sea foam, material
## gas/vapour and item clouds have no generator at all.
## Injury, wetting and contamination effects of flows are
## not simulated. dest/expanding/guide_id/reuse carry
## interim defaults (dest=pos, expanding=false,
## guide_id=-1, reuse=false): the genuine scene measured
## the field names only, never their values. The type
## surface above is exact; the behaviour behind it is not.

# Genuine df.flow_type, dense 0..13 in measured order.
const FLOW_TYPES: Array[String] = [
	"Miasma", "Steam", "Mist", "MaterialDust",
	"MagmaMist", "Smoke", "Dragonfire", "Fire",
	"Web", "MaterialGas", "MaterialVapor", "OceanWave",
	"SeaFoam", "ItemCloud",
]

# Genuine df.flow_type: name -> measured value.
const FLOW_TYPE_VALUES := {
	"Miasma": 0, "Steam": 1, "Mist": 2,
	"MaterialDust": 3, "MagmaMist": 4, "Smoke": 5,
	"Dragonfire": 6, "Fire": 7, "Web": 8,
	"MaterialGas": 9, "MaterialVapor": 10,
	"OceanWave": 11, "SeaFoam": 12, "ItemCloud": 13,
}

# Genuine flow record field surface, sorted as read back.
const FIELD_SURFACE: Array[String] = [
	"density", "dest", "expanding", "guide_id",
	"mat_index", "mat_type", "pos", "reuse", "type",
]

# The 7 types the genuine scene safely staged, in its
# staging order (left to right at 11..17,18,180).
const STAGED_TYPES: Array[String] = [
	"Mist", "Steam", "Smoke", "Miasma",
	"MaterialDust", "MagmaMist", "Web",
]

# Existing tile_vapors kinds (glyph_table VAPORS: dust,
# smoke, steam, mist, miasma) each flow type stamps.
# MagmaMist and Web have no vapour kind/glyph yet: "".
const VAPOR_KINDS := {
	"Miasma": "miasma", "Steam": "steam", "Mist": "mist",
	"MaterialDust": "dust", "MagmaMist": "",
	"Smoke": "smoke", "Dragonfire": "", "Fire": "",
	"Web": "", "MaterialGas": "", "MaterialVapor": "",
	"OceanWave": "", "SeaFoam": "", "ItemCloud": "",
}

# Recorded genuine census, labelled recorded only: OSDF
# censuses only the flows it actually holds, and never
# presents these counts as its own.
const GENUINE_CENSUS := {
	"citizens": 7,
	"base_total": 0,
	"staged_total": 7,
	"staged_distinct": 7,
	"staged_density": 100,
	"material_dust_mat_type": 0,
	"material_dust_mat_index": 172,
	"after_total": 2213,
	"after_distinct": 5,
	"after_by_type": {
		"Miasma": 1094, "MaterialDust": 662,
		"Smoke": 433, "Steam": 15, "MagmaMist": 9,
	},
	"tick_delta": 617,
	"controls": ["granite", "steel bars"],
}


static func flow_type_count() -> int:
	return FLOW_TYPES.size()


static func flow_type_name(value: int) -> String:
	if value < 0 or value >= FLOW_TYPES.size():
		return ""
	return FLOW_TYPES[value]


static func flow_type_value(type_name: String) -> int:
	return int(FLOW_TYPE_VALUES.get(type_name, -1))


static func is_flow_type(value: int) -> bool:
	return value >= 0 and value < FLOW_TYPES.size()


static func vapor_kind(type_name: String) -> String:
	return str(VAPOR_KINDS.get(type_name, ""))


## Interim banding of genuine density onto the existing
## tile_vapors 1..3 scale; genuine density thresholds for
## the shade glyphs were not measured by this scene.
static func vapor_density(density: int) -> int:
	if density >= 67:
		return 3
	if density >= 34:
		return 2
	return 1


## One live flow record in the genuine 9-field shape.
## Returns {} for an unknown type name or density <= 0,
## staging nothing. dest/expanding/guide_id/reuse are the
## interim defaults named in the header.
static func make_flow(type_name: String, pos: Vector3i,
		density: int = 100, mat_type: int = -1,
		mat_index: int = -1) -> Dictionary:
	var value := flow_type_value(type_name)
	if value < 0 or density <= 0:
		return {}
	return {
		"type": value,
		"pos": {"x": pos.x, "y": pos.y, "z": pos.z},
		"dest": {"x": pos.x, "y": pos.y, "z": pos.z},
		"density": density,
		"mat_type": mat_type,
		"mat_index": mat_index,
		"expanding": false,
		"guide_id": -1,
		"reuse": false,
	}


static func _is_pos(v: Variant) -> bool:
	if not v is Dictionary:
		return false
	var d: Dictionary = v
	return d.size() == 3 and d.has("x") and d.has("y") \
		and d.has("z")


## Exact-shape check: the 9 genuine fields, no more, a
## known type value, positive density, pos/dest triples.
static func is_valid_flow(rec: Variant) -> bool:
	if not rec is Dictionary:
		return false
	var d: Dictionary = rec
	if d.size() != FIELD_SURFACE.size():
		return false
	for field in FIELD_SURFACE:
		if not d.has(field):
			return false
	return is_flow_type(int(d.get("type", -1))) \
		and int(d.get("density", 0)) > 0 \
		and _is_pos(d.get("pos")) and _is_pos(d.get("dest"))


## Live census in the genuine readback shape: total,
## distinct types, by-type counts and up to 10 samples
## formatted as genuine read them back. Invalid records
## are counted, never silently folded into a type.
static func census(flows: Array) -> Dictionary:
	var by_type: Dictionary = {}
	var samples: Array[String] = []
	var invalid := 0
	for rec in flows:
		if not is_valid_flow(rec):
			invalid += 1
			continue
		var d: Dictionary = rec
		var type_name := flow_type_name(int(d["type"]))
		by_type[type_name] = int(by_type.get(type_name, 0)) + 1
		if samples.size() < 10:
			var p: Dictionary = d["pos"]
			samples.append("%s@%d,%d,%d density=%d mat=%d/%d" % [
				type_name, int(p["x"]), int(p["y"]),
				int(p["z"]), int(d["density"]),
				int(d["mat_type"]), int(d["mat_index"])])
	return {
		"total": flows.size() - invalid,
		"distinct": by_type.size(),
		"by_type": by_type,
		"samples": samples,
		"invalid": invalid,
	}


## Owner tables self-consistent and the recorded genuine
## census internally consistent (after-advance by-type
## counts sum to the recorded total, staged types are a
## subset of the table). Empty array = valid.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if FLOW_TYPES.size() != 14 \
			or FLOW_TYPE_VALUES.size() != 14:
		problems.append("flow_type table is not 14 keys")
	for i in FLOW_TYPES.size():
		if flow_type_value(FLOW_TYPES[i]) != i:
			problems.append("flow_type %s is not dense at %d"
				% [FLOW_TYPES[i], i])
	if FIELD_SURFACE.size() != 9:
		problems.append("field surface is not 9 fields")
	for type_name in STAGED_TYPES:
		if flow_type_value(type_name) < 0:
			problems.append("staged type %s not in table"
				% type_name)
	var after_sum := 0
	for type_name in GENUINE_CENSUS["after_by_type"]:
		after_sum += int(
			GENUINE_CENSUS["after_by_type"][type_name])
	if after_sum != int(GENUINE_CENSUS["after_total"]):
		problems.append("genuine after census does not sum")
	if (GENUINE_CENSUS["after_by_type"] as Dictionary).size() \
			!= int(GENUINE_CENSUS["after_distinct"]):
		problems.append("genuine after distinct mismatch")
	return problems
