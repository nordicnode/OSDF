extends RefCounted
## Crime type surface owner (trade/society justice).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario crime-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 14/0, advance 8s,
## tick delta 792): df.crime.T_mode has exactly 19 keys, dense
## 0..18 in the order tabled below (ProductionOrderViolation=0
## .. Bribery=18). The base save held exactly 0 world crimes
## (world.crimes.all=0, world.crimes.bad=0, distinct modes=0),
## so no per-mode world samples exist; every mode value
## round-tripped 19/19 on a fresh uninserted df.crime record.
## A fresh record's defaults read id=0, mode=0,
## criminal_hf=-1, and its field surface was exactly the 29
## fields tabled below. Granite boulder (id 1378) and steel
## bars (id 1379) controls at the first citizen both survived
## the advance, and crime/mode counts stayed 0->0.
##
## PARTIAL, named: OSDF now holds the exact 19-key T_mode
## table, the 29-field fresh-record surface and a census over
## its live crime records (Simulation.crime_census), and
## record_crime stamps the genuine mode_id from this table at
## creation (the interim snake_case mode string is kept for
## existing consumers). Only 2 of the 19 modes are produced by
## live simulation today (ProductionOrderViolation=0 on
## mandate expiry, ExportViolation=1 on export carry-off,
## both justice-gated, Prompt 14.48); the other 17 modes have
## no generator, discovery, trial or punishment chain yet, and
## witnessed-crime variants (witnessed/stolen/moved/handoff/
## missing_property) are announcement variants, not T_mode
## values, so they stamp mode_id=-1 and census as bad/unknown
## rather than being folded into a genuine mode. Live records
## still use interim field names (criminal/accused/victim, no
## criminal_hf/victim_hf/convict_data/victim_data/
## counterintelligence/unk_v47_vector_3), and fresh-record
## defaults beyond id/mode/criminal_hf were not measured by
## the genuine scene, so they carry interim -1/0/false/empty
## values. crimes.bad semantics were not asserted genuine
## (bad=0 within total=0 only); OSDF bad counts live records
## whose mode does not resolve in this table. The type
## surface above is exact; the justice behaviour behind it
## is not.

# Genuine df.crime.T_mode, dense 0..18 in measured order.
const CRIME_MODES: Array[String] = [
	"ProductionOrderViolation", "ExportViolation",
	"JobOrderViolation", "ConspiracyToSlowLabor",
	"Murder", "DisorderlyBehavior",
	"BuildingDestruction", "Vandalism", "Theft",
	"Robbery", "BloodDrinking", "Embezzlement",
	"AttemptedMurder", "Kidnapping",
	"AttemptedKidnapping", "AttemptedTheft", "Treason",
	"Espionage", "Bribery",
]

# Genuine df.crime.T_mode: name -> measured value, plus the
# interim snake_case strings live OSDF records already carry.
const CRIME_MODE_VALUES := {
	"ProductionOrderViolation": 0,
	"production_order_violation": 0,
	"ExportViolation": 1, "export_violation": 1,
	"JobOrderViolation": 2, "job_order_violation": 2,
	"ConspiracyToSlowLabor": 3,
	"conspiracy_to_slow_labor": 3,
	"Murder": 4, "murder": 4,
	"DisorderlyBehavior": 5, "disorderly_behavior": 5,
	"BuildingDestruction": 6, "building_destruction": 6,
	"Vandalism": 7, "vandalism": 7,
	"Theft": 8, "theft": 8,
	"Robbery": 9, "robbery": 9,
	"BloodDrinking": 10, "blood_drinking": 10,
	"Embezzlement": 11, "embezzlement": 11,
	"AttemptedMurder": 12, "attempted_murder": 12,
	"Kidnapping": 13, "kidnapping": 13,
	"AttemptedKidnapping": 14, "attempted_kidnapping": 14,
	"AttemptedTheft": 15, "attempted_theft": 15,
	"Treason": 16, "treason": 16,
	"Espionage": 17, "espionage": 17,
	"Bribery": 18, "bribery": 18,
}

# Genuine df.crime field surface, sorted as read back (29).
const FIELD_SURFACE: Array[String] = [
	"agreement_id", "convict_data", "convicted_hf",
	"convicted_hf_2", "convicted_hf_3",
	"counterintelligence", "criminal", "criminal_hf",
	"criminal_hf_2", "criminal_hf_3", "discovered_time",
	"discovered_year", "entity", "event_time",
	"event_year", "flags", "id", "incident_id", "item_id",
	"mode", "punishment", "reports", "site",
	"unk_v47_vector_3", "victim_data", "victim_hf",
	"victim_hf_2", "victim_hf_3", "witnesses",
]

# The 2 modes live OSDF simulation produces today
# (Prompt 14.48 mandate expiry / export carry-off).
const LIVE_MODES: Array[String] = [
	"ProductionOrderViolation", "ExportViolation",
]

# Recorded genuine census, labelled recorded only: OSDF
# censuses only the crimes it actually holds, and never
# presents these counts as its own.
const GENUINE_CENSUS := {
	"citizens": 7,
	"mode_keys": 19,
	"world_crimes": 0,
	"bad_crimes": 0,
	"distinct_modes": 0,
	"roundtrip": 19,
	"fresh_id": 0,
	"fresh_mode": 0,
	"fresh_criminal_hf": -1,
	"tick_delta": 792,
	"controls": ["granite", "steel bars"],
}


static func crime_mode_count() -> int:
	return CRIME_MODES.size()


static func crime_mode_name(value: int) -> String:
	if value < 0 or value >= CRIME_MODES.size():
		return ""
	return CRIME_MODES[value]


## Genuine name or interim snake_case string -> measured
## T_mode value; -1 for anything else (witnessed-crime
## announcement variants are not modes and stay -1).
static func crime_mode_value(mode_name: String) -> int:
	return int(CRIME_MODE_VALUES.get(mode_name, -1))


static func is_crime_mode(value: int) -> bool:
	return value >= 0 and value < CRIME_MODES.size()


## One fresh uninserted record in the genuine 29-field
## shape, the OSDF counterpart of df.crime:new(). Measured
## defaults id=0, mode as set, criminal_hf=-1; every other
## default is interim (named in the header). Returns {}
## for a mode outside 0..18, staging nothing.
static func make_fresh_record(mode_value: int = 0) -> Dictionary:
	if not is_crime_mode(mode_value):
		return {}
	return {
		"id": 0,
		"mode": mode_value,
		"criminal": -1,
		"criminal_hf": -1,
		"criminal_hf_2": -1,
		"criminal_hf_3": -1,
		"victim_hf": -1,
		"victim_hf_2": -1,
		"victim_hf_3": -1,
		"convicted_hf": -1,
		"convicted_hf_2": -1,
		"convicted_hf_3": -1,
		"entity": -1,
		"site": -1,
		"event_year": -1,
		"event_time": -1,
		"discovered_year": -1,
		"discovered_time": -1,
		"incident_id": -1,
		"item_id": -1,
		"agreement_id": -1,
		"flags": {
			"discovered": false,
			"needs_trial": false,
			"sentenced": false,
		},
		"punishment": {
			"give_beating": 0,
			"hammerstrikes": 0,
			"prison_time": 0,
		},
		"witnesses": [],
		"reports": [],
		"counterintelligence": [],
		"convict_data": [],
		"victim_data": [],
		"unk_v47_vector_3": [],
	}


## Resolve a live record's mode: stamped mode_id first,
## then its mode string through this table. -1 unknown.
static func record_mode_value(rec: Dictionary) -> int:
	var stamped := int(rec.get("mode_id", -1))
	if is_crime_mode(stamped):
		return stamped
	return crime_mode_value(str(rec.get("mode", "")))


## Live census in the genuine readback shape: total,
## distinct modes present, by-mode counts, flag counts
## (discovered/needs_trial/sentenced), witness/report
## totals, convicted count, punishment maxima and up to
## 10 samples. Records whose mode does not resolve count
## as bad, never silently folded into a genuine mode.
static func census(crimes: Array) -> Dictionary:
	var by_mode: Dictionary = {}
	var flags := {
		"discovered": 0, "needs_trial": 0, "sentenced": 0}
	var samples: Array[String] = []
	var bad := 0
	var witnesses := 0
	var reports := 0
	var convicted := 0
	var prison_max := 0
	var hammer_max := 0
	var beating := 0
	for rec_v in crimes:
		if not rec_v is Dictionary:
			bad += 1
			continue
		var rec: Dictionary = rec_v
		var value := record_mode_value(rec)
		if value < 0:
			bad += 1
		else:
			var mode_name := crime_mode_name(value)
			by_mode[mode_name] = int(
				by_mode.get(mode_name, 0)) + 1
			if samples.size() < 10:
				samples.append(
					"%s id=%d criminal=%d victim=%d" % [
						mode_name, int(rec.get("id", 0)),
						int(rec.get("criminal", -1)),
						int(rec.get("victim", -1))])
		for flag in flags:
			if bool(rec.get(flag, false)):
				flags[flag] = int(flags[flag]) + 1
		if rec.get("witnesses") is Array:
			witnesses += (rec["witnesses"] as Array).size()
		if rec.get("reports") is Array:
			reports += (rec["reports"] as Array).size()
		if int(rec.get("convicted_hf", -1)) >= 0:
			convicted += 1
		if rec.get("punishment") is Dictionary:
			var pun: Dictionary = rec["punishment"]
			prison_max = maxi(prison_max,
				int(pun.get("prison_time", 0)))
			hammer_max = maxi(hammer_max,
				int(pun.get("hammerstrikes", 0)))
			if int(pun.get("give_beating", 0)) > 0:
				beating += 1
	return {
		"total": crimes.size(),
		"bad": bad,
		"distinct": by_mode.size(),
		"by_mode": by_mode,
		"flags": flags,
		"witnesses": witnesses,
		"reports": reports,
		"convicted": convicted,
		"prison_max": prison_max,
		"hammer_max": hammer_max,
		"beating": beating,
		"samples": samples,
	}


## Owner tables self-consistent and the recorded genuine
## census internally consistent (19 dense modes, snake_case
## aliases resolve to the same values, fresh record has
## exactly the 29 genuine fields, live modes are a subset).
## Empty array = valid.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if CRIME_MODES.size() != 19:
		problems.append("crime T_mode table is not 19 keys")
	for i in CRIME_MODES.size():
		if crime_mode_value(CRIME_MODES[i]) != i:
			problems.append("crime mode %s is not dense at %d"
				% [CRIME_MODES[i], i])
	if FIELD_SURFACE.size() != 29:
		problems.append("field surface is not 29 fields")
	var fresh := make_fresh_record()
	var keys: Array = fresh.keys()
	keys.sort()
	if keys != Array(FIELD_SURFACE):
		problems.append("fresh record is not the 29-field shape")
	if int(fresh.get("id", -9)) != 0 \
			or int(fresh.get("mode", -9)) != 0 \
			or int(fresh.get("criminal_hf", 0)) != -1:
		problems.append("fresh defaults are not id=0 mode=0 criminal_hf=-1")
	for mode_name in LIVE_MODES:
		if crime_mode_value(mode_name) < 0:
			problems.append("live mode %s not in table"
				% mode_name)
	if int(GENUINE_CENSUS["roundtrip"]) \
			!= int(GENUINE_CENSUS["mode_keys"]):
		problems.append("genuine roundtrip is not 19/19")
	return problems
