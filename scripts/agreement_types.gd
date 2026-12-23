extends RefCounted
## Agreement entity store owner (world agreements and
## their detail records: party joining, demonic binding,
## residency, citizenship, parley, position corruption,
## and the plot family).
##
## Genuine 0.47.05 values measured live via the DFHack
## staged scenario agreement-types-census (base save
## region2-00125-04-01, 7 citizens, PASS 13/0, advance
## 7s, tick delta 527): df.agreement_details_type has
## exactly 16 keys, dense 0..15 (JoinParty=0
## DemonicBinding=1 Residency=2 Citizenship=3 Parley=4
## PositionCorruption=5 PlotStealArtifact=6
## PromisePosition=7 PlotAssassination=8 PlotAbduct=9
## PlotSabotage=10 PlotConviction=11 Location=12
## PlotInfiltrationCoup=13 PlotFrameTreason=14
## PlotInduceWar=15). The base world held 388
## agreements with 388 details (exactly 1 detail each:
## multi_detail=0, zero_detail=0) across 9 distinct
## detail types (PositionCorruption=264,
## PlotInfiltrationCoup=43, PlotAssassination=35,
## PlotConviction=17, PlotFrameTreason=16,
## PlotStealArtifact=8, DemonicBinding=3,
## PlotInduceWar=1, PromisePosition=1; JoinParty,
## Residency, Citizenship, Parley, PlotAbduct,
## PlotSabotage and Location absent), 677 parties in
## total, 1 sample per present type with the exact
## agreement/detail/party field surfaces tabled below,
## and fresh-record defaults id=0, details=0, parties=0.
## Granite boulder (id 1378) and steel bars (id 1379)
## controls at the first citizen both survived the
## advance, and agreement total and distinct detail
## types stayed 388->388 and 9->9.
##
## PARTIAL, named: OSDF now holds a live agreement
## store on Simulation (record_agreement /
## add_agreement_detail / agreement_census /
## get_agreement, persisted in saves), the exact 16-key
## detail-type table, the exact measured
## agreement/detail/party field surfaces, and a census
## in the genuine readback shape. No worldgen/history
## generator produces the genuine 388-agreement
## population yet (the recorded census below is labelled
## recorded only and is never presented as OSDF's own
## count; a fresh OSDF fort honestly censuses 0
## agreements), and no agreement is negotiated,
## accepted, honoured or broken live yet: petitions,
## liaison meetings and trade do not create agreement
## records, and plot/diplomacy behaviour behind the
## records is not simulated. A detail's data field is
## an interim empty dictionary (genuine holds a
## per-type subclass structure, unmeasured here),
## agreement flags are an interim empty array, party
## histfig_ids/entity_ids are interim plain id arrays,
## and next_details_id/next_party_id/unk_1/unk_2 carry
## interim counter/0 values (fresh defaults for those
## fields were not read back). The type and field
## surfaces above are exact; the world population and
## behaviour behind them are not.

# df.agreement_details_type, dense 0..15 as measured.
const DETAIL_TYPES: Array[String] = [
	"JoinParty", "DemonicBinding", "Residency",
	"Citizenship", "Parley", "PositionCorruption",
	"PlotStealArtifact", "PromisePosition",
	"PlotAssassination", "PlotAbduct", "PlotSabotage",
	"PlotConviction", "Location",
	"PlotInfiltrationCoup", "PlotFrameTreason",
	"PlotInduceWar",
]

# Exact sorted field surfaces as read back from the
# genuine samples (agreement 8, detail 5, party 4).
const AGREEMENT_FIELDS: Array[String] = [
	"details", "flags", "id", "next_details_id",
	"next_party_id", "parties", "unk_1", "unk_2",
]
const DETAIL_FIELDS: Array[String] = [
	"data", "id", "type", "year", "year_tick",
]
const PARTY_FIELDS: Array[String] = [
	"entity_ids", "histfig_ids", "id", "unk_1",
]

# Recorded genuine census, labelled recorded only: OSDF
# censuses only the agreements it actually holds, and
# never presents these counts as its own.
const GENUINE_CENSUS := {
	"citizens": 7,
	"detail_type_keys": 16,
	"total": 388,
	"details": 388,
	"distinct_detail_types": 9,
	"parties": 677,
	"multi_detail": 0,
	"zero_detail": 0,
	"tick_delta": 527,
	"by_detail_type": {
		"DemonicBinding": 3, "PlotAssassination": 35,
		"PlotConviction": 17, "PlotFrameTreason": 16,
		"PlotInduceWar": 1, "PlotInfiltrationCoup": 43,
		"PlotStealArtifact": 8, "PositionCorruption": 264,
		"PromisePosition": 1,
	},
	"absent_detail_types": [
		"JoinParty", "Residency", "Citizenship", "Parley",
		"PlotAbduct", "PlotSabotage", "Location",
	],
	"samples": {
		"DemonicBinding": {"agreement_id": 0, "parties": 2},
		"PlotAssassination": {"agreement_id": 167,
			"parties": 3},
		"PlotConviction": {"agreement_id": 3, "parties": 1},
		"PlotFrameTreason": {"agreement_id": 31,
			"parties": 1},
		"PlotInduceWar": {"agreement_id": 221, "parties": 2},
		"PlotInfiltrationCoup": {"agreement_id": 28,
			"parties": 2},
		"PlotStealArtifact": {"agreement_id": 218,
			"parties": 3},
		"PositionCorruption": {"agreement_id": 5,
			"parties": 1},
		"PromisePosition": {"agreement_id": 334,
			"parties": 4},
	},
	"fresh_defaults": {"id": 0, "details": 0, "parties": 0},
	"controls": ["granite", "steel bars"],
}


static func detail_type_count() -> int:
	return DETAIL_TYPES.size()


## Genuine name at a measured value; "" outside 0..15.
static func detail_type_name(value: int) -> String:
	if value < 0 or value >= DETAIL_TYPES.size():
		return ""
	return DETAIL_TYPES[value]


## Genuine name -> measured value; -1 for anything else.
static func detail_type_value(p_type_name: String) -> int:
	return DETAIL_TYPES.find(p_type_name)


static func is_detail_type(value: int) -> bool:
	return value >= 0 and value < DETAIL_TYPES.size()


## One party record in the genuine 4-field shape.
## Returns {} for a party id below 0 or non-array id
## lists. histfig/entity ids are interim plain ints.
static func make_party(party_id: int,
		histfig_ids: Array, entity_ids: Array) -> Dictionary:
	if party_id < 0:
		return {}
	for v in histfig_ids:
		if not v is int or int(v) < 0:
			return {}
	for v in entity_ids:
		if not v is int or int(v) < 0:
			return {}
	return {
		"entity_ids": entity_ids.duplicate(),
		"histfig_ids": histfig_ids.duplicate(),
		"id": party_id,
		"unk_1": 0,
	}


## One detail record in the genuine 5-field shape.
## Returns {} for a type outside the measured table, a
## detail id below 0, or a negative year/year_tick.
## data is interim {} (genuine subclass unmeasured).
static func make_detail(detail_id: int, type_v: int,
		year: int, year_tick: int) -> Dictionary:
	if detail_id < 0 or not is_detail_type(type_v) \
			or year < 0 or year_tick < 0:
		return {}
	return {
		"data": {},
		"id": detail_id,
		"type": type_v,
		"year": year,
		"year_tick": year_tick,
	}


## One agreement record in the genuine 8-field shape
## from already-built detail/party records. Returns {}
## (staging nothing) for an id below 0 or any detail or
## party outside its genuine shape. next_* counters
## take max live id + 1 (0 when empty, interim).
static func make_agreement(agreement_id: int,
		details: Array, parties: Array) -> Dictionary:
	if agreement_id < 0:
		return {}
	var next_details_id := 0
	for d in details:
		if not is_valid_detail(d):
			return {}
		next_details_id = maxi(next_details_id,
			int(d["id"]) + 1)
	var next_party_id := 0
	for p in parties:
		if not is_valid_party(p):
			return {}
		next_party_id = maxi(next_party_id, int(p["id"]) + 1)
	return {
		"details": details.duplicate(true),
		"flags": [],
		"id": agreement_id,
		"next_details_id": next_details_id,
		"next_party_id": next_party_id,
		"parties": parties.duplicate(true),
		"unk_1": 0,
		"unk_2": 0,
	}


static func is_valid_party(rec: Variant) -> bool:
	if not rec is Dictionary:
		return false
	var keys: Array = (rec as Dictionary).keys()
	keys.sort()
	if keys != Array(PARTY_FIELDS):
		return false
	if int(rec.get("id", -1)) < 0:
		return false
	if not rec.get("entity_ids") is Array \
			or not rec.get("histfig_ids") is Array:
		return false
	for v in rec["entity_ids"]:
		if not v is int or int(v) < 0:
			return false
	for v in rec["histfig_ids"]:
		if not v is int or int(v) < 0:
			return false
	return true


static func is_valid_detail(rec: Variant) -> bool:
	if not rec is Dictionary:
		return false
	var keys: Array = (rec as Dictionary).keys()
	keys.sort()
	if keys != Array(DETAIL_FIELDS):
		return false
	return int(rec.get("id", -1)) >= 0 \
		and is_detail_type(int(rec.get("type", -1))) \
		and int(rec.get("year", -1)) >= 0 \
		and int(rec.get("year_tick", -1)) >= 0 \
		and rec.get("data") is Dictionary


## A held record is valid when it carries exactly the
## genuine 8 agreement fields, an id at or above 0, and
## only valid detail/party records.
static func is_valid_record(rec: Variant) -> bool:
	if not rec is Dictionary:
		return false
	var keys: Array = (rec as Dictionary).keys()
	keys.sort()
	if keys != Array(AGREEMENT_FIELDS):
		return false
	if int(rec.get("id", -1)) < 0:
		return false
	if not rec.get("details") is Array \
			or not rec.get("parties") is Array \
			or not rec.get("flags") is Array:
		return false
	for d in rec["details"]:
		if not is_valid_detail(d):
			return false
	for p in rec["parties"]:
		if not is_valid_party(p):
			return false
	return true


## Live census in the genuine readback shape: total,
## bad, details, distinct detail types, per-type
## counts, parties, multi/zero-detail agreements,
## absent types and 1 sample per type present. Records
## that fail validation count as bad, never silently
## folded into a genuine type.
static func census(records: Array) -> Dictionary:
	var by_type: Dictionary = {}
	var samples: Dictionary = {}
	var bad := 0
	var details_tot := 0
	var parties_tot := 0
	var multi := 0
	var zero := 0
	for rec_v in records:
		if not is_valid_record(rec_v):
			bad += 1
			continue
		var rec: Dictionary = rec_v
		var nd: int = (rec["details"] as Array).size()
		details_tot += nd
		if nd > 1:
			multi += 1
		if nd == 0:
			zero += 1
		parties_tot += (rec["parties"] as Array).size()
		for d in rec["details"]:
			var tname := detail_type_name(int(d["type"]))
			by_type[tname] = int(by_type.get(tname, 0)) + 1
			if not samples.has(tname):
				samples[tname] = \
					"%s agreement_id=%d parties=%d" \
					% [tname, int(rec["id"]),
						(rec["parties"] as Array).size()]
	var absent: Array[String] = []
	for tname in DETAIL_TYPES:
		if not by_type.has(tname):
			absent.append(tname)
	return {
		"total": records.size(),
		"bad": bad,
		"details": details_tot,
		"distinct_detail_types": by_type.size(),
		"by_detail_type": by_type,
		"parties": parties_tot,
		"multi_detail": multi,
		"zero_detail": zero,
		"absent_detail_types": absent,
		"samples": samples,
	}


## Owner tables self-consistent and the recorded genuine
## census internally consistent (16 dense types, exact
## 8/5/4 surfaces, fresh record in the genuine shape
## with the measured defaults, recorded by-type counts
## sum to 388 across 9 present types with 7 absent,
## details = total with multi/zero 0, 9 samples).
## Empty array = valid.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if detail_type_count() != 16:
		problems.append(
			"agreement_details_type table is not 16 keys")
	for i in detail_type_count():
		if detail_type_value(detail_type_name(i)) != i:
			problems.append(
				"detail type %s is not dense at %d"
				% [detail_type_name(i), i])
	if AGREEMENT_FIELDS.size() != 8 \
			or DETAIL_FIELDS.size() != 5 \
			or PARTY_FIELDS.size() != 4:
		problems.append("field surfaces are not 8/5/4")
	var fresh := make_agreement(0, [], [])
	if not is_valid_record(fresh) \
			or int(fresh.get("id", -1)) != 0 \
			or (fresh.get("details", [1]) as Array).size() != 0 \
			or (fresh.get("parties", [1]) as Array).size() != 0:
		problems.append(
			"fresh agreement is not the genuine shape/defaults")
	var by_type: Dictionary = GENUINE_CENSUS["by_detail_type"]
	var recorded_total := 0
	for tname in by_type:
		recorded_total += int(by_type[tname])
		if detail_type_value(str(tname)) < 0:
			problems.append(
				"recorded type %s not in table" % tname)
	if recorded_total != int(GENUINE_CENSUS["total"]):
		problems.append(
			"recorded by-type counts do not sum to 388")
	if by_type.size() != int(
			GENUINE_CENSUS["distinct_detail_types"]):
		problems.append("recorded distinct types are not 9")
	var absent: Array = GENUINE_CENSUS["absent_detail_types"]
	if absent.size() != 7 or by_type.size() + absent.size() != 16:
		problems.append(
			"recorded present + absent types are not 16")
	for tname in absent:
		if by_type.has(tname) \
				or detail_type_value(str(tname)) < 0:
			problems.append(
				"recorded absent type %s inconsistent" % tname)
	if int(GENUINE_CENSUS["details"]) \
			!= int(GENUINE_CENSUS["total"]) \
			or int(GENUINE_CENSUS["multi_detail"]) != 0 \
			or int(GENUINE_CENSUS["zero_detail"]) != 0:
		problems.append(
			"recorded details/multi/zero inconsistent")
	var samples: Dictionary = GENUINE_CENSUS["samples"]
	if samples.size() != 9:
		problems.append("recorded samples are not 9")
	for tname in samples:
		if not by_type.has(tname):
			problems.append(
				"recorded sample %s not present" % tname)
	return problems
