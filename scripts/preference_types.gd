extends RefCounted
## Preference type surface owner (dwarf-life preference census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario preference-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 15/0, advance 7s,
## tick delta 242): df.unit_preference.T_type has exactly 12
## keys, LikeMaterial=0, LikeCreature=1, LikeFood=2,
## HateCreature=3, LikeItem=4, LikePlant=5, LikeTree=6,
## LikeColor=7, LikeShape=8, LikePoeticForm=9,
## LikeMusicalForm=10, LikeDanceForm=11. The candidate names
## unit_preference_type and preference_type do not exist; the
## record itself is unit_preference with 15 fields (active,
## color_id, creature_id, dance_form_id, item_subtype,
## item_type, mat_state, matindex, mattype, musical_form_id,
## plant_id, poetic_form_id, prefstring_seed, shape_id, type).
## The 7 citizens held 94 soul.preferences, all 94 active,
## 11 to 17 per citizen (13, 14, 11, 14, 17, 12, 13), across
## 10 distinct types: LikeMaterial=34, LikeFood=19,
## LikeItem=13, LikeCreature=9, HateCreature=7 (exactly 1 per
## citizen), LikeColor=3, LikePoeticForm=3, LikeDanceForm=2,
## LikeMusicalForm=2, LikeShape=2. LikePlant and LikeTree are
## real enum keys carried by 0 of the 94. Target fields set
## (value >= 0): the 8 union id fields (item_type, creature_id,
## color_id, shape_id, plant_id, dance_form_id,
## musical_form_id, poetic_form_id) each read 60, because the
## 60 non-material records share 1 union id across all of
## them; item_subtype read 6, mattype 53, matindex 51.
## prefstring_seed was distinct on all 94, min 11000087, max
## 1073127944. One full sample record per distinct type was
## read back (SAMPLES below, exact field values). Granite
## boulder and steel bars controls staged at the first citizen
## both survived; total 94->94 and distinct 10->10 across the
## advance, citizens=7.
##
## PARTIAL, named: OSDF now holds the exact 12-key type
## surface, the 15-field record shape, the 10 measured sample
## records, the recorded genuine census aggregates above, and
## a live census over preference records actually staged on
## OSDF citizens (simulation.gd add_citizen_preference /
## preference_census). OSDF does not generate preferences for
## its citizens: no citizen is born or arrives with the
## genuine 11 to 17 preferences, the full 94-record population
## is not held (10 of 94 sample records held), preference
## strings are not rendered from prefstring_seed (the likes
## text is unproven), and no preference is added, removed,
## satisfied or acted on by mood, eating, crafting or thought
## systems yet. The type surface and samples are exact;
## generation, rendering and behaviour are not here yet.

# Genuine df.unit_preference.T_type: name -> measured id.
const TYPES := {
	"LikeMaterial": 0, "LikeCreature": 1, "LikeFood": 2,
	"HateCreature": 3, "LikeItem": 4, "LikePlant": 5,
	"LikeTree": 6, "LikeColor": 7, "LikeShape": 8,
	"LikePoeticForm": 9, "LikeMusicalForm": 10,
	"LikeDanceForm": 11,
}

# Candidate enum names the genuine census probed that do NOT
# exist in 0.47.05; the record is unit_preference itself.
const NOT_TYPES: Array[String] = [
	"unit_preference_type", "preference_type",
]

# Genuine unit_preference record fields, measured, sorted.
const RECORD_FIELDS: Array[String] = [
	"active", "color_id", "creature_id", "dance_form_id",
	"item_subtype", "item_type", "mat_state", "matindex",
	"mattype", "musical_form_id", "plant_id",
	"poetic_form_id", "prefstring_seed", "shape_id", "type",
]

# Target fields the genuine census cross-tabbed (value >= 0
# counts as set). The 8 union id fields share 1 id on
# non-material records; item_subtype, mattype and matindex
# are separate.
const TARGET_FIELDS: Array[String] = [
	"item_type", "item_subtype", "creature_id", "color_id",
	"shape_id", "plant_id", "mattype", "matindex",
	"dance_form_id", "musical_form_id", "poetic_form_id",
]
const UNION_ID_FIELDS: Array[String] = [
	"item_type", "creature_id", "color_id", "shape_id",
	"plant_id", "dance_form_id", "musical_form_id",
	"poetic_form_id",
]

# The 10 named genuine samples OSDF holds, 1 per distinct
# type present, exact field values as read back. union_id is
# the shared id across the 8 union fields (-1 on the
# LikeMaterial sample, whose target is the material alone).
const SAMPLES := {
	"LikeMaterial": {"union_id": -1, "item_subtype": -1,
		"mat_state": 0, "mattype": 0, "matindex": 193,
		"prefstring_seed": 410268737, "active": true},
	"LikeCreature": {"union_id": 188, "item_subtype": -1,
		"mat_state": 0, "mattype": -1, "matindex": -1,
		"prefstring_seed": 698827558, "active": true},
	"LikeFood": {"union_id": 47, "item_subtype": -1,
		"mat_state": 0, "mattype": 20, "matindex": 371,
		"prefstring_seed": 635367098, "active": true},
	"HateCreature": {"union_id": 537, "item_subtype": -1,
		"mat_state": 0, "mattype": -1, "matindex": -1,
		"prefstring_seed": 165669604, "active": true},
	"LikeItem": {"union_id": 11, "item_subtype": -1,
		"mat_state": 0, "mattype": -1, "matindex": -1,
		"prefstring_seed": 446952093, "active": true},
	"LikeColor": {"union_id": 27, "item_subtype": -1,
		"mat_state": 0, "mattype": -1, "matindex": -1,
		"prefstring_seed": 651978820, "active": true},
	"LikeShape": {"union_id": 11, "item_subtype": -1,
		"mat_state": 0, "mattype": -1, "matindex": -1,
		"prefstring_seed": 788640703, "active": true},
	"LikePoeticForm": {"union_id": 1, "item_subtype": -1,
		"mat_state": 0, "mattype": -1, "matindex": -1,
		"prefstring_seed": 553609439, "active": true},
	"LikeMusicalForm": {"union_id": 1, "item_subtype": -1,
		"mat_state": 0, "mattype": -1, "matindex": -1,
		"prefstring_seed": 703852181, "active": true},
	"LikeDanceForm": {"union_id": 0, "item_subtype": -1,
		"mat_state": 0, "mattype": -1, "matindex": -1,
		"prefstring_seed": 989656858, "active": true},
}

# Recorded genuine census aggregates over all 94 citizen
# preferences. Recorded only: OSDF holds 10 of the 94
# records, so these counts are never presented as an OSDF
# census.
const GENUINE_CENSUS := {
	"total": 94,
	"active": 94,
	"citizens": 7,
	"citizens_with_preferences": 7,
	"distinct_types_present": 10,
	"per_citizen": [13, 14, 11, 14, 17, 12, 13],
	"by_type": {
		"HateCreature": 7, "LikeColor": 3, "LikeCreature": 9,
		"LikeDanceForm": 2, "LikeFood": 19, "LikeItem": 13,
		"LikeMaterial": 34, "LikeMusicalForm": 2,
		"LikePoeticForm": 3, "LikeShape": 2,
	},
	"target_fields_set": {
		"color_id": 60, "creature_id": 60, "dance_form_id": 60,
		"item_subtype": 6, "item_type": 60, "matindex": 51,
		"mattype": 53, "musical_form_id": 60, "plant_id": 60,
		"poetic_form_id": 60, "shape_id": 60,
	},
	"prefstring_seed_distinct": 94,
	"prefstring_seed_min": 11000087,
	"prefstring_seed_max": 1073127944,
}


static func type_count() -> int:
	return TYPES.size()


static func type_id(type_name: String) -> int:
	return int(TYPES.get(type_name, -1))


static func type_name(id: int) -> String:
	for n in TYPES:
		if int(TYPES[n]) == id:
			return str(n)
	return ""


static func type_names() -> Array:
	var out: Array = TYPES.keys()
	out.sort()
	return out


## A preference record in the genuine 15-field shape. The 8
## union id fields all carry union_id, as genuine
## non-material records do (-1 when the target is the
## material alone). Returns {} when the type name is not a
## genuine preference type, so a bad staging stages nothing
## instead of half a record.
static func make_record(type_name_: String, union_id: int,
		mattype: int = -1, matindex: int = -1,
		item_subtype: int = -1, mat_state: int = 0,
		prefstring_seed: int = 0,
		active: bool = true) -> Dictionary:
	if not TYPES.has(type_name_):
		return {}
	var out := {
		"active": active,
		"item_subtype": item_subtype,
		"mat_state": mat_state,
		"matindex": matindex,
		"mattype": mattype,
		"prefstring_seed": prefstring_seed,
		"type": int(TYPES[type_name_]),
	}
	for f in UNION_ID_FIELDS:
		out[f] = union_id
	return out


static func is_valid_record(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	if fields != Array(RECORD_FIELDS):
		return false
	return type_name(int((record as Dictionary)
		.get("type", -1))) != ""


## One held sample record in the genuine readback shape, or
## {} for a type with no measured sample (LikePlant and
## LikeTree were present on 0 of the 94 genuine records).
static func sample_record(type_name_: String) -> Dictionary:
	if not SAMPLES.has(type_name_):
		return {}
	var s: Dictionary = SAMPLES[type_name_]
	return make_record(type_name_, int(s["union_id"]),
		int(s["mattype"]), int(s["matindex"]),
		int(s["item_subtype"]), int(s["mat_state"]),
		int(s["prefstring_seed"]), bool(s["active"]))


static func sample_records() -> Array:
	var out: Array = []
	var names: Array = SAMPLES.keys()
	names.sort()
	for n in names:
		out.append(sample_record(str(n)))
	return out


## Live census over preference records OSDF actually holds,
## in the genuine readback shape: total, active, distinct
## types present, per-type and per-type/active counts,
## target fields set (value >= 0), prefstring_seed spread.
## Records without the genuine shape are counted in
## invalid_records so the gap is visible rather than
## silently repaired. This never claims the recorded
## 94-preference genuine census; that stays in
## GENUINE_CENSUS, labelled.
static func census(records: Array) -> Dictionary:
	var by_type := {}
	var by_type_active := {}
	var target_set := {}
	var seeds := {}
	var active := 0
	var invalid := 0
	var seed_min := 0
	var seed_max := 0
	for r in records:
		if not is_valid_record(r):
			invalid += 1
			continue
		var record: Dictionary = r
		var tn := type_name(int(record["type"]))
		by_type[tn] = int(by_type.get(tn, 0)) + 1
		var act := bool(record["active"])
		if act:
			active += 1
		var ka := tn + "/" + str(act)
		by_type_active[ka] = int(by_type_active.get(ka, 0)) + 1
		for f in TARGET_FIELDS:
			if int(record[f]) >= 0:
				target_set[f] = int(target_set.get(f, 0)) + 1
		var seed := int(record["prefstring_seed"])
		if seeds.is_empty() or seed < seed_min:
			seed_min = seed
		if seeds.is_empty() or seed > seed_max:
			seed_max = seed
		seeds[seed] = true
	return {
		"total": records.size(),
		"active": active,
		"distinct_types_present": by_type.size(),
		"by_type": by_type,
		"by_type_active": by_type_active,
		"target_fields_set": target_set,
		"prefstring_seed_distinct": seeds.size(),
		"prefstring_seed_min": seed_min,
		"prefstring_seed_max": seed_max,
		"invalid_records": invalid,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if TYPES.size() != 12:
		errors.append("types %d want 12" % TYPES.size())
	var ids := {}
	for n in TYPES:
		var id := int(TYPES[n])
		if ids.has(id):
			errors.append("duplicate type id %d" % id)
		ids[id] = true
	for id in range(0, 12):
		if not ids.has(id):
			errors.append("type id %d missing" % id)
	for n in NOT_TYPES:
		if TYPES.has(n):
			errors.append("%s named, genuine not a type" % n)
	if RECORD_FIELDS.size() != 15:
		errors.append("record fields %d want 15"
			% RECORD_FIELDS.size())
	for f in TARGET_FIELDS:
		if not f in RECORD_FIELDS:
			errors.append("target field %s not in record" % f)
	if SAMPLES.size() != 10:
		errors.append("samples %d want 10" % SAMPLES.size())
	for n in SAMPLES:
		if not TYPES.has(str(n)):
			errors.append("sample %s unknown type" % n)
		if not is_valid_record(sample_record(str(n))):
			errors.append("sample %s invalid record" % n)
	if SAMPLES.has("LikePlant") or SAMPLES.has("LikeTree"):
		errors.append("LikePlant/LikeTree sampled, genuine 0")
	var genuine_by: Dictionary = GENUINE_CENSUS["by_type"]
	if genuine_by.size() != int(
			GENUINE_CENSUS["distinct_types_present"]):
		errors.append("genuine distinct %d want by_type %d" % [
			int(GENUINE_CENSUS["distinct_types_present"]),
			genuine_by.size()])
	var by_sum := 0
	for n in genuine_by:
		if not TYPES.has(str(n)):
			errors.append("genuine by_type %s unknown" % n)
		by_sum += int(genuine_by[n])
	if by_sum != int(GENUINE_CENSUS["total"]):
		errors.append("genuine by_type sum %d want total %d" % [
			by_sum, int(GENUINE_CENSUS["total"])])
	if genuine_by.has("LikePlant") \
			or genuine_by.has("LikeTree"):
		errors.append("LikePlant/LikeTree present, genuine 0")
	if int(genuine_by.get("HateCreature", 0)) \
			!= int(GENUINE_CENSUS["citizens"]):
		errors.append("genuine HateCreature != citizens")
	var per_sum := 0
	for n in GENUINE_CENSUS["per_citizen"]:
		per_sum += int(n)
	if per_sum != int(GENUINE_CENSUS["total"]):
		errors.append("genuine per-citizen sum %d want %d" % [
			per_sum, int(GENUINE_CENSUS["total"])])
	if (GENUINE_CENSUS["per_citizen"] as Array).size() \
			!= int(GENUINE_CENSUS["citizens"]):
		errors.append("genuine per-citizen != citizens")
	if int(GENUINE_CENSUS["active"]) \
			> int(GENUINE_CENSUS["total"]):
		errors.append("genuine active over total")
	var target: Dictionary = GENUINE_CENSUS["target_fields_set"]
	for f in UNION_ID_FIELDS:
		if int(target.get(f, -1)) != 60:
			errors.append("genuine union field %s want 60" % f)
	if int(GENUINE_CENSUS["prefstring_seed_distinct"]) \
			!= int(GENUINE_CENSUS["total"]):
		errors.append("genuine seeds not all distinct")
	return errors
