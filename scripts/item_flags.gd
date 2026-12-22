extends RefCounted
## Item flag surfaces owner (industry item census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario item-flags-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 17/0, tick delta 164):
## item.flags carries exactly 32 named fields and 0 numeric
## bits; df.item_flags has exactly 32 keys, dense 0..31:
## on_ground=0, in_job=1, hostile=2, in_inventory=3, removed=4,
## in_building=5, container=6, dead_dwarf=7, rotten=8,
## spider_web=9, construction=10, encased=11, unk12=12,
## murder=13, foreign=14, trader=15, owned=16,
## garbage_collect=17, artifact=18, forbid=19,
## already_uncategorized=20, dump=21, on_fire=22, melt=23,
## hidden=24, in_chest=25, use_recorded=26, artifact_mood=27,
## temps_computed=28, weight_computed=29, unk30=30,
## from_worldgen=31. item.flags2 is present with exactly 4
## named fields (grown, has_rider, unk1, unk_book) plus 28
## numeric bits; the genuine scene probed that surface only and
## recorded no flags2 true counts. The only flag-named fields
## on the item record are flags and flags2 themselves. The base
## fort held 1285 items across 35 types; 13 of 32 flags were
## set somewhere: artifact=629, on_ground=473, foreign=450,
## trader=272, spider_web=270, in_inventory=124, forbid=75,
## owned=70, artifact_mood=43, container=22, rotten=13,
## in_job=4, in_building=1. Samples: SLAB id=0 "cassiterite
## slab" [artifact, artifact_mood], TOOL id=9 "buzzard
## parchment scroll" [artifact, foreign, trader]. Granite
## boulder and steel bars controls staged at the first citizen;
## the bar was forbidden (true flags [forbid, on_ground]), the
## boulder not, both unchanged across the advance; items
## 1285->1287, citizens 7->7.
##
## PARTIAL, named: OSDF items now carry flags and flags2
## records in exactly this shape from spawn_item (on_ground for
## a placed item, artifact when the existing artifact extra is
## set), pickup/drop move on_ground/in_inventory, the existing
## set_item_forbidden writes flags.forbid alongside its legacy
## key, set_item_flag/set_item_flag2 write named flags on live
## items, and item_flag_census cross-tabs live items by kind x
## flag with per-flag true counts. No behaviour behind the
## other flags is simulated yet: nothing sets hostile, removed,
## in_building, container, dead_dwarf, rotten, spider_web,
## construction, encased, murder, foreign, trader, owned,
## garbage_collect, dump, on_fire, melt, hidden, in_chest,
## use_recorded, artifact_mood, temps_computed,
## weight_computed or from_worldgen from play (no trade/foreign
## provenance, ownership assignment, rot/fire/melt/hidden
## transitions, container contents or worldgen item population
## at genuine scale), in_job is not driven by job reservation,
## and the 28 unnamed flags2 numeric bits carry no values. The
## flag surfaces above are exact; the behaviour behind them is
## not simulated yet.

# Genuine df.item_flags, dense: name -> measured bit.
const FLAGS := {
	"on_ground": 0, "in_job": 1, "hostile": 2,
	"in_inventory": 3, "removed": 4, "in_building": 5,
	"container": 6, "dead_dwarf": 7, "rotten": 8,
	"spider_web": 9, "construction": 10, "encased": 11,
	"unk12": 12, "murder": 13, "foreign": 14, "trader": 15,
	"owned": 16, "garbage_collect": 17, "artifact": 18,
	"forbid": 19, "already_uncategorized": 20, "dump": 21,
	"on_fire": 22, "melt": 23, "hidden": 24, "in_chest": 25,
	"use_recorded": 26, "artifact_mood": 27,
	"temps_computed": 28, "weight_computed": 29, "unk30": 30,
	"from_worldgen": 31,
}

# Genuine item.flags numeric bits beside the 32 named fields.
const NUMERIC_BITS := 0

# Genuine item.flags2 named fields, in the measured order.
# No bit indices were recorded for these, so none are claimed.
const FLAGS2 := ["grown", "has_rider", "unk1", "unk_book"]

# Genuine item.flags2 numeric bits beside the 4 named fields.
const FLAGS2_NUMERIC_BITS := 28


static func flag_count() -> int:
	return FLAGS.size()


static func flag_bit(flag_name: String) -> int:
	return int(FLAGS.get(flag_name, -1))


static func flag_name(bit: int) -> String:
	for n in FLAGS:
		if int(FLAGS[n]) == bit:
			return str(n)
	return ""


static func flag_names() -> Array:
	var out: Array = FLAGS.keys()
	out.sort()
	return out


static func flags2_names() -> Array:
	var out: Array = FLAGS2.duplicate()
	out.sort()
	return out


## A flags record in the genuine shape: all 32 named fields,
## on_ground=true for a placed item unless overridden.
## Returns {} when an override names an unknown flag, so a
## bad staging stages nothing instead of half a record.
static func make_flags(overrides: Dictionary = {}) -> Dictionary:
	for n in overrides:
		if not FLAGS.has(str(n)):
			return {}
	var out := {}
	for n in FLAGS:
		out[str(n)] = bool(overrides.get(str(n),
			str(n) == "on_ground"))
	return out


## A flags2 record in the genuine shape: all 4 named fields,
## all false unless overridden. {} on an unknown override.
static func make_flags2(overrides: Dictionary = {}) -> Dictionary:
	for n in overrides:
		if not FLAGS2.has(str(n)):
			return {}
	var out := {}
	for n in FLAGS2:
		out[str(n)] = bool(overrides.get(str(n), false))
	return out


static func is_valid_flags(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	return fields == flag_names()


static func is_valid_flags2(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	return fields == flags2_names()


static func true_flags(record: Dictionary) -> Array:
	var out: Array = []
	for n in flag_names():
		if bool(record.get(str(n), false)):
			out.append(str(n))
	return out


static func true_flags2(record: Dictionary) -> Array:
	var out: Array = []
	for n in flags2_names():
		if bool(record.get(str(n), false)):
			out.append(str(n))
	return out


## Live census over OSDF item records in the genuine readback
## shape: total, distinct kinds, by-kind, per-flag true
## counts, flag x kind cross-tab, nonzero flag count, flags2
## true counts. Items staged before this owner existed (old
## saves) have no flags record; they census with every flag
## false and are counted in missing_flags so the gap is
## visible rather than silently repaired.
static func census(items: Array) -> Dictionary:
	var by_kind := {}
	var true_counts := {}
	var flag_by_kind := {}
	for n in FLAGS:
		true_counts[str(n)] = 0
		flag_by_kind[str(n)] = {}
	var flags2_counts := {}
	for n in FLAGS2:
		flags2_counts[str(n)] = 0
	var missing := 0
	for it in items:
		var kind := str(it.get("kind", ""))
		by_kind[kind] = int(by_kind.get(kind, 0)) + 1
		var record2: Variant = it.get("flags2")
		if is_valid_flags2(record2):
			for n in FLAGS2:
				if bool((record2 as Dictionary).get(str(n), false)):
					flags2_counts[str(n)] = \
						int(flags2_counts[str(n)]) + 1
		var record: Variant = it.get("flags")
		if not is_valid_flags(record):
			missing += 1
			continue
		for n in FLAGS:
			if bool((record as Dictionary).get(str(n), false)):
				true_counts[str(n)] = int(true_counts[str(n)]) + 1
				var cross: Dictionary = flag_by_kind[str(n)]
				cross[kind] = int(cross.get(kind, 0)) + 1
	var nonzero := 0
	for n in true_counts:
		if int(true_counts[n]) > 0:
			nonzero += 1
	return {
		"total": items.size(),
		"distinct_kinds": by_kind.size(),
		"by_kind": by_kind,
		"true_counts": true_counts,
		"flag_by_kind": flag_by_kind,
		"nonzero_flags": nonzero,
		"flags2_true_counts": flags2_counts,
		"missing_flags": missing,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if FLAGS.size() != 32:
		errors.append("flags %d want 32" % FLAGS.size())
	var bits := {}
	for n in FLAGS:
		var bit := int(FLAGS[n])
		if bits.has(bit):
			errors.append("duplicate flag bit %d" % bit)
		bits[bit] = true
	for bit in range(32):
		if not bits.has(bit):
			errors.append("flag bit %d missing, surface is dense"
				% bit)
	if NUMERIC_BITS != 0:
		errors.append("numeric bits %d want 0" % NUMERIC_BITS)
	if FLAGS2.size() != 4:
		errors.append("flags2 %d want 4" % FLAGS2.size())
	if FLAGS2_NUMERIC_BITS != 28:
		errors.append("flags2 numeric bits %d want 28"
			% FLAGS2_NUMERIC_BITS)
	return errors
