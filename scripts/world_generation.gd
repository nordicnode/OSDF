class_name WorldGeneration
extends RefCounted

## Vertical slice Step 2: real world record + field generation.
## PARTIAL. Genuine pins: basic sizes 17/33/65/129/257 region tiles,
## history 5/125/250/550/1050 years, civ/site/beast tables by size
## (DF2014 wiki World generation), mineral scarcity
## 50000/10000/2500/500/100 (DF2014 Advanced world generation),
## preset dims/caps/EMBARK_POINTS:1504/END_YEAR:1050 (shipped
## 0.47.05 world_gen.txt), fields seeded then fractally filled,
## rejection on criteria (DF2014 + Toady interview summary).
## Interim (VERIFY row): exact fractal algorithm, savagery bias
## mapping, rejection thresholds, biome thresholds, evil/good
## placement, temperature scale. No history simulation here
## (Step 4); counters on the generation screen are field tallies.

const SIZES: Array[int] = [17, 33, 65, 129, 257]
const HISTORY_YEARS: Array[int] = [5, 125, 250, 550, 1050]
# [level][size_idx]
const CIVS: Array = [
	[3, 4, 6, 8, 10], [4, 6, 9, 13, 20], [5, 9, 14, 24, 40],
	[7, 13, 24, 44, 80], [10, 20, 40, 80, 160]]
const SITES: Array = [
	[4, 17, 66, 260, 375], [13, 51, 198, 780, 1125],
	[18, 68, 264, 1040, 1500], [27, 102, 396, 1560, 2000],
	[36, 136, 528, 2000, 2000]]
# [level][size_idx] = [megabeast, semimegabeast, titan]
const BEASTS: Array = [
	[[0,1,0],[0,1,0],[2,4,1],[9,18,4],[37,75,16]],
	[[0,1,0],[0,1,0],[3,6,2],[13,27,6],[56,112,24]],
	[[1,2,1],[1,2,1],[4,9,3],[18,37,9],[75,150,33]],
	[[1,3,1],[1,3,1],[6,13,4],[27,55,13],[112,225,49]],
	[[2,4,2],[2,4,2],[8,18,6],[36,74,18],[150,300,66]]]
const MINERAL_SCARCITY: Array[int] = [50000, 10000, 2500, 500, 100]
const SAVAGERY_BIAS: Array[int] = [-30, -15, 0, 15, 30] # interim
const FORGOTTEN_BEASTS: Array[int] = [12, 27, 75, 243, 867]

# Shipped 0.47.05 world_gen.txt preset subset (exact values).
const PRESETS: Array[Dictionary] = [
	{"title":"LARGE ISLAND","dim":257,"island":true,"civs":40,"sites":1500,"mega":75,"semi":150,"titan":33,"peak_min":12,"ocean_edge":4,"volcano_min":4,"elev_var":1600},
	{"title":"LARGE REGION","dim":257,"island":false,"civs":40,"sites":1500,"mega":75,"semi":150,"titan":33,"peak_min":50,"ocean_edge":0,"volcano_min":15,"elev_var":800},
	{"title":"MEDIUM ISLAND","dim":129,"island":true,"civs":24,"sites":1040,"mega":18,"semi":37,"titan":9,"peak_min":3,"ocean_edge":4,"volcano_min":1,"elev_var":1600},
	{"title":"MEDIUM REGION","dim":129,"island":false,"civs":40,"sites":1040,"mega":18,"semi":37,"titan":9,"peak_min":12,"ocean_edge":0,"volcano_min":3,"elev_var":401},
	{"title":"SMALL ISLAND","dim":65,"island":true,"civs":14,"sites":264,"mega":4,"semi":9,"titan":3,"peak_min":1,"ocean_edge":4,"volcano_min":1,"elev_var":800},
	{"title":"SMALL REGION","dim":65,"island":false,"civs":10,"sites":264,"mega":4,"semi":9,"titan":3,"peak_min":3,"ocean_edge":0,"volcano_min":1,"elev_var":202},
	{"title":"SMALLER ISLAND","dim":33,"island":true,"civs":9,"sites":68,"mega":1,"semi":2,"titan":1,"peak_min":1,"ocean_edge":4,"volcano_min":1,"elev_var":401},
	{"title":"SMALLER REGION","dim":33,"island":false,"civs":5,"sites":68,"mega":1,"semi":2,"titan":1,"peak_min":1,"ocean_edge":0,"volcano_min":1,"elev_var":102},
	{"title":"POCKET ISLAND","dim":17,"island":true,"civs":6,"sites":18,"mega":1,"semi":2,"titan":1,"peak_min":1,"ocean_edge":4,"volcano_min":1,"elev_var":401},
	{"title":"POCKET REGION","dim":17,"island":false,"civs":5,"sites":18,"mega":1,"semi":2,"titan":1,"peak_min":1,"ocean_edge":0,"volcano_min":1,"elev_var":52},
]

const BiomeTypesOwner = preload("res://scripts/biome_types.gd") # biome-types census, genuine staged 2026-12-21

const BIOME_KEYS: Array[String] = [
	"ocean", "glacier", "tundra", "desert", "badlands", "savanna",
	"temperate_grassland", "dense_forest", "highland_ridge", "mountain",
	"swamp", "riverbank"]

const GENUINE: Dictionary = {
	"sizes_evidenced": true, "history_years_evidenced": true,
	"civ_site_beast_tables_evidenced": true,
	"mineral_scarcity_evidenced": true, "presets_evidenced": true,
	"fractal_fill_evidenced": true, "rejection_evidenced": true,
	"exact_fractal_algorithm_evidenced": false,
	"savagery_bias_evidenced": false,
	"rejection_thresholds_evidenced": false,
	"biome_thresholds_evidenced": false,
	"history_simulation_evidenced": false,
}

static func basic_params(cfg: Dictionary) -> Dictionary:
	var size_idx: int = clampi(int(cfg.get("size_idx", 3)), 0, 4)
	var hist_idx: int = clampi(int(cfg.get("history_idx", 2)), 0, 4)
	var civs_idx: int = clampi(int(cfg.get("civs_idx", 2)), 0, 4)
	var sites_idx: int = clampi(int(cfg.get("sites_idx", 2)), 0, 4)
	var beasts_idx: int = clampi(int(cfg.get("beasts_idx", 2)), 0, 4)
	var sav_idx: int = clampi(int(cfg.get("savagery_idx", 2)), 0, 4)
	var min_idx: int = clampi(int(cfg.get("minerals_idx", 2)), 0, 4)
	var beasts: Array = BEASTS[beasts_idx][size_idx]
	return {
		"mode": "basic", "size_idx": size_idx,
		"dim_x": SIZES[size_idx], "dim_y": SIZES[size_idx],
		"island": false, "end_year": HISTORY_YEARS[hist_idx],
		"history_idx": hist_idx,
		"total_civ_number": int(CIVS[civs_idx][size_idx]),
		"site_cap": int(SITES[sites_idx][size_idx]),
		"megabeast_cap": int(beasts[0]), "semimegabeast_cap": int(beasts[1]),
		"titan_number": int(beasts[2]),
		"forgotten_beast_number": FORGOTTEN_BEASTS[size_idx],
		"savagery_idx": sav_idx, "savagery_bias": SAVAGERY_BIAS[sav_idx],
		"mineral_scarcity": MINERAL_SCARCITY[min_idx],
		"minerals_idx": min_idx, "embark_points": 1504,
		"total_civ_population": 15000,
		"peak_min": [0, 0, 1, 3, 12][size_idx],
		"ocean_edge_min": 0, "volcano_min": [0, 0, 1, 1, 4][size_idx],
		"elev_var": [52, 102, 202, 401, 800][size_idx],
		"world_name": str(cfg.get("world_name", "")),
	}

static func advanced_params(preset_idx: int, param_vals: Dictionary,
		cfg: Dictionary) -> Dictionary:
	var p: Dictionary = PRESETS[clampi(preset_idx, 0, PRESETS.size() - 1)]
	return {
		"mode": "advanced", "preset_title": str(p["title"]),
		"dim_x": int(p["dim"]), "dim_y": int(p["dim"]),
		"island": bool(p["island"]),
		"end_year": clampi(int(param_vals.get("end_year", 1050)), 2, 10000),
		"total_civ_number": int(p["civs"]),
		"site_cap": clampi(int(param_vals.get("site_cap", int(p["sites"]))), 0, 10000),
		"megabeast_cap": int(p["mega"]), "semimegabeast_cap": int(p["semi"]),
		"titan_number": int(p["titan"]),
		"savagery_idx": 2, "savagery_bias": 0, "mineral_scarcity": 2500,
		"minerals_idx": 2,
		"embark_points": clampi(int(param_vals.get("embark_points", 1504)), 0, 10000),
		"total_civ_population": clampi(int(param_vals.get("pop_cap", 15000)), 0, 100000),
		"beast_end_year": clampi(int(param_vals.get("megabeast_check_year", 300)), 0, 10000),
		"beast_dead_pct": clampi(int(param_vals.get("beasts_dead_pct", 80)), 0, 100),
		"cull_historical_figures": clampi(int(param_vals.get("cull_unimportant", 0)), 0, 1),
		"reveal_all_history": clampi(int(param_vals.get("reveal_all_events", 1)), 0, 1),
		"peak_min": int(p["peak_min"]), "ocean_edge_min": int(p["ocean_edge"]),
		"volcano_min": int(p["volcano_min"]), "elev_var": int(p["elev_var"]),
		"world_name": str(cfg.get("world_name", "")),
	}

## Step 5: advanced-set consumption helpers. Absent advanced block
## (basic mode) keeps Step 2 behaviour exactly.
static func _adv(params: Dictionary) -> Dictionary:
	return params.get("advanced", {}) \
		if params.get("advanced") is Dictionary else {}

static func _tok(params: Dictionary, token: String, part: int,
		fallback: int) -> int:
	var vals: Dictionary = _adv(params).get("values", {})
	var parts := str(vals.get(token, "")).split(":")
	if part < parts.size() and parts[part].is_valid_int():
		return int(parts[part])
	return fallback

static func _weighted(params: Dictionary, freq_token: String,
		v: float) -> float:
	var mesh := _tok(params, freq_token, 0, 1)
	if mesh <= 1:
		return v
	var weights: Array[float] = []
	var total := 0.0
	for b in range(5):
		var w := float(maxi(0, _tok(params, freq_token, b + 1, 1)))
		weights.append(w)
		total += w
	if total <= 0.0:
		return v
	# Piecewise remap: band b of input spans weight share of output.
	var band := clampi(int(v * 5.0), 0, 4)
	var before := 0.0
	for b in range(band):
		before += weights[b]
	var frac := v * 5.0 - float(band)
	return clampf((before + weights[band] * frac) / total, 0.0, 1.0)

static func _terrain(params: Dictionary, token: String,
		freq_token: String, v: float, dflt_min: float,
		dflt_max: float) -> float:
	if _adv(params).is_empty():
		return lerpf(dflt_min, dflt_max, v)
	var mn := float(_tok(params, token, 0, int(dflt_min)))
	var mx := float(_tok(params, token, 1, int(dflt_max)))
	return lerpf(mn, mx, _weighted(params, freq_token, v))

static func _noise_field(dim_x: int, dim_y: int, seed_val: int,
		salt: int, scale: float) -> PackedFloat32Array:
	# Seeded fractal fill (native FastNoiseLite value noise).
	var noise := FastNoiseLite.new()
	noise.noise_type = FastNoiseLite.TYPE_VALUE
	noise.seed = seed_val * 31 + salt
	noise.frequency = scale * 1.5
	noise.fractal_type = FastNoiseLite.FRACTAL_FBM
	noise.fractal_octaves = 5
	var out := PackedFloat32Array()
	out.resize(dim_x * dim_y)
	for y in range(dim_y):
		for x in range(dim_x):
			out[y * dim_x + x] = noise.get_noise_2d(
				float(x), float(y)) * 0.5 + 0.5
	return out

## One generation phase. state carries PackedByteArrays between
## phases so the progress screen shows real work, one phase/frame.
## Phases: 1 elevation, 2 temperature+rainfall, 3 drainage+
## savagery+volcanism+evil, 4 biome, 5 rejection check.
static func generate_phase(state: Dictionary, phase: int) -> Dictionary:
	var params: Dictionary = state["params"]
	var seed_val: int = int(state["seed"]) + int(state.get("attempt", 0)) * 7919
	var dim_x: int = int(params["dim_x"])
	var dim_y: int = int(params["dim_y"])
	var n: int = dim_x * dim_y
	var scale: float = 4.0 / float(maxi(dim_x, dim_y))
	if phase == 1:
		var elev := PackedByteArray()
		elev.resize(n * 2)
		var island: bool = bool(params.get("island", false))
		var var_scale: float = scale * clampf(
			float(_tok(params, "ELEVATION", 2, 401)) / 401.0, 0.2, 4.0) \
			if not _adv(params).is_empty() else scale
		var field := _noise_field(dim_x, dim_y, seed_val, 11, var_scale)
		for y in range(dim_y):
			for x in range(dim_x):
				var v: float = field[y * dim_x + x]
				var e: float = _terrain(params, "ELEVATION",
					"ELEVATION_FREQUENCY", pow(v, 1.3), -60.0, 400.0)
				if island:
					var dx: float = (float(x) / float(dim_x - 1)) * 2.0 - 1.0
					var dy: float = (float(y) / float(dim_y - 1)) * 2.0 - 1.0
					var d: float = sqrt(dx * dx + dy * dy)
					e = lerpf(e, 10.0, clampf((d - 0.55) / 0.45, 0.0, 1.0))
				var ei: int = clampi(int(round(e)), 0, 400)
				var i: int = y * dim_x + x
				elev[i * 2] = ei & 0xFF
				elev[i * 2 + 1] = (ei >> 8) & 0xFF
		var erosion := _tok(params, "EROSION_CYCLE_COUNT", 0, 0)
		for _pass in range(mini(3, erosion / 100)):
			var blurred := elev.duplicate()
			for y2 in range(dim_y):
				for x2 in range(dim_x):
					var sum := 0
					var cnt := 0
					for d in [[0, 0], [1, 0], [-1, 0], [0, 1], [0, -1]]:
						var nx: int = x2 + d[0]
						var ny: int = y2 + d[1]
						if nx >= 0 and ny >= 0 and nx < dim_x and ny < dim_y:
							sum += _elev_at(elev, dim_x, nx, ny)
							cnt += 1
					var bi: int = (y2 * dim_x + x2) * 2
					var bv: int = sum / maxi(1, cnt)
					blurred[bi] = bv & 0xFF
					blurred[bi + 1] = (bv >> 8) & 0xFF
			elev = blurred
		state["elevation"] = elev
	elif phase == 2:
		var temp := PackedByteArray(); temp.resize(n)
		var rain := PackedByteArray(); rain.resize(n)
		var elev: PackedByteArray = state["elevation"]
		var tfield := _noise_field(dim_x, dim_y, seed_val, 23, scale)
		var rfield := _noise_field(dim_x, dim_y, seed_val, 37, scale)
		for y in range(dim_y):
			# Pole placement (Step 5): NONE flat, SOUTH flips,
			# NORTH_AND_SOUTH cold both edges; else cold top.
			var lat: float = float(y) / float(maxi(1, dim_y - 1))
			var pole := str((_adv(params).get("values", {}) as Dictionary).get(
				"POLE", "NORTH_AND_OR_SOUTH"))
			if pole == "NONE":
				lat = 0.5
			elif pole == "SOUTH":
				lat = 1.0 - lat
			elif pole == "NORTH_AND_SOUTH":
				lat = absf(lat - 0.5) * 2.0
			for x in range(dim_x):
				var i: int = y * dim_x + x
				var ei: int = elev[i * 2] | (elev[i * 2 + 1] << 8)
				var tn: float = tfield[i]
				var t: float
				if _adv(params).is_empty():
					t = 15.0 + lat * 65.0 + (tn - 0.5) * 24.0
				else:
					t = _terrain(params, "TEMPERATURE",
						"TEMPERATURE_FREQUENCY", tn, 25.0, 75.0) \
						+ (lat - 0.5) * 65.0
				t -= maxf(0.0, float(ei - 150)) * 0.09
				temp[i] = clampi(int(round(t)), 0, 100)
				var rn: float = _terrain(params, "RAINFALL",
					"RAIN_FREQUENCY", rfield[i], 0.0, 100.0)
				if _tok(params, "OROGRAPHIC_PRECIPITATION", 0, 0) != 0:
					rn -= maxf(0.0, float(ei - 200)) * 0.1
				rain[i] = clampi(int(round(rn)), 0, 100)
		state["temperature"] = temp
		state["rainfall"] = rain
	elif phase == 3:
		var drain := PackedByteArray(); drain.resize(n)
		var sav := PackedByteArray(); sav.resize(n)
		var volc := PackedByteArray(); volc.resize(n)
		var evil := PackedByteArray(); evil.resize(n)
		var bias: int = int(params.get("savagery_bias", 0))
		var dfield := _noise_field(dim_x, dim_y, seed_val, 41, scale)
		var sfield := _noise_field(dim_x, dim_y, seed_val, 53, scale)
		var vfield := _noise_field(dim_x, dim_y, seed_val, 67, scale)
		var efield := _noise_field(dim_x, dim_y, seed_val, 71, scale * 0.5)
		var good_total := 0
		var evil_total := 0
		for part in range(3):
			good_total += _tok(params, "GOOD_SQ_COUNTS", part, 0)
			evil_total += _tok(params, "EVIL_SQ_COUNTS", part, 0)
		var evil_shift := 0
		if good_total + evil_total > 0:
			evil_shift = int(round(40.0 * float(evil_total - good_total)
				/ float(good_total + evil_total)))
		for i in range(n):
			drain[i] = clampi(int(round(_terrain(params, "DRAINAGE",
				"DRAINAGE_FREQUENCY", dfield[i], 0.0, 100.0))), 0, 100)
			sav[i] = clampi(int(round(_terrain(params, "SAVAGERY",
				"SAVAGERY_FREQUENCY", sfield[i], 0.0, 100.0))) + bias, 0, 100)
			volc[i] = clampi(int(round(_terrain(params, "VOLCANISM",
				"VOLCANISM_FREQUENCY", vfield[i], 0.0, 100.0))), 0, 100)
			evil[i] = clampi(int(round(efield[i] * 100.0)) + evil_shift, 0, 100)
		state["drainage"] = drain
		state["savagery"] = sav
		state["volcanism"] = volc
		state["evil"] = evil
	elif phase == 4:
		var biome := PackedByteArray(); biome.resize(n)
		# Genuine biome_type value per tile (51-key table,
		# biome_types.gd) stamped alongside the interim
		# 12-key biome field existing consumers read; the
		# classification thresholds stay interim (header).
		var biome_type := PackedByteArray(); biome_type.resize(n)
		var elev: PackedByteArray = state["elevation"]
		var temp: PackedByteArray = state["temperature"]
		var rain: PackedByteArray = state["rainfall"]
		var drain: PackedByteArray = state["drainage"]
		for i in range(n):
			var ei: int = elev[i * 2] | (elev[i * 2 + 1] << 8)
			biome[i] = classify_biome(ei, temp[i], rain[i], drain[i])
			biome_type[i] = BiomeTypesOwner.classify_biome_type(
				ei, temp[i], rain[i], drain[i])
		state["biome"] = biome
		state["biome_type"] = biome_type
	elif phase == 5:
		state["rejection"] = check_rejection(state)
	return state

static func classify_biome(elev: int, temp: int, rain: int,
		drain: int) -> int:
	if elev < 100: return 0 # ocean
	if elev >= 300: return 9 # mountain
	if elev >= 260: return 8 # highland ridge
	if temp <= 18: return 1 if rain >= 35 else 2 # glacier/tundra
	if temp <= 32: return 2 # tundra
	if rain <= 18 and temp >= 55: return 3 # desert
	if rain <= 25: return 4 # badlands
	if drain <= 25 and rain >= 60: return 10 # swamp
	if rain >= 58: return 7 # dense forest
	if temp >= 58 and rain <= 45: return 5 # savanna
	return 6 # temperate grassland

## Genuine-shaped rejection: peaks, ocean edges, volcanoes, land.
## Thresholds interim. Returns "" accept, else reason key.
static func check_rejection(state: Dictionary) -> String:
	var params: Dictionary = state["params"]
	var dim_x: int = int(params["dim_x"])
	var dim_y: int = int(params["dim_y"])
	var elev: PackedByteArray = state["elevation"]
	var volc: PackedByteArray = state["volcanism"]
	var land := 0
	var peaks := 0
	var volcanoes := 0
	for i in range(dim_x * dim_y):
		var ei: int = elev[i * 2] | (elev[i * 2 + 1] << 8)
		if ei >= 100: land += 1
		if ei >= 330: peaks += 1
		if ei >= 100 and volc[i] >= 85: volcanoes += 1
	if land < dim_x * dim_y / 10: return "too_little_land"
	if peaks < int(params.get("peak_min", 1)): return "too_few_peaks"
	if volcanoes < int(params.get("volcano_min", 1)):
		return "too_few_volcanoes"
	if not _adv(params).is_empty():
		var adv_fail := _advanced_rejection(state, params)
		if adv_fail != "":
			return adv_fail
	if bool(params.get("island", false)):
		var ocean_edges := 0
		for x in range(dim_x):
			if _elev_at(elev, dim_x, x, 0) < 100: ocean_edges += 1
			if _elev_at(elev, dim_x, x, dim_y - 1) < 100: ocean_edges += 1
		for y in range(dim_y):
			if _elev_at(elev, dim_x, 0, y) < 100: ocean_edges += 1
			if _elev_at(elev, dim_x, dim_x - 1, y) < 100: ocean_edges += 1
		var edge_total: int = 2 * (dim_x + dim_y)
		if ocean_edges < edge_total * 3 / 4: return "ocean_edge"
	return ""

## Step 5 rejection: ocean edges, region-count initial squares,
## characteristic ranges, subregion cap. Thresholds genuine tokens;
## counting interim.
static func _advanced_rejection(state: Dictionary,
		params: Dictionary) -> String:
	var dim_x: int = int(params["dim_x"])
	var dim_y: int = int(params["dim_y"])
	var elev: PackedByteArray = state["elevation"]
	# Ocean edges: complete = whole edge ocean, partial = some.
	var edges: Array = []
	var top: Array = []
	var bottom: Array = []
	var left: Array = []
	var right: Array = []
	for x in range(dim_x):
		top.append(_elev_at(elev, dim_x, x, 0))
		bottom.append(_elev_at(elev, dim_x, x, dim_y - 1))
	for y in range(dim_y):
		left.append(_elev_at(elev, dim_x, 0, y))
		right.append(_elev_at(elev, dim_x, dim_x - 1, y))
	edges = [top, bottom, left, right]
	var complete := 0
	var partial := 0
	for edge in edges:
		var ocean := 0
		for e in edge:
			if int(e) < 100: ocean += 1
		if ocean == edge.size(): complete += 1
		elif ocean > 0: partial += 1
	if complete < _tok(params, "COMPLETE_OCEAN_EDGE_MIN", 0, 0):
		return "complete_ocean_edge"
	if partial < _tok(params, "PARTIAL_OCEAN_EDGE_MIN", 0, 0):
		return "partial_ocean_edge"
	# Region-count initial squares by biome class.
	var biome: PackedByteArray = state["biome"]
	var class_of := {0: "OCEAN", 1: "GLACIER", 2: "TUNDRA",
		3: "DESERT", 4: "DESERT", 5: "GRASSLAND", 6: "GRASSLAND",
		7: "FOREST", 8: "HILLS", 9: "MOUNTAINS", 10: "SWAMP",
		11: "GRASSLAND"}
	var counts := {}
	for b in biome:
		var k: String = class_of.get(int(b), "GRASSLAND")
		counts[k] = int(counts.get(k, 0)) + 1
	var rc: Dictionary = _adv(params).get("region_counts", {})
	for kind in rc:
		var need := int(str(rc[kind]).split(":")[0])
		if int(counts.get(kind, 0)) < need:
			return "region_count_" + str(kind).to_lower()
	# Characteristic ranges: low/mid/high thirds.
	var fields := {"ELEVATION_RANGES": null, "RAIN_RANGES": "rainfall",
		"DRAINAGE_RANGES": "drainage", "SAVAGERY_RANGES": "savagery",
		"VOLCANISM_RANGES": "volcanism"}
	for tok in fields:
		var low_need := _tok(params, tok, 0, 0)
		var mid_need := _tok(params, tok, 1, 0)
		var high_need := _tok(params, tok, 2, 0)
		if low_need + mid_need + high_need == 0:
			continue
		var lo := 0
		var mid := 0
		var hi := 0
		var n := dim_x * dim_y
		for i in range(n):
			var v: float
			if fields[tok] == null:
				v = float(_elev_at(elev, dim_x, i % dim_x, i / dim_x)) / 400.0
			else:
				v = float((state[fields[tok]] as PackedByteArray)[i]) / 100.0
			if v < 1.0 / 3.0: lo += 1
			elif v < 2.0 / 3.0: mid += 1
			else: hi += 1
		if lo < low_need or mid < mid_need or hi < high_need:
			return "range_" + tok.to_lower()
	# Subregion cap: connected biome patches (flood fill).
	var cap := _tok(params, "SUBREGION_MAX", 0, 5000)
	if cap < 5000:
		var seen := PackedByteArray()
		seen.resize(dim_x * dim_y)
		var patches := 0
		for start in range(dim_x * dim_y):
			if seen[start] != 0:
				continue
			patches += 1
			if patches > cap:
				return "subregion_max"
			var target := biome[start]
			var stack: Array[int] = [start]
			seen[start] = 1
			while not stack.is_empty():
				var cur: int = stack.pop_back()
				var cx := cur % dim_x
				var cy := cur / dim_x
				for d in [[1, 0], [-1, 0], [0, 1], [0, -1]]:
					var nx: int = cx + d[0]
					var ny: int = cy + d[1]
					if nx < 0 or ny < 0 or nx >= dim_x or ny >= dim_y:
						continue
					var ni := ny * dim_x + nx
					if seen[ni] == 0 and biome[ni] == target:
						seen[ni] = 1
						stack.append(ni)
	return ""

static func _elev_at(elev: PackedByteArray, dim_x: int, x: int,
		y: int) -> int:
	var i: int = y * dim_x + x
	return elev[i * 2] | (elev[i * 2 + 1] << 8)

## Full synchronous generation with rejection retries (gate/tests).
static func generate(params: Dictionary, seed_val: int,
		max_attempts: int = 40) -> Dictionary:
	var state := {"params": params, "seed": seed_val, "attempt": 0}
	for attempt in range(max_attempts):
		state["attempt"] = attempt
		for phase in range(1, 6):
			generate_phase(state, phase)
		if str(state.get("rejection", "")) == "":
			state["rejected"] = attempt
			state["accepted"] = true
			return state
	state["rejected"] = max_attempts
	state["accepted"] = false
	return state

static func field_tallies(state: Dictionary) -> Dictionary:
	var biome: PackedByteArray = state.get("biome", PackedByteArray())
	var counts := {}
	for b in biome:
		var k: String = BIOME_KEYS[b]
		counts[k] = int(counts.get(k, 0)) + 1
	var land := 0
	for k in counts:
		if k != "ocean": land += int(counts[k])
	counts["land_tiles"] = land
	counts["ocean_tiles"] = int(counts.get("ocean", 0))
	return counts

## Persistable world record section: params + base64 fields.
static func record_section(state: Dictionary) -> Dictionary:
	var out := {
		"params": (state["params"] as Dictionary).duplicate(true),
		"seed": int(state["seed"]), "attempt": int(state.get("attempt", 0)),
		"rejected": int(state.get("rejected", 0)),
		"tallies": field_tallies(state),
		"biome_keys": BIOME_KEYS.duplicate(),
		"fields_b64": {},
	}
	for f in ["elevation", "temperature", "rainfall", "drainage",
			"savagery", "volcanism", "evil", "biome"]:
		out["fields_b64"][f] = Marshalls.raw_to_base64(state[f])
	# Genuine biome_type field persists with the record when
	# generation stamped it; older states without it keep
	# the exact previous record shape.
	if state.get("biome_type") is PackedByteArray:
		out["fields_b64"]["biome_type"] = Marshalls.raw_to_base64(
			state["biome_type"])
		out["biome_type_census"] = BiomeTypesOwner.census_field(
			state["biome_type"],
			state.get("evil", PackedByteArray()))
	return out

static func decode_field(section: Dictionary, field: String) -> PackedByteArray:
	var fields: Dictionary = section.get("fields_b64", {})
	if not fields.has(field): return PackedByteArray()
	return Marshalls.base64_to_raw(str(fields[field]))

## Biome key at region tile, or "" out of range / no fields.
static func biome_at(section: Dictionary, x: int, y: int) -> String:
	var params: Dictionary = section.get("params", {})
	var dim_x: int = int(params.get("dim_x", 0))
	var dim_y: int = int(params.get("dim_y", 0))
	if x < 0 or y < 0 or x >= dim_x or y >= dim_y: return ""
	var biome := decode_field(section, "biome")
	if biome.size() != dim_x * dim_y: return ""
	return BIOME_KEYS[biome[y * dim_x + x]]

## Genuine biome_type value at region tile, or -1 out of
## range / record generated before the biome_type field.
static func biome_type_at(section: Dictionary, x: int,
		y: int) -> int:
	var params: Dictionary = section.get("params", {})
	var dim_x: int = int(params.get("dim_x", 0))
	var dim_y: int = int(params.get("dim_y", 0))
	if x < 0 or y < 0 or x >= dim_x or y >= dim_y: return -1
	var biome_type := decode_field(section, "biome_type")
	if biome_type.size() != dim_x * dim_y: return -1
	return int(biome_type[y * dim_x + x])

## Most common land biome (world primary_biome, from fields).
static func primary_biome(section: Dictionary) -> String:
	var tallies: Dictionary = section.get("tallies", {})
	var best := "temperate_grassland"
	var best_n := -1
	for k in tallies:
		if k in ["ocean", "land_tiles", "ocean_tiles", "mountain"]:
			continue
		if int(tallies[k]) > best_n:
			best_n = int(tallies[k])
			best = str(k)
	return best
