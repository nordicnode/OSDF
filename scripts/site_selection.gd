class_name SiteSelection
extends RefCounted

## Vertical slice Step 3: site selection + finder over Step 2 fields.
## PARTIAL. Genuine pins (DF2014 Embark/Site finder + captures 75/76):
## local 16x16 embark tiles in one region tile, rectangle 2..16,
## arrows region cursor, umkh/UMKH move/resize, F-keys cycle biomes
## in rectangle, Tab cycles biome/Neighbors/Your Civilization/
## Relative Elevation/Cliff Indicator, readout labels and layer
## vocabulary, finder 16 rows, N/A inert, whole-world search,
## matches marked, best candidate when no perfect site.
## Interim (VERIFY row): band thresholds, geology roll probabilities,
## local-tile variation, notes/neighbours contents pre-Step-4.

const WorldGen = preload("res://scripts/world_generation.gd")

const MODES: Array[String] = ["biome", "neighbors", "civilization",
	"elevation", "cliff"]
const MODE_TITLES: Array[String] = ["", "Neighbors",
	"Your Civilization", "Relative Elevation", "Cliff Indicator"]

const GENUINE: Dictionary = {
	"local_16x16_evidenced": true, "rectangle_2_16_evidenced": true,
	"finder_rows_evidenced": true, "finder_search_evidenced": true,
	"tab_cycle_evidenced": true, "readout_labels_evidenced": true,
	"band_thresholds_evidenced": false,
	"geology_probabilities_evidenced": false,
	"notes_contents_evidenced": false,
	"neighbours_contents_evidenced": false,
}

static func dims(section: Dictionary) -> Vector2i:
	var p: Dictionary = section.get("params", {})
	return Vector2i(int(p.get("dim_x", 0)), int(p.get("dim_y", 0)))

static func has_fields(section: Dictionary) -> bool:
	var d := dims(section)
	if d.x <= 0 or d.y <= 0: return false
	return WorldGen.decode_field(section, "biome").size() == d.x * d.y

static func _hash(seed_val: int, x: int, y: int, salt: int) -> int:
	var h: int = (x * 374761393 + y * 668265263
		+ seed_val * 1442695041 + salt * 2246822519) & 0x7FFFFFFF
	h = ((h ^ (h >> 13)) * 1274126177) & 0x7FFFFFFF
	return h

## Decoded field bundle, decoded once per search/render pass.
static func bundle(section: Dictionary) -> Dictionary:
	var d := dims(section)
	return {
		"dim_x": d.x, "dim_y": d.y,
		"seed": int(section.get("seed", 1337)),
		"params": section.get("params", {}),
		"elevation": WorldGen.decode_field(section, "elevation"),
		"temperature": WorldGen.decode_field(section, "temperature"),
		"rainfall": WorldGen.decode_field(section, "rainfall"),
		"drainage": WorldGen.decode_field(section, "drainage"),
		"savagery": WorldGen.decode_field(section, "savagery"),
		"volcanism": WorldGen.decode_field(section, "volcanism"),
		"evil": WorldGen.decode_field(section, "evil"),
		"biome": WorldGen.decode_field(section, "biome"),
	}

static func tile(b: Dictionary, x: int, y: int) -> Dictionary:
	var dim_x: int = int(b["dim_x"])
	var dim_y: int = int(b["dim_y"])
	x = clampi(x, 0, maxi(0, dim_x - 1))
	y = clampi(y, 0, maxi(0, dim_y - 1))
	var i: int = y * dim_x + x
	var elev: PackedByteArray = b["elevation"]
	var e: int = 0
	if elev.size() >= (i + 1) * 2:
		e = elev[i * 2] | (elev[i * 2 + 1] << 8)
	var biome_idx: int = int((b["biome"] as PackedByteArray)[i]) \
		if (b["biome"] as PackedByteArray).size() > i else 6
	return {
		"x": x, "y": y, "elevation": e,
		"temperature": int((b["temperature"] as PackedByteArray)[i]),
		"rainfall": int((b["rainfall"] as PackedByteArray)[i]),
		"drainage": int((b["drainage"] as PackedByteArray)[i]),
		"savagery": int((b["savagery"] as PackedByteArray)[i]),
		"volcanism": int((b["volcanism"] as PackedByteArray)[i]),
		"evil": int((b["evil"] as PackedByteArray)[i]),
		"biome": WorldGen.BIOME_KEYS[clampi(biome_idx, 0,
			WorldGen.BIOME_KEYS.size() - 1)],
		"land": e >= 100,
	}

## Per-region-tile geology roll, deterministic in world seed + tile.
## Probabilities interim; vocabulary genuine.
static func geology(b: Dictionary, t: Dictionary) -> Dictionary:
	var seed_val: int = int(b["seed"])
	var x: int = int(t["x"]); var y: int = int(t["y"])
	var params: Dictionary = b.get("params", {})
	var scarcity: int = int(params.get("mineral_scarcity", 2500))
	# Lower scarcity number = more minerals (genuine direction).
	var metal_bonus: int = 0
	if scarcity <= 100: metal_bonus = 30
	elif scarcity <= 500: metal_bonus = 18
	elif scarcity <= 2500: metal_bonus = 8
	elif scarcity >= 50000: metal_bonus = -18
	var rain: int = int(t["rainfall"]); var drain: int = int(t["drainage"])
	var elev: int = int(t["elevation"])
	var soil_roll: int = _hash(seed_val, x, y, 101) % 100
	var soil: int = 0 # 0 none 1 little 2 some 3 deep 4 very deep
	if elev < 100: soil = 0
	elif elev >= 300: soil = 1 if soil_roll < 40 else 0
	else:
		var base: int = soil_roll + (rain - drain) / 4
		if base < 12: soil = 0
		elif base < 42: soil = 1
		elif base < 70: soil = 2
		elif base < 90: soil = 3
		else: soil = 4
	var clay: bool = soil > 0 and drain < 65 \
		and _hash(seed_val, x, y, 103) % 100 < 45
	var shallow_clay: bool = clay and soil <= 1
	var flux: bool = elev >= 100 \
		and _hash(seed_val, x, y, 107) % 100 < 30
	var shallow: int = 0
	var sr: int = _hash(seed_val, x, y, 109) % 100 + metal_bonus
	if elev >= 100:
		if sr >= 78: shallow = 2
		elif sr >= 42: shallow = 1
	var deep: int = 0
	var dr: int = _hash(seed_val, x, y, 113) % 100 + metal_bonus
	if elev >= 100:
		if dr >= 72: deep = 2
		elif dr >= 34: deep = 1
	# Aquifer: wet, poorly drained lowland. 0 none 1 light 2 heavy.
	var aquifer: int = 0
	if elev >= 100 and elev < 240 and rain >= 45 and drain <= 60:
		var ar: int = _hash(seed_val, x, y, 127) % 100
		if ar < 22: aquifer = 2
		elif ar < 55: aquifer = 1
	var river: bool = elev >= 100 and elev < 230 and rain >= 40 \
		and drain <= 70 and _hash(seed_val, x, y, 131) % 100 < 38
	return {"soil": soil, "clay": clay, "shallow_clay": shallow_clay,
		"flux": flux, "shallow_metals": shallow, "deep_metals": deep,
		"aquifer": aquifer, "river": river}

static func temperature_label(temp: int) -> String:
	if temp <= 18: return "Freezing"
	if temp <= 34: return "Cold"
	if temp <= 55: return "Temperate"
	if temp <= 72: return "Warm"
	if temp <= 88: return "Hot"
	return "Scorching"

static func biome_label(t: Dictionary) -> String:
	var rain: int = int(t["rainfall"])
	var temp: int = int(t["temperature"])
	match str(t["biome"]):
		"ocean": return "Ocean"
		"glacier": return "Glacier"
		"tundra": return "Tundra"
		"desert": return "Sand Desert" if rain <= 10 else "Rocky Wasteland"
		"badlands": return "Badlands"
		"savanna": return "Tropical Savanna" if temp >= 72 \
			else "Temperate Savanna"
		"dense_forest":
			if temp >= 72: return "Tropical Moist Broadleaf Forest"
			return "Temperate Broadleaf Forest" if rain >= 70 \
				else "Temperate Coniferous Forest"
		"highland_ridge": return "Mountain"
		"mountain": return "Mountain"
		"swamp": return "Temperate Freshwater Swamp" if temp < 72 \
			else "Tropical Freshwater Swamp"
		"riverbank": return "Temperate Grassland"
		_:
			if rain >= 45: return "Temperate Shrubland"
			return "Temperate Grassland"

static func trees_label(t: Dictionary) -> String:
	match str(t["biome"]):
		"ocean", "glacier", "desert", "badlands", "mountain":
			return "None"
		"tundra", "highland_ridge": return "Scarce"
		"dense_forest":
			return "Heavily Forested" if int(t["rainfall"]) >= 72 \
				else "Woodland"
		"swamp": return "Woodland"
		"savanna": return "Sparse"
		_:
			var rain: int = int(t["rainfall"])
			if rain >= 55: return "Woodland"
			if rain >= 38: return "Sparse"
			return "Scarce"

static func vegetation_label(t: Dictionary) -> String:
	match str(t["biome"]):
		"ocean", "glacier", "desert", "mountain": return "None"
		"tundra", "badlands", "highland_ridge": return "Sparse"
		"dense_forest", "swamp": return "Thick"
		_:
			return "Moderate" if int(t["rainfall"]) >= 35 else "Sparse"

static func surroundings_label(t: Dictionary) -> String:
	# evil field: low = good, mid = neutral, high = evil (interim).
	var evil: int = int(t["evil"]); var sav: int = int(t["savagery"])
	var align: int = 0 if evil < 33 else (1 if evil <= 66 else 2)
	var wild: int = 0 if sav < 33 else (1 if sav <= 66 else 2)
	var table: Array = [
		["Serene", "Mirthful", "Joyous Wilds"],
		["Calm", "Wilderness", "Untamed Wilds"],
		["Sinister", "Haunted", "Terrifying"]]
	return str(table[align][wild])

## Readout colours (CP437 slots), censused 2026-12-20 from classic
## embark captures (wiki Embark.jpg, osradar/halestrom/girder/
## volcano PNGs; exact RGB in volcano/osradar). Evidenced:
## clay RED(4), soil BROWN(6), aquifer BLUE(1, diluted-pixel
## census vs clay), shallow metal(s) WHITE(15), deep metal(s)
## LGRAY(7), flux LGRAY(7), Temperate LGREEN(10), Warm YELLOW(14),
## Trees None LRED(12)/Sparse LGRAY(7), Vegetation None
## LRED(12)/Moderate LGRAY(7)/Thick LGREEN(10), Wilderness
## GREEN(2), Untamed Wilds YELLOW(14), Haunted LMAGENTA(13),
## brook/stream LGRAY(7). Remaining values interim gradient
## guesses (VERIFY): temperature extremes, Woodland/Heavily,
## Scarce, good/evil surroundings other than Haunted.
static func layer_colour(label: String) -> int:
	if label.contains("aquifer"): return 1
	if label.contains("Clay"): return 4
	if label.contains("soil"): return 6
	if label.begins_with("Shallow metal"): return 15
	return 7  # Deep metal(s), Flux stone layer

static func temperature_colour(label: String) -> int:
	match label:
		"Freezing": return 11
		"Cold": return 3
		"Warm": return 14
		"Hot": return 12
		"Scorching": return 4
		_: return 10  # Temperate

static func trees_colour(label: String) -> int:
	match label:
		"None": return 12
		"Woodland": return 2
		"Heavily Forested": return 10
		_: return 7  # Sparse, Scarce

static func vegetation_colour(label: String) -> int:
	match label:
		"None": return 12
		"Thick": return 10
		_: return 7  # Sparse, Moderate

static func surroundings_colour(label: String) -> int:
	match label:
		"Wilderness": return 2
		"Untamed Wilds": return 14
		"Haunted": return 13
		"Sinister": return 5
		"Terrifying": return 12
		"Mirthful", "Joyous Wilds": return 11
		_: return 10  # Serene, Calm

static func soil_label(soil: int) -> String:
	return ["", "Little soil", "Some soil", "Deep soil",
		"Very deep soil"][clampi(soil, 0, 4)]

## Full readout for one region tile.
static func readout(b: Dictionary, x: int, y: int) -> Dictionary:
	var t := tile(b, x, y)
	var g := geology(b, t)
	# Genuine layer order (classic embark captures): clay, soil,
	# aquifer, shallow metal(s), deep metal(s), flux.
	var layers: Array[String] = []
	if bool(g["clay"]):
		layers.append("Shallow Clay" if bool(g["shallow_clay"]) else "Clay")
	var sl := soil_label(int(g["soil"]))
	if sl != "": layers.append(sl)
	if int(g["aquifer"]) == 2: layers.append("Heavy aquifer")
	elif int(g["aquifer"]) == 1: layers.append("Light aquifer")
	if int(g["shallow_metals"]) >= 2: layers.append("Shallow metals")
	elif int(g["shallow_metals"]) == 1: layers.append("Shallow metal")
	if int(g["deep_metals"]) >= 2: layers.append("Deep metals")
	elif int(g["deep_metals"]) == 1: layers.append("Deep metal")
	if bool(g["flux"]): layers.append("Flux stone layer")
	return {"tile": t, "geology": g, "biome_label": biome_label(t),
		"temperature_label": temperature_label(int(t["temperature"])),
		"trees_label": trees_label(t),
		"vegetation_label": vegetation_label(t),
		"surroundings_label": surroundings_label(t),
		"layers": layers, "river": bool(g["river"])}

## Biomes present in the local rectangle: the region tile's biome
## plus deterministic local variation toward neighbouring tiles.
## Returns [{biome, label, cells: Array[Vector2i] in 16x16}].
static func local_biomes(b: Dictionary, reg_x: int, reg_y: int,
		loc_x: int, loc_y: int, loc_w: int, loc_h: int) -> Array:
	var by_key := {}
	var order: Array[String] = []
	for ly in range(loc_y, loc_y + loc_h):
		for lx in range(loc_x, loc_x + loc_w):
			# Local tile inherits region biome; edge tiles may take
			# the neighbouring region tile's biome (interim model).
			var nx: int = reg_x; var ny: int = reg_y
			if lx == 0: nx = reg_x - 1
			elif lx == 15: nx = reg_x + 1
			if ly == 0: ny = reg_y - 1
			elif ly == 15: ny = reg_y + 1
			var t := tile(b, nx, ny)
			var key: String = str(t["biome"])
			if not by_key.has(key):
				by_key[key] = {"biome": key, "label": biome_label(t),
					"tile": t, "cells": []}
				order.append(key)
			(by_key[key]["cells"] as Array).append(Vector2i(lx, ly))
	# Dominant (most cells) first, genuine default view.
	order.sort_custom(func(a: String, c: String) -> bool:
		return (by_key[a]["cells"] as Array).size() \
			> (by_key[c]["cells"] as Array).size())
	var out: Array = []
	for k in order: out.append(by_key[k])
	return out

static func _band(value: int, want: String) -> bool:
	match want:
		"Low": return value < 34
		"Medium": return value >= 34 and value <= 66
		"High": return value > 66
	return true

static func _criterion_match(b: Dictionary, t: Dictionary,
		g: Dictionary, label: String, want: String) -> bool:
	if want == "N/A": return true
	match label:
		"Savagery": return _band(int(t["savagery"]), want)
		"Evil": return _band(int(t["evil"]), want)
		"Elevation":
			var e: int = int(t["elevation"])
			match want:
				"Low": return e >= 100 and e < 170
				"Medium": return e >= 170 and e < 260
				"High": return e >= 260
		"Temperature":
			var temp: int = int(t["temperature"])
			match want:
				"Low": return temp <= 25 # freezing only (wiki)
				"Medium": return temp > 25 and temp <= 88
				"High": return temp > 88
		"Rain": return _band(int(t["rainfall"]), want)
		"Drainage": return _band(int(t["drainage"]), want)
		"Flux Stone Layer": return bool(g["flux"]) == (want == "Yes")
		"Aquifer (Light)":
			return (int(g["aquifer"]) == 1) == (want == "Yes")
		"Aquifer (Heavy)":
			return (int(g["aquifer"]) == 2) == (want == "Yes")
		"River": return bool(g["river"]) == (want == "Yes")
		"Shallow Metal":
			match want:
				"None": return int(g["shallow_metals"]) == 0
				"Yes": return int(g["shallow_metals"]) >= 1
				"Multiple": return int(g["shallow_metals"]) >= 2
		"Deep Metal":
			match want:
				"None": return int(g["deep_metals"]) == 0
				"Yes": return int(g["deep_metals"]) >= 1
				"Multiple": return int(g["deep_metals"]) >= 2
		"Soil":
			match want:
				"None": return int(g["soil"]) == 0
				"<=Little": return int(g["soil"]) <= 1
				"<=Some": return int(g["soil"]) <= 2
				"<=Deep": return int(g["soil"]) <= 3
		"Clay": return bool(g["clay"]) == (want == "Yes")
	return true

## Whole-world finder search. criteria: [{label, values, idx}].
## Returns best candidate + all perfect matches (capped list).
static func search(b: Dictionary, criteria: Array) -> Dictionary:
	var dim_x: int = int(b["dim_x"]); var dim_y: int = int(b["dim_y"])
	var active: Array = []
	for c in criteria:
		var cd: Dictionary = c
		var label: String = str(cd.get("label", ""))
		if label in ["X Dimension", "Y Dimension"]: continue
		var vals: Array = cd.get("values", ["N/A"])
		var want: String = str(vals[clampi(int(cd.get("idx", 0)),
			0, vals.size() - 1)])
		if want != "N/A":
			active.append({"label": label, "want": want})
	var best := {"x": -1, "y": -1, "score": -1}
	var matches: Array = []
	for y in range(dim_y):
		for x in range(dim_x):
			var t := tile(b, x, y)
			if not bool(t["land"]): continue
			var g := geology(b, t)
			var score := 0
			for a in active:
				if _criterion_match(b, t, g, str(a["label"]),
						str(a["want"])):
					score += 1
			if score > int(best["score"]):
				best = {"x": x, "y": y, "score": score}
			if score == active.size() and matches.size() < 512:
				matches.append(Vector2i(x, y))
	return {"best": best, "matches": matches,
		"active": active.size(),
		"perfect": int(best["score"]) == active.size()
			and int(best["x"]) >= 0}

## First land tile at/after centre, for initial cursor placement.
static func initial_cursor(b: Dictionary) -> Vector2i:
	var dim_x: int = int(b["dim_x"]); var dim_y: int = int(b["dim_y"])
	var cx: int = dim_x / 2; var cy: int = dim_y / 2
	for r in range(maxi(dim_x, dim_y)):
		for y in range(maxi(0, cy - r), mini(dim_y, cy + r + 1)):
			for x in range(maxi(0, cx - r), mini(dim_x, cx + r + 1)):
				var t := tile(b, x, y)
				if bool(t["land"]) and str(t["biome"]) not in ["mountain", "highland_ridge", "glacier"]:
					return Vector2i(x, y)
	return Vector2i(cx, cy)
