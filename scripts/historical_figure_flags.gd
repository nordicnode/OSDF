extends RefCounted
## Historical-figure flag surface owner (world/adventure
## historical-figure flags census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario historical-figure-flags-census (2026-12-21, base
## save region2-00125-04-01, 7 citizens, PASS 12/0, tick
## delta 310): df.historical_figure_flags and
## df.historical_figure_type both expose 0 keys (genuine
## negatives, kept exact here -- flag names surface only via
## pairs(h.flags) on each figure). The loaded world held
## 10644 historical figures, 5808 alive (died_year=-1) and
## 4836 dead, 3536 with any flag set and 13 distinct flags
## present: never_cull=2543, chatworthy=1785,
## brag_on_kill=1552, flashes=1552, kill_quest=1536,
## bones_destroyed=1153, meat_destroyed=1153,
## skin_destroyed=1153, deity=59, force=3,
## rotting_deity=3, worldgen_acted=3, skeletal_deity=1.
## Top races HUMAN=3619, GOBLIN=2796, DWARF=1697, ELF=1687,
## KOBOLD=276, GIANT_WOLF=47, GIANT_DINGO=41,
## GIANT_COUGAR=36, GIANT_ALLIGATOR=28,
## NIGHT_CREATURE_8=25. First alive sample id=4
## FORGOTTEN_BEAST_1 born_year=-237 died_year=-1 civ_id=-1
## and first dead sample id=0 BIRD_ROC born_year=-244
## died_year=42 civ_id=-1, both with true flags
## [brag_on_kill, chatworthy, flashes, kill_quest,
## never_cull]; the figure record surface is 41 fields.
## Marble boulder and gold bars controls staged at the first
## citizen survived the advance; figures 10644->10645 (1
## figure created live during it), distinct flags 13->13,
## citizens 7 across it.
##
## PARTIAL, named: OSDF now holds a historical-figure store
## (Simulation.historical_figures) whose records carry the
## 13 measured present-in-scene flag names plus the measured
## id/race/born_year/died_year/civ_id fields, and census()
## cross-tabulating live records by alive/dead, race and
## flags in the genuine readback shape. The 13 names are the
## flags present in that 1 loaded world, not a proven
## exhaustive flag enum (the genuine enum surface is empty),
## so a genuine flag absent from that world is unmeasured
## and rejected here rather than invented. Nothing populates
## the store from worldgen/history yet: the 10644-figure
## population, live figure creation during play, culling
## (never_cull), quest/deity/flash behaviour, legends
## presentation and every behaviour behind the flags are not
## simulated, only the 2 measured samples are staged by the
## scenario case, sample names were not retained in a
## readable form and are not modelled, and the other 35
## figure-record fields are a measured surface list, not
## per-record data. Surfaces and census shape exact;
## population and behaviour not simulated yet.

# Genuine negatives: both enum surfaces expose 0 keys.
const HISTORICAL_FIGURE_FLAGS_ENUM_KEYS := 0
const HISTORICAL_FIGURE_TYPE_ENUM_KEYS := 0

# The 13 flag names present on genuine figures in the
# measured world. Bit positions were not measured (the enum
# surface is empty), so names only are owned here, never
# invented bit values, and absence from this list means
# unmeasured, not proven nonexistent in genuine DF.
const INSTANCE_FLAGS: Array[String] = [
	"bones_destroyed", "brag_on_kill", "chatworthy", "deity",
	"flashes", "force", "kill_quest", "meat_destroyed",
	"never_cull", "rotting_deity", "skeletal_deity",
	"skin_destroyed", "worldgen_acted",
]

# Genuine prevalence reference, measured in the scene above.
const GENUINE_TOTAL := 10644
const GENUINE_ALIVE := 5808
const GENUINE_DEAD := 4836
const GENUINE_DISTINCT_FLAGS := 13
const GENUINE_WITH_ANY_FLAG := 3536
const GENUINE_BY_FLAG := {
	"bones_destroyed": 1153, "brag_on_kill": 1552,
	"chatworthy": 1785, "deity": 59, "flashes": 1552,
	"force": 3, "kill_quest": 1536, "meat_destroyed": 1153,
	"never_cull": 2543, "rotting_deity": 3,
	"skeletal_deity": 1, "skin_destroyed": 1153,
	"worldgen_acted": 3,
}
# Top 10 races only, as genuine reported; the remaining
# 392 figures across other races were not itemised.
const GENUINE_TOP_RACES := {
	"HUMAN": 3619, "GOBLIN": 2796, "DWARF": 1697,
	"ELF": 1687, "KOBOLD": 276, "GIANT_WOLF": 47,
	"GIANT_DINGO": 41, "GIANT_COUGAR": 36,
	"GIANT_ALLIGATOR": 28, "NIGHT_CREATURE_8": 25,
}

# The 2 measured samples: first alive and first dead figure,
# with true flags. Staged by the scenario case; never seeded
# into a fresh fort (genuine-world provenance). Sample names
# were not retained readably and are deliberately absent.
const SAMPLES: Array = [
	{"id": 4, "race": "FORGOTTEN_BEAST_1", "born_year": -237,
		"died_year": -1, "civ_id": -1,
		"true_flags": ["brag_on_kill", "chatworthy",
			"flashes", "kill_quest", "never_cull"]},
	{"id": 0, "race": "BIRD_ROC", "born_year": -244,
		"died_year": 42, "civ_id": -1,
		"true_flags": ["brag_on_kill", "chatworthy",
			"flashes", "kill_quest", "never_cull"]},
]

# Measured record surface (field names only; per-record data
# beyond id/race/born_year/died_year/civ_id/flags is not
# modelled yet -- PARTIAL above).
const FIGURE_FIELDS: Array[String] = [
	"appeared_year", "birth_time_bias", "birth_year_bias",
	"born_seconds", "born_year", "breed_id", "caste",
	"civ_id", "cultural_identity", "curse_seconds",
	"curse_year", "died_seconds", "died_year",
	"entity_links", "family_head_id", "flags",
	"histfig_links", "id", "info", "name", "nemesis_id",
	"old_seconds", "old_year", "orientation_flags",
	"population_id", "profession", "race", "sex",
	"site_links", "unit_id", "unk4", "unk_5", "unk_f0",
	"unk_f4", "unk_f8", "unk_fc", "unk_v4019_1",
	"unk_v47_2", "unk_v47_3", "unk_v47_4",
	"vague_relationships",
]


static func instance_flag_names() -> Array:
	var out: Array = INSTANCE_FLAGS.duplicate()
	out.sort()
	return out


## A flags record in the genuine shape: all 13 measured
## present-in-scene flag names, false unless named true.
## Returns {} when a name is unknown, so bad staging stages
## nothing.
static func make_flags(true_names: Array = []) -> Dictionary:
	for n in true_names:
		if not INSTANCE_FLAGS.has(str(n)):
			return {}
	var out := {}
	for n in INSTANCE_FLAGS:
		out[str(n)] = true_names.has(str(n))
	return out


static func is_valid_flags(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	return fields == instance_flag_names()


static func true_flags(record: Dictionary) -> Array:
	var out: Array = []
	for n in instance_flag_names():
		if bool(record.get(str(n), false)):
			out.append(str(n))
	return out


## One historical-figure record carrying the measured
## fields. Returns {} for an empty race, a death year before
## the birth year (died_year=-1 means alive, as genuine), or
## an unknown flag name; the caller assigns/validates the id.
static func make_figure(figure_id: int, race: String,
		born_year: int, died_year: int, civ_id: int,
		true_names: Array = []) -> Dictionary:
	if race == "":
		return {}
	if died_year != -1 and died_year < born_year:
		return {}
	var flags := make_flags(true_names)
	if flags.is_empty():
		return {}
	return {"id": figure_id, "race": race,
		"born_year": born_year, "died_year": died_year,
		"civ_id": civ_id, "flags": flags}


static func is_valid_figure(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var r := record as Dictionary
	if str(r.get("race", "")) == "":
		return false
	var died := int(r.get("died_year", -2))
	if died < -1:
		return false
	if died != -1 and died < int(r.get("born_year", 0)):
		return false
	return is_valid_flags(r.get("flags"))


static func is_alive(record: Dictionary) -> bool:
	return int(record.get("died_year", -2)) == -1


## Live census over OSDF historical-figure records in the
## genuine readback shape: total, alive/dead split
## (died_year=-1 is alive), distinct flags present, figures
## with any flag, per-flag true counts (nonzero only, as
## genuine reported), per-race counts, first alive/dead
## samples, invalid record count.
static func census(figures: Array) -> Dictionary:
	var by_flag := {}
	var by_race := {}
	var alive := 0
	var dead := 0
	var any := 0
	var invalid := 0
	var sample_alive := {}
	var sample_dead := {}
	for f in figures:
		if not is_valid_figure(f):
			invalid += 1
			continue
		var race := str(f["race"])
		by_race[race] = int(by_race.get(race, 0)) + 1
		if is_alive(f):
			alive += 1
			if sample_alive.is_empty():
				sample_alive = f
		else:
			dead += 1
			if sample_dead.is_empty():
				sample_dead = f
		var tf := true_flags(f["flags"])
		if not tf.is_empty():
			any += 1
		for n in tf:
			by_flag[str(n)] = int(by_flag.get(str(n), 0)) + 1
	return {
		"total": figures.size() - invalid,
		"alive": alive,
		"dead": dead,
		"distinct_flags_present": by_flag.size(),
		"figures_with_any_flag": any,
		"by_flag": by_flag,
		"by_race": by_race,
		"sample_alive": sample_alive,
		"sample_dead": sample_dead,
		"invalid": invalid,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if INSTANCE_FLAGS.size() != 13:
		errors.append("instance flags %d want 13"
			% INSTANCE_FLAGS.size())
	# Genuine reference must reconcile.
	if GENUINE_ALIVE + GENUINE_DEAD != GENUINE_TOTAL:
		errors.append("genuine alive+dead %d want %d"
			% [GENUINE_ALIVE + GENUINE_DEAD, GENUINE_TOTAL])
	if GENUINE_BY_FLAG.size() != GENUINE_DISTINCT_FLAGS:
		errors.append("genuine by-flag %d want %d"
			% [GENUINE_BY_FLAG.size(),
				GENUINE_DISTINCT_FLAGS])
	for n in GENUINE_BY_FLAG:
		if not INSTANCE_FLAGS.has(str(n)):
			errors.append("genuine flag %s not in instance "
				% str(n) + "surface")
		if int(GENUINE_BY_FLAG[n]) > GENUINE_WITH_ANY_FLAG:
			errors.append("genuine flag %s count exceeds "
				% str(n) + "with-any-flag")
	# Measured count coincidences, recorded as readback
	# consistency only; no mechanism is claimed for them.
	if int(GENUINE_BY_FLAG["bones_destroyed"]) \
			!= int(GENUINE_BY_FLAG["meat_destroyed"]) \
			or int(GENUINE_BY_FLAG["bones_destroyed"]) \
			!= int(GENUINE_BY_FLAG["skin_destroyed"]):
		errors.append("genuine destroyed trio not all 1153")
	if int(GENUINE_BY_FLAG["brag_on_kill"]) \
			!= int(GENUINE_BY_FLAG["flashes"]):
		errors.append("genuine brag_on_kill/flashes differ")
	if int(GENUINE_BY_FLAG["force"]) \
			!= int(GENUINE_BY_FLAG["rotting_deity"]) \
			or int(GENUINE_BY_FLAG["force"]) \
			!= int(GENUINE_BY_FLAG["worldgen_acted"]):
		errors.append("genuine force trio not all 3")
	var race_sum := 0
	for n in GENUINE_TOP_RACES:
		race_sum += int(GENUINE_TOP_RACES[n])
	if race_sum > GENUINE_TOTAL:
		errors.append("genuine top races sum %d exceeds total"
			% race_sum)
	if GENUINE_TOP_RACES.size() != 10:
		errors.append("genuine top races %d want 10"
			% GENUINE_TOP_RACES.size())
	if SAMPLES.size() != 2:
		errors.append("samples %d want 2" % SAMPLES.size())
	for s in SAMPLES:
		if make_figure(int(s["id"]), str(s["race"]),
				int(s["born_year"]), int(s["died_year"]),
				int(s["civ_id"]),
				s["true_flags"]).is_empty():
			errors.append("sample %s invalid" % str(s["race"]))
	if FIGURE_FIELDS.size() != 41:
		errors.append("figure fields %d want 41"
			% FIGURE_FIELDS.size())
	return errors
