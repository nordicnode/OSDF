extends RefCounted
## Unit flag-bank surface owner (dwarf-life unit census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario unit-flags-census (2026-12-21, base save
## region2-00125-04-01, PASS 16/0, advance 7s, tick delta
## 147): 37 active units, 7 citizens, 30 non-citizens. A unit
## record carries exactly 4 flag banks: flags1, flags2 and
## flags3 each 32 named fields with 0 numeric bits, and
## flags4 only 4 named fields (unk0..unk3) plus 28 numeric
## bits. df.unit_flags1/2/3 each have 32 keys, contiguous
## bits 0..31 in the order tabled below; df.unit_flags4 has
## 4 keys. Citizen nonzero flags: flags1 4/32 (can_swap=7,
## important_historical_figure=7, move_state=7, on_ground=2),
## flags2 5/32 (breathing_good=7,
## important_historical_figure=7, vision_good=7,
## calculated_bodyparts=2, calculated_nerves=2), flags3 2/32
## (body_temp_in_range=7, size_modifier_computed=7), 11 in
## total. Active-unit extras: check_flows=4, tame=6,
## swimming=2, roaming_wilderness_population_source=24
## (not_a_map_feature=4), vision_cone_set=1; active nonzero
## 6/32, 8/32 and 3/32. Citizen sample (Miner):
## flags1=[can_swap, important_historical_figure,
## move_state], flags2=[breathing_good,
## calculated_bodyparts, calculated_nerves,
## important_historical_figure, vision_good],
## flags3=[body_temp_in_range, size_modifier_computed];
## dog/cat samples flags1=[can_swap, move_state, tame].
## Granite boulder and steel bars controls staged at the
## first citizen both survived; active 37->37, citizens 7,
## field counts 32/32/32 across the advance.
##
## PARTIAL, named: OSDF creatures now carry flags1..flags4
## records in exactly this shape, stamped at spawn and
## re-synced from live creature state (faction, species,
## tame, hostile, state and the legacy marker fields) by
## Simulation.unit_flag_census, which cross-tabs per-flag
## true counts citizens vs all active units in the genuine
## readback shape. The genuine 37-unit population is
## recorded below, never presented as an OSDF count: OSDF
## censuses only the units it actually holds. No flag
## semantics or transitions are simulated yet beyond the
## derived subset: nothing sets has_mood/had_mood from a
## mood, on_ground, check_flows, calculated_bodyparts,
## calculated_nerves, vision_cone_set, swimming from water,
## roaming wilderness population membership, ghostly,
## caged/chained from restraint, or any flags4 bit from
## play, and the 28 unnamed flags4 numeric bits carry no
## values. The flag surface above is exact; the behaviour
## behind most of it is not simulated yet.

# Genuine df.unit_flags1: name -> measured bit, 0..31.
const FLAGS1 := {
	"move_state": 0, "inactive": 1, "has_mood": 2,
	"had_mood": 3, "marauder": 4, "drowning": 5,
	"merchant": 6, "forest": 7, "left": 8, "rider": 9,
	"incoming": 10, "diplomat": 11, "zombie": 12,
	"skeleton": 13, "can_swap": 14, "on_ground": 15,
	"projectile": 16, "active_invader": 17,
	"hidden_in_ambush": 18, "invader_origin": 19,
	"coward": 20, "hidden_ambusher": 21, "invades": 22,
	"check_flows": 23, "ridden": 24, "caged": 25,
	"tame": 26, "chained": 27, "royal_guard": 28,
	"fortress_guard": 29, "suppress_wield": 30,
	"important_historical_figure": 31,
}

# Genuine df.unit_flags2: name -> measured bit, 0..31.
const FLAGS2 := {
	"swimming": 0, "sparring": 1, "no_notify": 2,
	"unused": 3, "calculated_nerves": 4,
	"calculated_bodyparts": 5,
	"important_historical_figure": 6, "killed": 7,
	"cleanup_1": 8, "cleanup_2": 9, "cleanup_3": 10,
	"for_trade": 11, "trade_resolved": 12,
	"has_breaks": 13, "gutted": 14,
	"circulatory_spray": 15, "locked_in_for_trading": 16,
	"slaughter": 17, "underworld": 18, "resident": 19,
	"cleanup_4": 20, "calculated_insulation": 21,
	"visitor_uninvited": 22, "visitor": 23,
	"calculated_inventory": 24, "vision_good": 25,
	"vision_damaged": 26, "vision_missing": 27,
	"breathing_good": 28, "breathing_problem": 29,
	"roaming_wilderness_population_source": 30,
	"roaming_wilderness_population_source_not_a_map_feature": 31,
}

# Genuine df.unit_flags3: name -> measured bit, 0..31.
const FLAGS3 := {
	"body_part_relsize_computed": 0,
	"size_modifier_computed": 1,
	"stuck_weapon_computed": 2, "compute_health": 3,
	"announce_titan": 4, "unk5": 5, "on_crutch": 6,
	"weight_computed": 7, "body_temp_in_range": 8,
	"wait_until_reveal": 9, "scuttle": 10, "unk11": 11,
	"ghostly": 12, "unk13": 13, "unk14": 14, "unk15": 15,
	"unk16": 16, "no_meandering": 17, "floundering": 18,
	"exit_vehicle1": 19, "exit_vehicle2": 20,
	"dangerous_terrain": 21, "adv_yield": 22,
	"vision_cone_set": 23, "unk24": 24,
	"emotionally_overloaded": 25, "unk26": 26,
	"available_for_adoption": 27, "gelded": 28,
	"marked_for_gelding": 29, "injury_thought": 30,
	"unk31": 31,
}

# Genuine df.unit_flags4: only 4 named fields, bits 0..3,
# beside 28 numeric bits that carry no names or values.
const FLAGS4 := {
	"unk0": 0, "unk1": 1, "unk2": 2, "unk3": 3,
}

const BANKS := ["flags1", "flags2", "flags3", "flags4"]

# Genuine numeric bits beside the named fields, per bank.
const NUMERIC_BITS := {
	"flags1": 0, "flags2": 0, "flags3": 0, "flags4": 28,
}

# Recorded genuine census, labelled recorded only: OSDF
# holds its own smaller population and never presents
# these counts as its own — PARTIAL.
const GENUINE_CENSUS := {
	"active": 37, "citizens": 7, "noncitizens": 30,
	"citizen_nonzero": {"flags1": 4, "flags2": 5,
		"flags3": 2},
	"active_nonzero": {"flags1": 6, "flags2": 8,
		"flags3": 3},
	"citizen_true": {
		"flags1": {"can_swap": 7,
			"important_historical_figure": 7,
			"move_state": 7, "on_ground": 2},
		"flags2": {"breathing_good": 7,
			"calculated_bodyparts": 2,
			"calculated_nerves": 2,
			"important_historical_figure": 7,
			"vision_good": 7},
		"flags3": {"body_temp_in_range": 7,
			"size_modifier_computed": 7},
	},
	"active_true": {
		"flags1": {"can_swap": 37, "check_flows": 4,
			"important_historical_figure": 7,
			"move_state": 36, "on_ground": 2, "tame": 6},
		"flags2": {"breathing_good": 35,
			"calculated_bodyparts": 3,
			"calculated_nerves": 3,
			"important_historical_figure": 7,
			"roaming_wilderness_population_source": 24,
			"roaming_wilderness_population_source_not_a_map_feature": 4,
			"swimming": 2, "vision_good": 37},
		"flags3": {"body_temp_in_range": 33,
			"size_modifier_computed": 37,
			"vision_cone_set": 1},
	},
}


static func bank_table(bank: String) -> Dictionary:
	match bank:
		"flags1":
			return FLAGS1
		"flags2":
			return FLAGS2
		"flags3":
			return FLAGS3
		"flags4":
			return FLAGS4
	return {}


static func flag_count(bank: String) -> int:
	return bank_table(bank).size()


static func flag_bit(bank: String, flag_name: String) -> int:
	return int(bank_table(bank).get(flag_name, -1))


static func flag_name(bank: String, bit: int) -> String:
	var table := bank_table(bank)
	for n in table:
		if int(table[n]) == bit:
			return str(n)
	return ""


static func flag_names(bank: String) -> Array:
	var out: Array = bank_table(bank).keys()
	out.sort()
	return out


## A bank record in the genuine shape: every named field,
## all false unless overridden. Returns {} for an unknown
## bank or when an override names an unknown flag, so a
## bad staging stages nothing instead of half a record.
static func make_flags(bank: String,
		overrides: Dictionary = {}) -> Dictionary:
	var table := bank_table(bank)
	if table.is_empty():
		return {}
	for n in overrides:
		if not table.has(str(n)):
			return {}
	var out := {}
	for n in table:
		out[str(n)] = bool(overrides.get(str(n), false))
	return out


static func is_valid_flags(bank: String,
		record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	return fields == flag_names(bank)


static func true_flags(bank: String,
		record: Dictionary) -> Array:
	var out: Array = []
	for n in flag_names(bank):
		if bool(record.get(str(n), false)):
			out.append(str(n))
	return out


## The derived subset: flags recomputed from live creature
## state on every sync, bank -> {flag: value}. Flags not
## returned here are preserved as written (record surface
## only, no generating behaviour yet — PARTIAL). Semantics
## of the derived flags follow the live OSDF fields named
## in each line; where genuine prevalence is known to
## differ (on_ground, check_flows, calculated_*,
## vision_cone_set, roaming population) the flag is left
## to its legacy marker field, which nothing sets from
## play yet, and the gap is named rather than faked.
static func derived_flags(c: Dictionary) -> Dictionary:
	var alive := bool(c.get("alive", true)) \
		and not bool(c.get("deceased", false))
	var species := str(c.get("species", ""))
	var faction := str(c.get("faction", ""))
	var state := str(c.get("state", "")).to_lower()
	var undead := species in ["ghost", "zombie",
		"skeleton"] or bool(c.get("undead", false))
	var citizen := alive and species == "dwarf" \
		and faction in ["fortress", "citizen"]
	var histfig := citizen or bool(c.get("noble", false)) \
		or bool(c.get("monarch", false)) \
		or bool(c.get("historical", false))
	var invader := alive and faction == "invader"
	return {
		"flags1": {
			"move_state": alive and state not in [
				"sleeping", "unconscious", "dead",
				"deceased"],
			"inactive": not alive,
			"has_mood": bool(c.get("has_mood", false)),
			"had_mood": bool(c.get("had_mood", false)),
			"marauder": faction == "marauder",
			"drowning": state == "drowning",
			"merchant": faction in ["merchant",
				"caravan"],
			"forest": faction == "forest",
			"left": bool(c.get("left", false)),
			"rider": bool(c.get("riding", false)),
			"incoming": state == "entering",
			"diplomat": faction == "diplomat",
			"zombie": species == "zombie",
			"skeleton": species == "skeleton",
			"can_swap": alive,
			"on_ground": bool(c.get("on_ground", false)),
			"projectile": bool(c.get("projectile", false)),
			"active_invader": invader,
			"hidden_in_ambush": bool(c.get(
				"hidden_in_ambush", false)),
			"invader_origin": faction == "invader",
			"hidden_ambusher": bool(c.get(
				"hidden_ambusher", false)),
			"invades": invader,
			"check_flows": bool(c.get("check_flows", false)),
			"ridden": bool(c.get("ridden", false)),
			"caged": bool(c.get("caged", false)),
			"tame": bool(c.get("tame", false)),
			"chained": bool(c.get("chained", false)),
			"royal_guard": bool(c.get("royal_guard", false)),
			"fortress_guard": bool(c.get(
				"fortress_guard", false)),
			"suppress_wield": bool(c.get(
				"suppress_wield", false)),
			"important_historical_figure": histfig,
		},
		"flags2": {
			"swimming": bool(c.get("swimming", false)) \
				or state == "swimming",
			"sparring": state == "sparring",
			"calculated_nerves": bool(c.get(
				"calculated_nerves", false)),
			"calculated_bodyparts": bool(c.get(
				"calculated_bodyparts", false)),
			"important_historical_figure": histfig,
			"killed": bool(c.get("killed", false)),
			"for_trade": bool(c.get("for_trade", false)),
			"has_breaks": bool(c.get("has_breaks", false)),
			"gutted": bool(c.get("gutted", false)),
			"locked_in_for_trading": bool(c.get(
				"locked_in_for_trading", false)),
			"slaughter": bool(c.get("slaughter", false)) \
				or bool(c.get("marked_for_slaughter",
					false)),
			"underworld": faction == "underworld",
			"resident": bool(c.get("resident", false)),
			"visitor_uninvited": bool(c.get(
				"visitor_uninvited", false)),
			"visitor": faction == "visitor",
			"vision_good": alive \
				and not bool(c.get("blind", false)) \
				and not bool(c.get("vision_damaged",
					false)) \
				and not bool(c.get("vision_missing",
					false)),
			"vision_damaged": bool(c.get(
				"vision_damaged", false)),
			"vision_missing": bool(c.get(
				"vision_missing", false)),
			"breathing_good": alive and not undead \
				and not bool(c.get("breathing_problem",
					false)),
			"breathing_problem": bool(c.get(
				"breathing_problem", false)),
			"roaming_wilderness_population_source":
				bool(c.get(
					"roaming_wilderness_population_source",
					false)),
			"roaming_wilderness_population_source_not_a_map_feature":
				bool(c.get(
					"roaming_wilderness_population_source_not_a_map_feature",
					false)),
		},
		"flags3": {
			"size_modifier_computed": alive,
			"on_crutch": bool(c.get("on_crutch", false)),
			"body_temp_in_range": alive and not undead,
			"ghostly": species == "ghost" \
				or bool(c.get("ghostly", false)),
			"no_meandering": bool(c.get(
				"no_meandering", false)),
			"floundering": state == "floundering",
			"dangerous_terrain": bool(c.get(
				"dangerous_terrain", false)),
			"vision_cone_set": bool(c.get(
				"vision_cone_set", false)),
			"emotionally_overloaded": bool(c.get(
				"emotionally_overloaded", false)),
			"available_for_adoption": bool(c.get(
				"available_for_adoption", false)),
			"gelded": bool(c.get("gelded", false)),
			"marked_for_gelding": bool(c.get(
				"marked_for_gelding", false)),
		},
		"flags4": {},
	}


static func is_derived(bank: String,
		flag_name: String) -> bool:
	return (derived_flags({}).get(bank, {}) as Dictionary) \
		.has(flag_name)


## Live census over OSDF creature records in the genuine
## readback shape: active/citizen/non-citizen totals and,
## per bank, per-flag true counts cross-tabbed citizens vs
## all active units with nonzero-flag counts. Citizens are
## the alive fortress/citizen dwarves, as genuine counted
## its 7. Creatures staged before this owner existed (old
## saves) have no bank records; they census with every
## flag false and are counted in missing_flags so the gap
## is visible rather than silently repaired here (the
## simulation sync stamps them before its own census).
static func census(creatures: Array) -> Dictionary:
	var active: Array = []
	var citizens: Array = []
	for c in creatures:
		if not (c is Dictionary):
			continue
		if not bool(c.get("alive", true)) \
				or bool(c.get("deceased", false)):
			continue
		active.append(c)
		if str(c.get("species", "")) == "dwarf" \
				and str(c.get("faction", "")) in [
					"fortress", "citizen"]:
			citizens.append(c)
	var missing := 0
	for c in active:
		for bank in BANKS:
			if not is_valid_flags(bank, c.get(bank)):
				missing += 1
				break
	var banks := {}
	var citizen_nonzero_total := 0
	for bank in BANKS:
		var citizen_true := {}
		var active_true := {}
		for n in flag_names(bank):
			citizen_true[str(n)] = 0
			active_true[str(n)] = 0
		for c in citizens:
			var rec: Dictionary = c.get(bank, {}) \
				if c.get(bank) is Dictionary else {}
			for n in true_flags(bank, rec):
				citizen_true[str(n)] = \
					int(citizen_true[str(n)]) + 1
		for c in active:
			var rec: Dictionary = c.get(bank, {}) \
				if c.get(bank) is Dictionary else {}
			for n in true_flags(bank, rec):
				active_true[str(n)] = \
					int(active_true[str(n)]) + 1
		var citizen_nonzero := 0
		var active_nonzero := 0
		for n in citizen_true:
			if int(citizen_true[n]) > 0:
				citizen_nonzero += 1
			if int(active_true[n]) > 0:
				active_nonzero += 1
		citizen_nonzero_total += citizen_nonzero
		banks[bank] = {
			"named_fields": flag_count(bank),
			"numeric_bits": int(NUMERIC_BITS[bank]),
			"citizen_true": citizen_true,
			"active_true": active_true,
			"citizen_nonzero": citizen_nonzero,
			"active_nonzero": active_nonzero,
		}
	return {
		"active": active.size(),
		"citizens": citizens.size(),
		"noncitizens": active.size() - citizens.size(),
		"missing_flags": missing,
		"citizen_nonzero_total": citizen_nonzero_total,
		"banks": banks,
	}


## Self-consistency of the owner tables and the recorded
## genuine census. Returns a list of problems; empty is
## consistent. This proves the table, not parity.
static func validate() -> Array:
	var problems: Array = []
	for bank in BANKS:
		var table := bank_table(bank)
		var want := 4 if bank == "flags4" else 32
		if table.size() != want:
			problems.append("%s fields %d want %d" % [
				bank, table.size(), want])
		var seen := {}
		for n in table:
			var bit := int(table[n])
			if bit < 0 or bit >= want or seen.has(bit):
				problems.append("%s bit %s=%d" % [
					bank, str(n), bit])
			seen[bit] = true
		if seen.size() != want:
			problems.append("%s bits not contiguous" % bank)
	if int(NUMERIC_BITS["flags4"]) != 28:
		problems.append("flags4 numeric bits")
	var g: Dictionary = GENUINE_CENSUS
	if int(g["active"]) != int(g["citizens"]) \
			+ int(g["noncitizens"]):
		problems.append("genuine active split")
	for bank in ["flags1", "flags2", "flags3"]:
		var citizen_true: Dictionary = \
			g["citizen_true"][bank]
		var active_true: Dictionary = \
			g["active_true"][bank]
		if citizen_true.size() != int(
				g["citizen_nonzero"][bank]):
			problems.append("genuine citizen nonzero "
				+ bank)
		if active_true.size() != int(
				g["active_nonzero"][bank]):
			problems.append("genuine active nonzero "
				+ bank)
		for n in citizen_true:
			if flag_bit(bank, str(n)) < 0 \
					or int(citizen_true[n]) < 1 \
					or int(citizen_true[n]) > int(
						g["citizens"]) \
					or int(citizen_true[n]) > int(
						active_true.get(n, 0)):
				problems.append("genuine citizen "
					+ bank + " " + str(n))
		for n in active_true:
			if flag_bit(bank, str(n)) < 0 \
					or int(active_true[n]) < 1 \
					or int(active_true[n]) > int(
						g["active"]):
				problems.append("genuine active "
					+ bank + " " + str(n))
	return problems
