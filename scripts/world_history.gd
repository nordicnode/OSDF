class_name WorldHistory
extends RefCounted

## Vertical slice Step 4: minimal civs + coarse history.
## PARTIAL. Genuine pins (DF2014 wiki Site/Legends/Embark, Step 2
## caps): five civ types mountain/plains/forest/evil/skulking;
## site types Fortress/Hillocks, Town/Hamlet, Forest Retreat,
## Dark Fortress/Dark Pits, Cave; kobold caves not embark
## neighbours; only dwarven civs playable, origin chosen with
## +/- on Your Civilization; Neighbors = civs able to reach you,
## hostile marked red; Legends categories + Age chronology;
## ages advance as megabeasts die. Interim (VERIFY row): race
## mix, placement scoring, site growth, populations, names,
## succession, war/beast rates, age thresholds, neighbour
## reachability proxy, relations, event coarseness.

const WorldGen = preload("res://scripts/world_generation.gd")

const RACES: Array[String] = ["dwarf", "human", "elf", "goblin",
	"kobold"]
const RACE_LABEL: Dictionary = {
	"dwarf": "Dwarves", "human": "Humans", "elf": "Elves",
	"goblin": "Goblins", "kobold": "Kobolds"}
const CIV_TYPE: Dictionary = {
	"dwarf": "Mountain", "human": "Plains", "elf": "Forest",
	"goblin": "Evil", "kobold": "Skulking"}
const CAPITAL_TYPE: Dictionary = {
	"dwarf": "Fortress", "human": "Town", "elf": "Forest Retreat",
	"goblin": "Dark Fortress", "kobold": "Cave"}
const SITE_TYPE: Dictionary = {
	"dwarf": "Hillocks", "human": "Hamlet",
	"elf": "Forest Retreat", "goblin": "Dark Pits",
	"kobold": "Cave"}
const RULER_TITLE: Dictionary = {
	"dwarf": "king", "human": "law-giver", "elf": "queen",
	"goblin": "master", "kobold": "chief"}
const MAX_FIGURES := 900
const MAX_EVENTS := 4000

const GENUINE: Dictionary = {
	"five_civ_types_evidenced": true,
	"site_types_evidenced": true,
	"kobold_not_neighbor_evidenced": true,
	"origin_civ_choice_evidenced": true,
	"neighbors_panel_evidenced": true,
	"legends_categories_evidenced": true,
	"ages_advance_evidenced": true,
	"race_mix_evidenced": false,
	"placement_scoring_evidenced": false,
	"growth_rates_evidenced": false,
	"name_generation_evidenced": false,
	"war_rates_evidenced": false,
	"age_thresholds_evidenced": false,
	"reachability_evidenced": false,
}

const _SYL: Array[String] = ["ka", "tho", "mi", "ra", "du", "ze",
	"bal", "gor", "fi", "na", "os", "ur", "ek", "il", "am", "sha",
	"vor", "tek", "lu", "ma", "ri", "sol", "gar", "nim", "oth",
	"bel", "kas", "dur", "fen", "hal", "mor", "tan", "vil", "zar"]
const _WORD_A: Array[String] = ["Granite", "Amber", "Verdant",
	"Obsidian", "Copper", "Silent", "Broken", "Golden", "Iron",
	"Willow", "Ashen", "Deep", "High", "Lonely", "Scarlet",
	"Patient", "Hungry", "Frozen", "Burning", "Hidden"]
const _WORD_B: Array[String] = ["Kingdom", "League", "Canopy",
	"Spire", "Halls", "Vale", "Crown", "Shield", "Root", "Flame",
	"Stone", "River", "Throne", "Banner", "Deep", "Reach",
	"March", "Pact", "Watch", "Gate"]

static func _rng(seed_val: int) -> Dictionary:
	return {"s": (seed_val * 2654435761 + 1013904223) & 0x7FFFFFFF}

static func _next(r: Dictionary) -> int:
	r["s"] = (int(r["s"]) * 1103515245 + 12345) & 0x7FFFFFFF
	return int(r["s"])

static func _below(r: Dictionary, n: int) -> int:
	return _next(r) % maxi(1, n)

static func _name(r: Dictionary) -> String:
	var parts := 2 + _below(r, 2)
	var out := ""
	for i in range(parts):
		out += _SYL[_below(r, _SYL.size())]
	return out.capitalize()

static func _translated(r: Dictionary) -> String:
	return "The %s %s" % [_WORD_A[_below(r, _WORD_A.size())],
		_WORD_B[_below(r, _WORD_B.size())]]

static func _score(race: String, biome: int, elev: int, temp: int,
		rain: int, sav: int, evil: int) -> int:
	# biome idx per WorldGeneration.BIOME_KEYS; ocean=0 excluded.
	if biome == 0:
		return -100000
	var s := 0
	match race:
		"dwarf":
			s += elev * 2
			if biome in [8, 9]: s += 300
			if biome in [6, 7]: s += 60
		"human":
			if biome in [5, 6]: s += 300
			s += rain
			s -= absi(elev - 140)
		"elf":
			if biome == 7: s += 500
			if biome == 10: s += 150
			s += rain * 2
		"goblin":
			s += evil * 3 + sav
			if biome in [3, 4]: s += 120
		"kobold":
			s += sav * 2
			if biome in [8, 9, 4]: s += 200
	s -= absi(temp - 50)
	return s

## Generate civs/sites/figures/events from a Step 2 record section.
## Deterministic per (seed, attempt, params). Caps honoured:
## total_civ_number, site_cap, total_civ_population, beast caps.
static func generate(section: Dictionary) -> Dictionary:
	var params: Dictionary = section.get("params", {})
	var dim_x: int = int(params.get("dim_x", 0))
	var dim_y: int = int(params.get("dim_y", 0))
	var end_year: int = maxi(1, int(params.get("end_year", 250)))
	var civ_cap: int = clampi(int(params.get("total_civ_number", 0)),
		0, 500)
	var site_cap: int = clampi(int(params.get("site_cap", 0)), 0, 10000)
	var pop_cap: int = int(params.get("total_civ_population", 15000))
	if pop_cap < 0:
		pop_cap = 100000 # -1 = unlimited (wiki); interim bound
	var seed_val: int = int(section.get("seed", 1337)) \
		+ int(section.get("attempt", 0)) * 7919
	var r := _rng(seed_val ^ 0x51AB)
	var biome := WorldGen.decode_field(section, "biome")
	var elev_b := WorldGen.decode_field(section, "elevation")
	var temp := WorldGen.decode_field(section, "temperature")
	var rain := WorldGen.decode_field(section, "rainfall")
	var sav := WorldGen.decode_field(section, "savagery")
	var evil := WorldGen.decode_field(section, "evil")
	var n: int = dim_x * dim_y
	var empty := {"civs": [], "sites": [], "figures": [],
		"events": [], "age_name": "The Age of Myth",
		"end_year": end_year, "summary": {"civs": 0, "sites": 0,
		"figures": 0, "dead": 0, "events": 0, "population": 0}}
	if dim_x <= 0 or biome.size() != n or civ_cap <= 0:
		return empty

	# Race mix (interim): first civ dwarf (playable required),
	# then weighted cycle; guarantee each race appears if room.
	var races: Array[String] = []
	var bag: Array[String] = ["dwarf", "human", "elf", "goblin",
		"dwarf", "human", "goblin", "elf", "kobold", "human"]
	for i in range(civ_cap):
		races.append(bag[i % bag.size()])
	if civ_cap >= 5 and not races.has("kobold"):
		races[civ_cap - 1] = "kobold"

	# Candidate tiles per race, best score first (sampled stride
	# for large worlds so 257x257 stays fast).
	var stride: int = 1 if n <= 20000 else 3
	var taken := {}
	var civs: Array = []
	var sites: Array = []
	var figures: Array = []
	var events: Array = []
	var used_names := {}
	for ci in range(civ_cap):
		var race: String = races[ci]
		var best_i := -1
		var best_s := -100001
		# Random-restart hill pick: sample candidates, keep best
		# untaken with spacing from other capitals.
		for _try in range(240):
			var i: int = _below(r, n / stride) * stride
			if taken.has(i):
				continue
			var ei: int = elev_b[i * 2] | (elev_b[i * 2 + 1] << 8)
			var sc: int = _score(race, biome[i], ei, temp[i],
				rain[i], sav[i], evil[i]) + _below(r, 120)
			if sc > best_s:
				best_s = sc
				best_i = i
		if best_i < 0 or best_s <= -100000:
			continue
		var cx: int = best_i % dim_x
		var cy: int = best_i / dim_x
		taken[best_i] = true
		var cname := _name(r)
		while used_names.has(cname):
			cname = _name(r)
		used_names[cname] = true
		var civ := {
			"id": ci, "race": race, "type": CIV_TYPE[race],
			"name": cname, "translated": _translated(r),
			"x": cx, "y": cy, "founded": 1 + _below(r, 3),
			"population": 0, "sites": 0, "alive": true,
			"ruler": "", "relations": {}}
		civs.append(civ)
		_add_site(r, sites, events, civ, cx, cy, true,
			int(civ["founded"]), used_names)
		var ruler := _add_figure(figures, r, race,
			str(RULER_TITLE[race]), int(civ["founded"]),
			end_year, ci)
		civ["ruler"] = str(ruler["name"])
		events.append({"year": int(civ["founded"]),
			"kind": "civ_founded", "civ": ci,
			"text": "In %d, %s, \"%s\", was founded by the %s." % [
				int(civ["founded"]), cname, civ["translated"],
				RACE_LABEL[race].to_lower()]})

	# Relations (interim): goblins at war with most, elves/human
	# friction, dwarves trade. Stored per civ id.
	for a in civs:
		for b in civs:
			if int(a["id"]) == int(b["id"]):
				continue
			var rel := "peace"
			if str(a["race"]) == "goblin" or str(b["race"]) == "goblin":
				rel = "war" if _below(r, 4) != 0 else "peace"
			elif str(a["race"]) == "kobold" \
					or str(b["race"]) == "kobold":
				rel = "peace"
			a["relations"][str(int(b["id"]))] = rel

	# Coarse history: yearly growth/war/beast steps, sampled so
	# long histories stay bounded. Sites grow toward site_cap.
	var beast_total: int = int(params.get("megabeast_cap", 0)) \
		+ int(params.get("semimegabeast_cap", 0)) \
		+ int(params.get("titan_number", 0))
	var beasts_alive: Array = []
	var beast_kinds: Array[String] = ["megabeast", "semimegabeast",
		"titan"]
	var beast_counts: Array[int] = [
		int(params.get("megabeast_cap", 0)),
		int(params.get("semimegabeast_cap", 0)),
		int(params.get("titan_number", 0))]
	for k in range(3):
		for _i in range(beast_counts[k]):
			if figures.size() >= MAX_FIGURES:
				break
			var bf := _add_figure(figures, r, beast_kinds[k],
				beast_kinds[k], 1, end_year, -1)
			beasts_alive.append(bf)
	var step_years: int = maxi(1, end_year / 600)
	var year := 1
	# Step 5: BEAST_END_YEAR stoppage (mega+titan only, wiki).
	var beast_check_year: int = int(params.get("beast_end_year", 0))
	var beast_dead_pct: int = int(params.get("beast_dead_pct", -1))
	var stoppage_total: int = int(params.get("megabeast_cap", 0)) \
		+ int(params.get("titan_number", 0))
	var stopped_year := 0
	while year <= end_year:
		if beast_dead_pct >= 0 and year >= beast_check_year \
				and stoppage_total > 0:
			var alive_stop := 0
			for bf2 in beasts_alive:
				if str(bf2["race"]) in ["megabeast", "titan"]:
					alive_stop += 1
			var dead_pct: int = 100 * (stoppage_total - alive_stop) \
				/ stoppage_total
			if dead_pct >= beast_dead_pct or alive_stop < 4:
				stopped_year = year
				break
		# Growth: each living civ may found a site near capital.
		for civ in civs:
			if not bool(civ["alive"]) or sites.size() >= site_cap:
				continue
			if _below(r, 100) < 34:
				var sx: int = clampi(int(civ["x"]) \
					+ _below(r, 21) - 10, 0, dim_x - 1)
				var sy: int = clampi(int(civ["y"]) \
					+ _below(r, 21) - 10, 0, dim_y - 1)
				var si: int = sy * dim_x + sx
				if biome[si] != 0 and not taken.has(si):
					taken[si] = true
					_add_site(r, sites, events, civ, sx, sy,
						false, year, used_names)
		# Wars between civs at war and near each other.
		if civs.size() >= 2 and _below(r, 100) < 30:
			var a: Dictionary = civs[_below(r, civs.size())]
			var b: Dictionary = civs[_below(r, civs.size())]
			if int(a["id"]) != int(b["id"]) and bool(a["alive"]) \
					and bool(b["alive"]) and str(a["relations"].get(
					str(int(b["id"])), "peace")) == "war":
				var loser: Dictionary = b if _below(r, 2) == 0 else a
				events.append({"year": year, "kind": "battle",
					"civ": int(a["id"]),
					"text": "In %d, %s attacked %s; %s suffered the worse of it." % [
						year, a["translated"], b["translated"],
						loser["translated"]]})
				# Occupation: winner may seize a loser site.
				if _below(r, 100) < 22:
					var winner: Dictionary = a if loser == b else b
					var loser_sites: Array = []
					for st in sites:
						if int(st.get("owner_civ", -1)) == int(loser["id"]) \
								and int(st.get("controller_civ", -1)) == int(loser["id"]) \
								and not bool(st.get("capital", false)):
							loser_sites.append(st)
					if not loser_sites.is_empty():
						var seized: Dictionary = loser_sites[_below(r, loser_sites.size())]
						seized["controller_civ"] = int(winner["id"])
						seized["link"] = "occupied"
						events.append({"year": year, "kind": "site_occupied",
							"civ": int(winner["id"]),
							"text": "In %d, %s was occupied by %s." % [
								year, seized["translated"], winner["translated"]]})
				if _below(r, 100) < 4 and int(loser["sites"]) <= 1:
					loser["alive"] = false
					events.append({"year": year, "kind": "civ_fallen",
						"civ": int(loser["id"]),
						"text": "In %d, %s fell." % [
							year, loser["translated"]]})
		# Beast rampage / death (ages advance as beasts die).
		if not beasts_alive.is_empty() and _below(r, 100) < 26:
			var bf: Dictionary = beasts_alive[
				_below(r, beasts_alive.size())]
			if _below(r, 100) < 30:
				bf["died"] = year
				beasts_alive.erase(bf)
				events.append({"year": year, "kind": "beast_slain",
					"civ": -1,
					"text": "In %d, %s the %s was slain." % [
						year, bf["name"], bf["race"]]})
			else:
				events.append({"year": year, "kind": "rampage",
					"civ": -1,
					"text": "In %d, %s the %s rampaged through the wilds." % [
						year, bf["name"], bf["race"]]})
		# Succession.
		if _below(r, 100) < 18 and not civs.is_empty():
			var civ2: Dictionary = civs[_below(r, civs.size())]
			if bool(civ2["alive"]) \
					and figures.size() < MAX_FIGURES:
				var nf := _add_figure(figures, r,
					str(civ2["race"]),
					str(RULER_TITLE[str(civ2["race"])]),
					year, end_year, int(civ2["id"]))
				civ2["ruler"] = str(nf["name"])
				events.append({"year": year, "kind": "succession",
					"civ": int(civ2["id"]),
					"text": "In %d, %s became %s of %s." % [
						year, nf["name"],
						RULER_TITLE[str(civ2["race"])],
						civ2["translated"]]})
		year += step_years
		if events.size() > MAX_EVENTS:
			break

	# Populations: distribute pop_cap across sites (interim),
	# capitals weighted; civ totals are site sums.
	var weights: Array = []
	var wsum := 0
	for s in sites:
		var w: int = 60 + _below(r, 140) \
			+ (400 if bool(s["capital"]) else 0)
		weights.append(w)
		wsum += w
	var pop_total := 0
	for i in range(sites.size()):
		var p: int = int(float(pop_cap) * float(weights[i]) \
			/ float(maxi(1, wsum))) if pop_cap > 0 else 0
		sites[i]["population"] = p
		pop_total += p
	for civ in civs:
		civ["population"] = 0
		civ["sites"] = 0
	for s in sites:
		var owner: Dictionary = civs[int(s["civ"])] \
			if int(s["civ"]) < civs.size() else {}
		if not owner.is_empty():
			owner["population"] = int(owner["population"]) \
				+ int(s["population"])
			owner["sites"] = int(owner["sites"]) + 1
	# Tributary/economic links (interim rates): some non-capital
	# sites pay tribute to / trade-link their own civ capital.
	for st in sites:
		if bool(st.get("capital", false)) or str(st.get("link", "")) == "occupied":
			continue
		var roll: int = _below(r, 100)
		if roll < 10:
			st["link"] = "tributary"
		elif roll < 22:
			st["link"] = "economic"
	events.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return int(a["year"]) < int(b["year"]))
	if events.size() > MAX_EVENTS:
		events = events.slice(0, MAX_EVENTS)
	var dead := 0
	for f in figures:
		if int(f.get("died", 0)) > 0 and int(f["died"]) <= end_year:
			dead += 1
	var age := age_name(beasts_alive.size(), beast_total, civs)
	var territory: Dictionary = _build_territory(sites, biome, dim_x, dim_y)
	return {"civs": civs, "sites": sites, "figures": figures,
		"territory": territory,
		"events": events, "age_name": age, "end_year": end_year,
		"summary": {"civs": civs.size(), "sites": sites.size(),
		"figures": figures.size(), "dead": dead,
		"events": events.size(), "population": pop_total,
		"beasts_alive": beasts_alive.size(),
		"beasts_total": beast_total,
		"stopped_year": stopped_year,
		"cull_historical_figures": int(params.get(
			"cull_historical_figures", 0)),
		"reveal_all_history": int(params.get(
			"reveal_all_history", 1))}}


## Follow-up 2: per-tile ownership/relation records. Compact RLE
## arrays over dim_x*dim_y: owner (civ id, -1 unclaimed),
## controller (civ id), kind code (0 none,1 direct,2 vassal,
## 3 occupied,4 tributary,5 occupied_tributary,6 economic).
## Each land tile is claimed by the best-scoring site disc
## (capital/population weighted); ocean unclaimed.
const TERR_KIND: Dictionary = {"none": 0, "direct": 1,
	"vassal": 2, "occupied": 3, "tributary": 4,
	"occupied_tributary": 5, "economic": 6}

static func _rle_encode(vals: PackedInt32Array) -> Array:
	var out: Array = []
	var i := 0
	while i < vals.size():
		var v: int = vals[i]
		var run := 1
		while i + run < vals.size() and vals[i + run] == v:
			run += 1
		out.append(v)
		out.append(run)
		i += run
	return out

static func _rle_decode(raw: Variant, n: int) -> PackedInt32Array:
	var out := PackedInt32Array()
	out.resize(n)
	out.fill(-1)
	if not (raw is Array):
		return out
	var arr: Array = raw
	var pos := 0
	var i := 0
	while i + 1 < arr.size() and pos < n:
		var v: int = int(arr[i])
		var run: int = int(arr[i + 1])
		for _k in range(run):
			if pos >= n:
				break
			out[pos] = v
			pos += 1
		i += 2
	return out

static func _build_territory(sites: Array, biome: PackedByteArray,
		dim_x: int, dim_y: int) -> Dictionary:
	var n: int = dim_x * dim_y
	var owner := PackedInt32Array(); owner.resize(n); owner.fill(-1)
	var controller := PackedInt32Array(); controller.resize(n); controller.fill(-1)
	var kind := PackedInt32Array(); kind.resize(n); kind.fill(0)
	var best := PackedInt32Array(); best.resize(n); best.fill(1000000)
	for st in sites:
		var sx: int = int(st["x"]); var sy: int = int(st["y"])
		var radius: int = clampi(dim_x / 10, 3, 24) if bool(st.get("capital", false)) \
			else clampi(dim_x / 16, 2, 14)
		radius += clampi(int(st.get("population", 0)) / 400, 0, 4)
		var link: String = str(st.get("link", "vassal"))
		var kcode: int = int(TERR_KIND.get(link, 2))
		if link == "tributary" and int(st.get("controller_civ", -1)) != int(st.get("owner_civ", -2)):
			kcode = 5
		for yy in range(maxi(0, sy - radius), mini(dim_y, sy + radius + 1)):
			for xx in range(maxi(0, sx - radius), mini(dim_x, sx + radius + 1)):
				var ti: int = yy * dim_x + xx
				# Genuine claims cover water too (holdings census).
				var d: int = maxi(absi(xx - sx), absi(yy - sy))
				var score: int = d * 4 - radius
				if score < best[ti]:
					best[ti] = score
					owner[ti] = int(st.get("owner_civ", st.get("civ", -1)))
					controller[ti] = int(st.get("controller_civ", owner[ti]))
					kind[ti] = kcode
	return {"dim_x": dim_x, "dim_y": dim_y,
		"owner_rle": _rle_encode(owner),
		"controller_rle": _rle_encode(controller),
		"kind_rle": _rle_encode(kind)}

## Decoded territory arrays {owner, controller, kind} or {}.
static func decode_territory(history: Dictionary) -> Dictionary:
	var t: Dictionary = history.get("territory", {}) \
		if history.get("territory") is Dictionary else {}
	if t.is_empty():
		return {}
	var n: int = int(t.get("dim_x", 0)) * int(t.get("dim_y", 0))
	if n <= 0:
		return {}
	return {"dim_x": int(t["dim_x"]), "dim_y": int(t["dim_y"]),
		"owner": _rle_decode(t.get("owner_rle"), n),
		"controller": _rle_decode(t.get("controller_rle"), n),
		"kind": _rle_decode(t.get("kind_rle"), n)}

static func _add_site(r: Dictionary, sites: Array, events: Array,
		civ: Dictionary, x: int, y: int, capital: bool,
		year: int, used_names: Dictionary) -> void:
	var race: String = str(civ["race"])
	var sname := _name(r)
	while used_names.has(sname):
		sname = _name(r)
	used_names[sname] = true
	var stype: String = str(CAPITAL_TYPE[race]) if capital \
		else str(SITE_TYPE[race])
	sites.append({"name": sname, "translated": _translated(r),
		"type": stype, "race": race, "civ": int(civ["id"]),
		"x": x, "y": y, "founded": year, "capital": capital,
		"population": 0,
		# Follow-up 2 holdings model: site government + owner/
		# controller civs + link kind (direct/vassal/tributary/
		# economic; war may set occupied + foreign controller).
		"government_id": sites.size(),
		"owner_civ": int(civ["id"]),
		"controller_civ": int(civ["id"]),
		"link": "direct" if capital else "vassal"})
	events.append({"year": year, "kind": "site_founded",
		"civ": int(civ["id"]),
		"text": "In %d, %s, \"%s\", was founded." % [
			year, sname, sites[sites.size() - 1]["translated"]]})

static func _add_figure(figures: Array, r: Dictionary,
		race: String, title: String, born: int, end_year: int,
		civ_id: int) -> Dictionary:
	var lifespan: int = 400 if race in ["megabeast", "titan",
		"semimegabeast", "elf"] else 60 + _below(r, 90)
	var died: int = born + lifespan
	if died > end_year:
		died = 0
	var f := {"name": _name(r), "translated": _translated(r),
		"race": race, "title": title, "born": born, "died": died,
		"civ": civ_id}
	figures.append(f)
	return f

static func age_name(beasts_alive: int, beasts_total: int,
		civs: Array) -> String:
	if beasts_total > 0 and beasts_alive * 2 > beasts_total:
		return "The Age of Myth"
	if beasts_alive > 0:
		return "The Age of Legends"
	# No beasts: age of the strongest living civ race (interim).
	var best: Dictionary = {}
	for civ in civs:
		if bool(civ.get("alive", true)) and (best.is_empty() \
				or int(civ.get("population", 0)) \
				> int(best.get("population", 0))):
			best = civ
	if best.is_empty():
		return "The Age of Heroes"
	match str(best.get("race", "")):
		"dwarf": return "The Age of Dwarves"
		"human": return "The Age of Humans"
		"elf": return "The Age of Elves"
		"goblin": return "The Age of Goblins"
		_: return "The Age of Heroes"

## History for a record: stored if present, else generated from
## fields (pre-Step-4 worlds), else empty.
static func history_for_record(record: Dictionary) -> Dictionary:
	var params: Dictionary = record.get("worldgen_params", {}) \
		if record.get("worldgen_params") is Dictionary else {}
	var section: Dictionary = params.get("world", {}) \
		if params.get("world") is Dictionary else {}
	if section.is_empty():
		return {"civs": [], "sites": [], "figures": [],
			"events": [], "age_name": "The Age of Myth",
			"summary": {}}
	var stored: Variant = section.get("history", null)
	if stored is Dictionary and not (stored as Dictionary).is_empty():
		return stored
	return generate(section)

static func dwarf_civs(history: Dictionary) -> Array:
	var out: Array = []
	for civ in history.get("civs", []):
		if str(civ.get("race", "")) == "dwarf":
			out.append(civ)
	return out

## Neighbours of a region tile: nearest civ per race able to
## reach it (distance proxy interim), kobolds excluded, hostile
## = at war with origin civ. Sorted by distance.
static func neighbors(history: Dictionary, x: int, y: int,
		origin_id: int, dim: int) -> Array:
	var reach: int = maxi(12, dim * 3 / 4)
	var best_by_race := {}
	for civ in history.get("civs", []):
		if str(civ["race"]) == "kobold":
			continue
		if not bool(civ.get("alive", true)):
			continue
		var d: int = maxi(absi(int(civ["x"]) - x),
			absi(int(civ["y"]) - y))
		if d > reach:
			continue
		var race: String = str(civ["race"])
		if not best_by_race.has(race) \
				or d < int(best_by_race[race]["distance"]):
			var hostile := false
			for oc in history.get("civs", []):
				if int(oc["id"]) == origin_id:
					hostile = str(oc["relations"].get(
						str(int(civ["id"])), "peace")) == "war"
			best_by_race[race] = {"race": race,
				"label": RACE_LABEL[race], "civ": civ,
				"distance": d, "hostile": hostile}
	var out: Array = best_by_race.values()
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return int(a["distance"]) < int(b["distance"]))
	return out
