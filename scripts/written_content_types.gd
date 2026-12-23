extends RefCounted
## Written-content type/style surface and store owner
## (library / legends written works).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario written-content-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 13/0, advance 8s,
## tick delta 909): df.written_content_type has exactly 26
## keys, dense 0..25 in the order tabled below (Manual=0 ..
## Atlas=25), and df.written_content_style has exactly 18
## keys, dense 0..17 (Meandering=0 .. Ranting=17). The base
## world held 3021 written contents across 13 distinct types
## and 807 distinct authors, 809 with refs, 2089 with styles,
## max page span 340; per-type and per-style counts and the
## 13 absent types are recorded below. One sample per present
## type was read back (e.g. Autobiography id=427 pages 1-340,
## Dictionary id=2367 pages -1--1, MusicalComposition id=0).
## A record's field surface was exactly the 14 fields tabled
## below, and a ref's field surface was exactly [entity_id].
## Granite boulder (id 1378) and steel bars (id 1379) controls
## at the first citizen both survived the advance, and total
## and distinct counts stayed 3021->3021 and 13->13.
##
## PARTIAL, named: OSDF now holds the exact 26-key type table,
## the exact 18-key style table, the 14-field record shape,
## a live written-content store on Simulation
## (record_written_content / written_content_census, persisted
## in saves) and a census in the genuine readback shape. No
## worldgen/history generator produces the genuine 3021-record
## population yet (the recorded census below is labelled
## recorded only and is never presented as OSDF's own count),
## no scholar/library writing, copying or reading chain
## creates or consumes records yet, book/codex/scroll/quire
## items still carry no written-content id, and title/text
## generation quality is not modelled. Fresh-record defaults
## were not measured by the genuine scene, so author_roll,
## poetic_form, style_strength, unk1 and unk2 carry interim
## -1/empty/0 values; page spans accept the 2 measured shapes
## only (-1--1, or 1<=page_start<=page_end). The type/style
## surface above is exact; the writing behaviour behind it
## is not.

# Genuine df.written_content_type, dense 0..25 in measured
# order.
const CONTENT_TYPES: Array[String] = [
	"Manual", "Guide", "Chronicle", "ShortStory", "Novel",
	"Biography", "Autobiography", "Poem", "Play", "Letter",
	"Essay", "Dialog", "MusicalComposition", "Choreography",
	"ComparativeBiography", "BiographicalDictionary",
	"Genealogy", "Encyclopedia", "CulturalHistory",
	"CulturalComparison", "AlternateHistory",
	"TreatiseOnTechnologicalEvolution", "Dictionary",
	"StarChart", "StarCatalogue", "Atlas",
]

# Genuine df.written_content_style, dense 0..17 in measured
# order.
const CONTENT_STYLES: Array[String] = [
	"Meandering", "Cheerful", "Depressing", "Rigid",
	"Serious", "Disjointed", "Ornate", "Forceful",
	"Humorous", "Immature", "SelfIndulgent", "Touching",
	"Compassionate", "Vicious", "Concise", "Scornful",
	"Witty", "Ranting",
]

# Genuine written_content field surface, sorted as read back
# (14), and the ref field surface (1).
const FIELD_SURFACE: Array[String] = [
	"author", "author_roll", "id", "page_end", "page_start",
	"poetic_form", "ref_aux", "refs", "style_strength",
	"styles", "title", "type", "unk1", "unk2",
]
const REF_FIELD_SURFACE: Array[String] = ["entity_id"]

# Recorded genuine census, labelled recorded only: OSDF
# censuses only the written contents it actually holds, and
# never presents these counts as its own.
const GENUINE_CENSUS := {
	"citizens": 7,
	"type_keys": 26,
	"style_keys": 18,
	"total": 3021,
	"distinct_types": 13,
	"distinct_authors": 807,
	"with_refs": 809,
	"with_styles": 2089,
	"max_pages": 340,
	"tick_delta": 909,
	"by_type": {
		"Autobiography": 2, "Choreography": 48,
		"Chronicle": 3, "Dictionary": 1, "Essay": 145,
		"Guide": 93, "Letter": 5, "Manual": 322,
		"MusicalComposition": 649, "Novel": 2,
		"Poem": 1743, "ShortStory": 5, "StarChart": 3,
	},
	"absent_types": [
		"Biography", "Play", "Dialog",
		"ComparativeBiography", "BiographicalDictionary",
		"Genealogy", "Encyclopedia", "CulturalHistory",
		"CulturalComparison", "AlternateHistory",
		"TreatiseOnTechnologicalEvolution",
		"StarCatalogue", "Atlas",
	],
	"style_occurrences": {
		"Cheerful": 169, "Compassionate": 109,
		"Concise": 14, "Depressing": 166,
		"Disjointed": 155, "Forceful": 162,
		"Humorous": 14, "Immature": 2,
		"Meandering": 169, "Ornate": 276, "Ranting": 40,
		"Rigid": 72, "Scornful": 13, "SelfIndulgent": 416,
		"Serious": 473, "Touching": 130, "Vicious": 394,
		"Witty": 19,
	},
	"controls": ["granite", "steel bars"],
}


static func content_type_count() -> int:
	return CONTENT_TYPES.size()


static func content_type_name(value: int) -> String:
	if value < 0 or value >= CONTENT_TYPES.size():
		return ""
	return CONTENT_TYPES[value]


## Genuine name -> measured written_content_type value;
## -1 for anything else.
static func content_type_value(type_name: String) -> int:
	return CONTENT_TYPES.find(type_name)


static func is_content_type(value: int) -> bool:
	return value >= 0 and value < CONTENT_TYPES.size()


static func content_style_count() -> int:
	return CONTENT_STYLES.size()


static func content_style_name(value: int) -> String:
	if value < 0 or value >= CONTENT_STYLES.size():
		return ""
	return CONTENT_STYLES[value]


## Genuine name -> measured written_content_style value;
## -1 for anything else.
static func content_style_value(style_name: String) -> int:
	return CONTENT_STYLES.find(style_name)


static func is_content_style(value: int) -> bool:
	return value >= 0 and value < CONTENT_STYLES.size()


## The 2 page-span shapes the genuine samples showed:
## -1--1 (Dictionary/Essay samples) or a 1-based span.
static func is_valid_page_span(page_start: int,
		page_end: int) -> bool:
	if page_start == -1 and page_end == -1:
		return true
	return page_start >= 1 and page_end >= page_start


## One record in the genuine 14-field shape. Returns {}
## (staging nothing) for a type/style outside the measured
## tables or a page span outside the 2 measured shapes.
## author is a historical-figure id as genuine reads it;
## refs are entity ids, held in the genuine 1-field ref
## shape. author_roll/poetic_form/style_strength/unk1/unk2
## defaults are interim (named in the header).
static func make_record(record_id: int, type_value: int,
		title: String, author: int, page_start: int,
		page_end: int, styles: Array = [],
		ref_entity_ids: Array = []) -> Dictionary:
	if record_id < 0 or not is_content_type(type_value):
		return {}
	if not is_valid_page_span(page_start, page_end):
		return {}
	var style_values: Array = []
	for style_v in styles:
		var style_value := int(style_v) \
			if style_v is int or style_v is float \
			else content_style_value(str(style_v))
		if not is_content_style(style_value):
			return {}
		style_values.append(style_value)
	var refs: Array = []
	for entity_v in ref_entity_ids:
		refs.append({"entity_id": int(entity_v)})
	return {
		"id": record_id,
		"type": type_value,
		"title": title,
		"author": author,
		"author_roll": -1,
		"page_start": page_start,
		"page_end": page_end,
		"poetic_form": -1,
		"refs": refs,
		"ref_aux": [],
		"styles": style_values,
		"style_strength": [],
		"unk1": 0,
		"unk2": 0,
	}


## A held record is valid when it carries exactly the
## 14 genuine fields, a measured type, measured styles,
## 1-field refs and a measured page-span shape.
static func is_valid_record(rec: Variant) -> bool:
	if not rec is Dictionary:
		return false
	var keys: Array = (rec as Dictionary).keys()
	keys.sort()
	if keys != Array(FIELD_SURFACE):
		return false
	if int(rec.get("id", -1)) < 0:
		return false
	if not is_content_type(int(rec.get("type", -1))):
		return false
	if not is_valid_page_span(int(rec.get("page_start", 0)),
			int(rec.get("page_end", 0))):
		return false
	if not rec.get("styles") is Array \
			or not rec.get("refs") is Array:
		return false
	for style_v in rec["styles"]:
		if not is_content_style(int(style_v)):
			return false
	for ref_v in rec["refs"]:
		if not ref_v is Dictionary:
			return false
		var ref_keys: Array = (ref_v as Dictionary).keys()
		ref_keys.sort()
		if ref_keys != Array(REF_FIELD_SURFACE):
			return false
	return true


## Live census in the genuine readback shape: total,
## distinct types present, by-type counts, absent types,
## distinct authors, records with refs/styles, max page
## span, style occurrence counts and one sample per type
## present. Records that fail validation count as bad,
## never silently folded into a genuine type.
static func census(records: Array) -> Dictionary:
	var by_type: Dictionary = {}
	var samples: Dictionary = {}
	var authors: Dictionary = {}
	var style_by: Dictionary = {}
	var bad := 0
	var with_refs := 0
	var with_styles := 0
	var max_pages := 0
	for rec_v in records:
		if not is_valid_record(rec_v):
			bad += 1
			continue
		var rec: Dictionary = rec_v
		var type_name := content_type_name(int(rec["type"]))
		by_type[type_name] = int(by_type.get(type_name, 0)) + 1
		if not samples.has(type_name):
			samples[type_name] = \
				"%s id=%d title=\"%s\" author_hf=%d pages=%d-%d refs=%d styles=%d" % [
					type_name, int(rec["id"]),
					str(rec["title"]), int(rec["author"]),
					int(rec["page_start"]),
					int(rec["page_end"]),
					(rec["refs"] as Array).size(),
					(rec["styles"] as Array).size()]
		authors[int(rec["author"])] = true
		if not (rec["refs"] as Array).is_empty():
			with_refs += 1
		if not (rec["styles"] as Array).is_empty():
			with_styles += 1
		for style_v in rec["styles"]:
			var style_name := content_style_name(int(style_v))
			style_by[style_name] = \
				int(style_by.get(style_name, 0)) + 1
		var span := int(rec["page_end"]) \
			- int(rec["page_start"]) + 1
		if int(rec["page_start"]) >= 1:
			max_pages = maxi(max_pages, span)
	var absent: Array[String] = []
	for type_name in CONTENT_TYPES:
		if not by_type.has(type_name):
			absent.append(type_name)
	return {
		"total": records.size(),
		"bad": bad,
		"distinct_types": by_type.size(),
		"by_type": by_type,
		"absent_types": absent,
		"distinct_authors": authors.size(),
		"with_refs": with_refs,
		"with_styles": with_styles,
		"max_pages": max_pages,
		"style_occurrences": style_by,
		"samples": samples,
	}


## Owner tables self-consistent and the recorded genuine
## census internally consistent (26 dense types, 18 dense
## styles, fresh record has exactly the 14 genuine fields,
## recorded by-type counts sum to 3021 across 13 present
## types with 13 absent, recorded style occurrences cover
## all 18 styles). Empty array = valid.
static func validate() -> Array[String]:
	var problems: Array[String] = []
	if CONTENT_TYPES.size() != 26:
		problems.append("written_content_type table is not 26 keys")
	for i in CONTENT_TYPES.size():
		if content_type_value(CONTENT_TYPES[i]) != i:
			problems.append(
				"written content type %s is not dense at %d"
				% [CONTENT_TYPES[i], i])
	if CONTENT_STYLES.size() != 18:
		problems.append("written_content_style table is not 18 keys")
	for i in CONTENT_STYLES.size():
		if content_style_value(CONTENT_STYLES[i]) != i:
			problems.append(
				"written content style %s is not dense at %d"
				% [CONTENT_STYLES[i], i])
	if FIELD_SURFACE.size() != 14:
		problems.append("field surface is not 14 fields")
	var fresh := make_record(0, 0, "", -1, -1, -1)
	var keys: Array = fresh.keys()
	keys.sort()
	if keys != Array(FIELD_SURFACE) or not is_valid_record(fresh):
		problems.append("fresh record is not the 14-field shape")
	var by_type: Dictionary = GENUINE_CENSUS["by_type"]
	var recorded_total := 0
	for type_name in by_type:
		recorded_total += int(by_type[type_name])
		if content_type_value(str(type_name)) < 0:
			problems.append(
				"recorded type %s not in table" % type_name)
	if recorded_total != int(GENUINE_CENSUS["total"]):
		problems.append("recorded by-type counts do not sum to 3021")
	if by_type.size() != int(GENUINE_CENSUS["distinct_types"]):
		problems.append("recorded distinct types are not 13")
	var absent: Array = GENUINE_CENSUS["absent_types"]
	if absent.size() != 13 \
			or by_type.size() + absent.size() != 26:
		problems.append("recorded present + absent types are not 26")
	for type_name in absent:
		if by_type.has(type_name) \
				or content_type_value(str(type_name)) < 0:
			problems.append(
				"recorded absent type %s inconsistent" % type_name)
	var style_occ: Dictionary = \
		GENUINE_CENSUS["style_occurrences"]
	if style_occ.size() != 18:
		problems.append("recorded style occurrences are not 18 styles")
	for style_name in style_occ:
		if content_style_value(str(style_name)) < 0:
			problems.append(
				"recorded style %s not in table" % style_name)
	return problems
