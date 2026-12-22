extends RefCounted
## Art-image type surfaces owner (world/adventure art census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario art-image-types-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 16/0, tick delta 248):
## df.art_image_element_type has exactly 5 keys (CREATURE=0,
## PLANT=1, TREE=2, SHAPE=3, ITEM=4); df.art_image_property_type
## exactly 2 lowercase keys (transitive_verb=0,
## intransitive_verb=1); df.art_facet_type exactly 4 keys
## (OWN_RACE=0, FANCIFUL=1, GOOD=2, EVIL=3); df.improvement_type
## exactly 14 keys (ART_IMAGE=0 .. IMAGE_SET=13, dense). Of 14
## candidate record types probed, 12 exist with the field
## surfaces in RECORD_FIELDS below; improvement_art_imagest and
## improvement_illustrationst are ABSENT in genuine DFHack r8
## (the art improvement is reached through item.improvements,
## its sample fields [image, maker, masterpiece_event,
## mat_index, mat_type, quality, skill_rating, unk_1], with
## image an art_image_ref [civ_id, id, site_id, subid]).
## The genuine world held 1285 items and 1054 improvements of
## 11 distinct types (PAGES=313, ITEMSPECIFIC=272, WRITING=272,
## CLOTH=54, THREAD=54, SPIKES=25, ART_IMAGE=23, COVERED=15,
## BANDS=13, RINGS_HANGING=10, INSTRUMENT_PIECE=3; no
## ILLUSTRATION, SEWN_IMAGE or IMAGE_SET present). All 23 art
## improvements were quality=5, maker=-1, skill_rating=15, by
## item type WEAPON=13, TRAPCOMP=3, TOY=2 and BED/CHAIN/COFFIN/
## EARRING/INSTRUMENT=1 each; the sample was a dingo bone chain
## whose image ref read civ_id=84, id=0, site_id=-1, subid=98.
## Marble statue and steel chain controls staged at the first
## citizen survived the advance; art total 23->23 and distinct
## types 11->11 across it.
##
## Improvement-types census (genuine PASS 13/0, 7s advance,
## tick delta 817) read the same world from the improvement
## side: 1285 items, 674 improved items, 1054 improvements,
## 11 distinct types, cross-tabbed by item type (TOOL=544,
## BOOK=313, SHOES=48, WEAPON=48, GLOVES=25, ARMOR=15,
## PANTS=12, TRAPCOMP=9, BOX=8, HELM=8, INSTRUMENT=4, BED=3,
## CHAIN=3, CROWN=3, EARRING=3, TOY=3, COFFIN=2, DOOR=2,
## SCEPTER=1) with one sample per present type. The sample
## field surfaces are IMPROVEMENT_FIELDS below: a shared base
## (maker, masterpiece_event, mat_index, mat_type, quality,
## skill_rating, unk_1) plus image (ART_IMAGE), shape (BANDS,
## COVERED), cover_flags (COVERED), dye (THREAD), contents
## (PAGES, WRITING), count (PAGES), type (ITEMSPECIFIC),
## unk_2 (INSTRUMENT_PIECE). Sample items: dingo bone chain
## carried ART_IMAGE+BANDS+SPIKES, llama wool trousers
## CLOTH+THREAD, silver maces COVERED and RINGS_HANGING,
## sphalerite gex INSTRUMENT_PIECE, buzzard parchment scroll
## ITEMSPECIFIC+WRITING, a stibnite-bound codex PAGES with
## maker=723 (every other sample maker=-1). Marble boulder
## and steel bar controls survived; total 1054->1054 and
## distinct 11->11 across the advance. SEWN_IMAGE,
## ILLUSTRATION and IMAGE_SET were absent from the world, so
## their record fields are unmeasured and never invented.
##
## PARTIAL, named: OSDF stages improvement records through
## Simulation.add_item_improvement and censuses them over its
## live items, but it has no pre-existing world improvement
## population (genuine 1054), no decoration/encrusting job
## creates one, no art image is authored or composed (element
## and property records are validated surfaces only, embedded
## images stay references exactly as in the genuine fixture),
## and engraving art images are a separate census
## (engraving-art-images-census, still BLOCKED). The enum and
## record surfaces above are exact; the behaviour behind them
## is not simulated yet. Field values beyond the surfaces
## (shape/cover_flags/dye/contents/count/itemspecific type
## semantics) are staged integers only, not simulated.

# Genuine df.art_image_element_type, dense 0..4 in measured order.
const ELEMENT_TYPES: Array[String] = [
	"CREATURE", "PLANT", "TREE", "SHAPE", "ITEM",
]

# Genuine df.art_image_property_type, dense 0..1, lowercase as read.
const PROPERTY_TYPES: Array[String] = [
	"transitive_verb", "intransitive_verb",
]

# Genuine df.art_facet_type, dense 0..3 in measured order.
const FACET_TYPES: Array[String] = [
	"OWN_RACE", "FANCIFUL", "GOOD", "EVIL",
]

# Genuine df.improvement_type, dense 0..13 in measured order.
const IMPROVEMENT_TYPES: Array[String] = [
	"ART_IMAGE", "COVERED", "RINGS_HANGING", "BANDS", "SPIKES",
	"ITEMSPECIFIC", "THREAD", "CLOTH", "SEWN_IMAGE", "PAGES",
	"ILLUSTRATION", "INSTRUMENT_PIECE", "WRITING", "IMAGE_SET",
]

# Genuine record field surfaces, sorted as read back. The 2
# candidate types absent in genuine are listed separately and
# must never be invented here.
const RECORD_FIELDS := {
	"art_image": ["artist", "elements", "event", "id", "mat_index",
		"mat_type", "name", "properties", "quality", "ref", "site",
		"spec_ref_type", "subid", "unk_1", "year"],
	"art_image_chunk": ["id", "images"],
	"art_image_element": ["count"],
	"art_image_element_creaturest": ["caste", "count", "histfig", "race"],
	"art_image_element_plantst": ["count", "plant_id"],
	"art_image_element_treest": ["count", "plant_id"],
	"art_image_element_shapest": ["count", "shape_adj", "shape_id"],
	"art_image_element_itemst": ["count", "flags", "item_id",
		"item_subtype", "item_type", "mat_index", "mat_type"],
	"art_image_property": ["flags"],
	"art_image_property_transitive_verbst": ["flags", "object",
		"subject", "verb"],
	"art_image_property_intransitive_verbst": ["flags", "subject", "verb"],
	"art_image_ref": ["civ_id", "id", "site_id", "subid"],
}

const ABSENT_RECORD_TYPES: Array[String] = [
	"improvement_art_imagest", "improvement_illustrationst",
]

# Element type value -> its genuine subclass record name.
const ELEMENT_RECORDS := {
	0: "art_image_element_creaturest",
	1: "art_image_element_plantst",
	2: "art_image_element_treest",
	3: "art_image_element_shapest",
	4: "art_image_element_itemst",
}

# Property type value -> its genuine subclass record name.
const PROPERTY_RECORDS := {
	0: "art_image_property_transitive_verbst",
	1: "art_image_property_intransitive_verbst",
}

# Genuine art improvement sample fields (item.improvements entry
# of type ART_IMAGE). OSDF records add a "type" discriminator,
# which genuine exposes via getType(), not as a field.
const ART_IMPROVEMENT_FIELDS: Array[String] = [
	"image", "maker", "masterpiece_event", "mat_index", "mat_type",
	"quality", "skill_rating", "unk_1",
]

# Genuine per-type improvement sample fields (improvement-
# types-census), sorted as read back, for the 11 types present
# in the genuine world. ITEMSPECIFIC genuinely carries a field
# named "type"; OSDF's discriminator is also "type" (the
# improvement type value), so the itemspecific subtype is
# staged as "itemspecific_type" — named deviation, PARTIAL.
const IMPROVEMENT_FIELDS := {
	"ART_IMAGE": ["image", "maker", "masterpiece_event",
		"mat_index", "mat_type", "quality", "skill_rating",
		"unk_1"],
	"COVERED": ["cover_flags", "maker", "masterpiece_event",
		"mat_index", "mat_type", "quality", "shape",
		"skill_rating", "unk_1"],
	"RINGS_HANGING": ["maker", "masterpiece_event", "mat_index",
		"mat_type", "quality", "skill_rating", "unk_1"],
	"BANDS": ["maker", "masterpiece_event", "mat_index",
		"mat_type", "quality", "shape", "skill_rating", "unk_1"],
	"SPIKES": ["maker", "masterpiece_event", "mat_index",
		"mat_type", "quality", "skill_rating", "unk_1"],
	"ITEMSPECIFIC": ["maker", "masterpiece_event", "mat_index",
		"mat_type", "quality", "skill_rating", "type", "unk_1"],
	"THREAD": ["dye", "maker", "masterpiece_event", "mat_index",
		"mat_type", "quality", "skill_rating", "unk_1"],
	"CLOTH": ["maker", "masterpiece_event", "mat_index",
		"mat_type", "quality", "skill_rating", "unk_1"],
	"PAGES": ["contents", "count", "maker", "masterpiece_event",
		"mat_index", "mat_type", "quality", "skill_rating",
		"unk_1"],
	"INSTRUMENT_PIECE": ["maker", "masterpiece_event",
		"mat_index", "mat_type", "quality", "skill_rating",
		"unk_1", "unk_2"],
	"WRITING": ["contents", "maker", "masterpiece_event",
		"mat_index", "mat_type", "quality", "skill_rating",
		"unk_1"],
}

# In the genuine enum but absent from the genuine world: their
# record fields were not measured and must not be invented.
const ABSENT_IMPROVEMENT_TYPES: Array[String] = [
	"SEWN_IMAGE", "ILLUSTRATION", "IMAGE_SET",
]


static func _name_of(table: Array, value: int) -> String:
	if value < 0 or value >= table.size():
		return ""
	return str(table[value])


static func element_type_count() -> int:
	return ELEMENT_TYPES.size()


static func element_type_name(value: int) -> String:
	return _name_of(ELEMENT_TYPES, value)


static func element_type_value(type_name: String) -> int:
	return ELEMENT_TYPES.find(type_name)


static func property_type_count() -> int:
	return PROPERTY_TYPES.size()


static func property_type_name(value: int) -> String:
	return _name_of(PROPERTY_TYPES, value)


static func property_type_value(type_name: String) -> int:
	return PROPERTY_TYPES.find(type_name)


static func facet_type_count() -> int:
	return FACET_TYPES.size()


static func facet_type_name(value: int) -> String:
	return _name_of(FACET_TYPES, value)


static func facet_type_value(type_name: String) -> int:
	return FACET_TYPES.find(type_name)


static func improvement_type_count() -> int:
	return IMPROVEMENT_TYPES.size()


static func improvement_type_name(value: int) -> String:
	return _name_of(IMPROVEMENT_TYPES, value)


static func improvement_type_value(type_name: String) -> int:
	return IMPROVEMENT_TYPES.find(type_name)


static func is_improvement_type(value: int) -> bool:
	return improvement_type_name(value) != ""


## Measured genuine field surface for an improvement type, or
## [] for the 3 types absent from the genuine world (fields
## unmeasured) and for unknown types.
static func improvement_fields(value: int) -> Array:
	var type_name := improvement_type_name(value)
	if type_name == "" or not IMPROVEMENT_FIELDS.has(type_name):
		return []
	return (IMPROVEMENT_FIELDS[type_name] as Array).duplicate()


static func is_art_improvement(value: int) -> bool:
	return value == improvement_type_value("ART_IMAGE") \
		or value == improvement_type_value("ILLUSTRATION")


static func record_type_count() -> int:
	return RECORD_FIELDS.size()


static func record_fields(record_name: String) -> Array:
	return (RECORD_FIELDS.get(record_name, []) as Array).duplicate()


## A valid art_image_ref carries exactly the 4 genuine fields,
## all integers; civ_id/site_id may be -1 (genuine sample
## site_id=-1), id and subid may not be negative.
static func is_valid_image_ref(ref: Variant) -> bool:
	if not (ref is Dictionary):
		return false
	var keys: Array = (ref as Dictionary).keys()
	keys.sort()
	if keys != ["civ_id", "id", "site_id", "subid"]:
		return false
	for k in keys:
		if not (ref[k] is int):
			return false
	return int(ref["id"]) >= 0 and int(ref["subid"]) >= 0 \
		and int(ref["civ_id"]) >= -1 and int(ref["site_id"]) >= -1


## Build one element record of a genuine element type. Fields
## must be exactly the subclass surface minus the shared count,
## which is supplied separately and must be positive. Returns
## {} for an unknown type, a wrong field set or count < 1,
## staging nothing. Composition rules are not simulated.
static func make_element(element_type: int, count: int,
		fields: Dictionary) -> Dictionary:
	var record_name := str(ELEMENT_RECORDS.get(element_type, ""))
	if record_name == "" or count < 1:
		return {}
	var want: Array = record_fields(record_name)
	want.erase("count")
	var got: Array = fields.keys()
	got.sort()
	want.sort()
	if got != want:
		return {}
	var out: Dictionary = fields.duplicate(true)
	out["count"] = count
	out["element_type"] = element_type
	return out


## Build one property record of a genuine property type, fields
## exactly the subclass surface. Returns {} otherwise.
static func make_property(property_type: int,
		fields: Dictionary) -> Dictionary:
	var record_name := str(PROPERTY_RECORDS.get(property_type, ""))
	if record_name == "":
		return {}
	var want: Array = record_fields(record_name)
	var got: Array = fields.keys()
	got.sort()
	want.sort()
	if got != want:
		return {}
	var out: Dictionary = fields.duplicate(true)
	out["property_type"] = property_type
	return out


## Build one improvement record. Art improvements (ART_IMAGE /
## ILLUSTRATION) must carry a valid image ref and take the
## genuine sample field shape; quality is the classic 0..5
## scale, maker -1 (genuine samples) or a creature id the
## caller has checked, skill_rating >= 0. The other 10
## measured types take their IMPROVEMENT_FIELDS shape with
## integer opts only (unknown opt keys reject the record);
## ITEMSPECIFIC's genuine "type" field is staged as
## "itemspecific_type" beside the discriminator. SEWN_IMAGE
## and IMAGE_SET were absent genuine: they record only the
## discriminator, fields unmeasured and not invented.
## ILLUSTRATION likewise was absent; its art shape here is
## the ART_IMAGE shape assumed, not measured — PARTIAL.
## Returns {} for anything invalid, staging nothing.
static func make_improvement(improvement_type: int,
		opts: Dictionary = {}) -> Dictionary:
	if not is_improvement_type(improvement_type):
		return {}
	if not is_art_improvement(improvement_type):
		var fields := improvement_fields(improvement_type)
		if fields.is_empty():
			return {"type": improvement_type}
		for k in opts:
			var key := str(k)
			var allowed := fields.duplicate()
			allowed.erase("type")
			if fields.has("type"):
				allowed.append("itemspecific_type")
			if not allowed.has(key) or not (opts[k] is int):
				return {}
		var quality := int(opts.get("quality", 0))
		var skill_rating := int(opts.get("skill_rating", 0))
		var maker := int(opts.get("maker", -1))
		if quality < 0 or quality > 5 or skill_rating < 0 \
				or maker < -1:
			return {}
		var out := {"type": improvement_type}
		for f in fields:
			var key := "itemspecific_type" if f == "type" else str(f)
			out[key] = int(opts.get(key, -1 if key in [
				"maker", "masterpiece_event", "mat_index",
				"mat_type", "shape", "dye", "contents",
				"itemspecific_type"] else 0))
		return out
	if not is_valid_image_ref(opts.get("image")):
		return {}
	var quality := int(opts.get("quality", 0))
	var skill_rating := int(opts.get("skill_rating", 0))
	var maker := int(opts.get("maker", -1))
	if quality < 0 or quality > 5 or skill_rating < 0 or maker < -1:
		return {}
	return {
		"type": improvement_type,
		"image": (opts["image"] as Dictionary).duplicate(true),
		"maker": maker,
		"masterpiece_event": int(opts.get("masterpiece_event", -1)),
		"mat_index": int(opts.get("mat_index", -1)),
		"mat_type": int(opts.get("mat_type", -1)),
		"quality": quality,
		"skill_rating": skill_rating,
		"unk_1": int(opts.get("unk_1", 0)),
	}


## Census over live items in the genuine readback shape: items
## scanned, improved items, improvements by type name and by
## item kind, distinct types, and art improvements cross-tabbed
## by quality, item kind, maker and skill rating.
static func census(items: Array) -> Dictionary:
	var by_type: Dictionary = {}
	var by_item: Dictionary = {}
	var art_by_quality: Dictionary = {}
	var art_by_item: Dictionary = {}
	var art_maker: Dictionary = {}
	var art_skill: Dictionary = {}
	var improvements := 0
	var improved_items := 0
	var art_total := 0
	for it in items:
		if not (it is Dictionary):
			continue
		var item_improvements := 0
		for im in (it as Dictionary).get("improvements", []):
			if not (im is Dictionary):
				continue
			var t := int((im as Dictionary).get("type", -1))
			var type_name := improvement_type_name(t)
			if type_name == "":
				continue
			improvements += 1
			item_improvements += 1
			by_type[type_name] = int(by_type.get(type_name, 0)) + 1
			var item_kind := str((it as Dictionary).get("kind", ""))
			by_item[item_kind] = int(by_item.get(item_kind, 0)) + 1
			if is_art_improvement(t):
				art_total += 1
				var q := str(int((im as Dictionary).get("quality", 0)))
				art_by_quality[q] = int(art_by_quality.get(q, 0)) + 1
				var kind := str((it as Dictionary).get("kind", ""))
				art_by_item[kind] = int(art_by_item.get(kind, 0)) + 1
				var mk := "maker-set" \
					if int((im as Dictionary).get("maker", -1)) >= 0 \
					else "maker--1"
				art_maker[mk] = int(art_maker.get(mk, 0)) + 1
				var sr := str(int((im as Dictionary).get("skill_rating", 0)))
				art_skill[sr] = int(art_skill.get(sr, 0)) + 1
		if item_improvements > 0:
			improved_items += 1
	return {
		"items": items.size(),
		"improved_items": improved_items,
		"improvements": improvements,
		"by_type": by_type,
		"by_item": by_item,
		"distinct_types": by_type.size(),
		"art_total": art_total,
		"art_by_quality": art_by_quality,
		"art_by_item": art_by_item,
		"art_maker": art_maker,
		"art_skill": art_skill,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	var tables := {
		"element": [ELEMENT_TYPES, 5],
		"property": [PROPERTY_TYPES, 2],
		"facet": [FACET_TYPES, 4],
		"improvement": [IMPROVEMENT_TYPES, 14],
	}
	for label in tables:
		var table: Array = tables[label][0]
		var want := int(tables[label][1])
		if table.size() != want:
			errors.append("%s types %d want %d" % [label, table.size(), want])
		var seen := {}
		for type_name in table:
			if seen.has(type_name):
				errors.append("duplicate %s type %s" % [label, type_name])
			seen[type_name] = true
	if RECORD_FIELDS.size() != 12:
		errors.append("record types %d want 12" % RECORD_FIELDS.size())
	for absent in ABSENT_RECORD_TYPES:
		if RECORD_FIELDS.has(absent):
			errors.append("absent genuine type invented: " + absent)
	for value in ELEMENT_RECORDS:
		if element_type_name(int(value)) == "":
			errors.append("element record for unknown type %d" % int(value))
		if not RECORD_FIELDS.has(ELEMENT_RECORDS[value]):
			errors.append("element record missing: " + str(ELEMENT_RECORDS[value]))
	for value in PROPERTY_RECORDS:
		if property_type_name(int(value)) == "":
			errors.append("property record for unknown type %d" % int(value))
		if not RECORD_FIELDS.has(PROPERTY_RECORDS[value]):
			errors.append("property record missing: " + str(PROPERTY_RECORDS[value]))
	if IMPROVEMENT_FIELDS.size() != 11:
		errors.append("improvement field surfaces %d want 11"
			% IMPROVEMENT_FIELDS.size())
	if ABSENT_IMPROVEMENT_TYPES.size() != 3:
		errors.append("absent improvement types %d want 3"
			% ABSENT_IMPROVEMENT_TYPES.size())
	for type_name in IMPROVEMENT_TYPES:
		var measured: bool = IMPROVEMENT_FIELDS.has(type_name)
		var absent: bool = ABSENT_IMPROVEMENT_TYPES.has(type_name)
		if measured == absent:
			errors.append("improvement type %s measured=%s absent=%s"
				% [type_name, str(measured), str(absent)])
	for type_name in IMPROVEMENT_FIELDS:
		var fields: Array = IMPROVEMENT_FIELDS[type_name]
		var sorted_fields := fields.duplicate()
		sorted_fields.sort()
		if fields != sorted_fields:
			errors.append("improvement fields unsorted: " + str(type_name))
		for base in ["maker", "masterpiece_event", "mat_index",
				"mat_type", "quality", "skill_rating", "unk_1"]:
			if not fields.has(base):
				errors.append("improvement %s missing base %s"
					% [type_name, base])
	if IMPROVEMENT_FIELDS.get("ART_IMAGE", []) \
			!= ART_IMPROVEMENT_FIELDS:
		errors.append("ART_IMAGE fields differ from art sample")
	return errors
