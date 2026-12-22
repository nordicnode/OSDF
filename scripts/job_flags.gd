extends RefCounted
## Job flag surface owner (trade/society job census).
##
## Genuine 0.47.05 values measured live via the DFHack staged
## scenario job-flags-census (2026-12-21, base save
## region2-00125-04-01, 7 citizens, PASS 13/0, advance 7s,
## tick delta 330): job.flags carries exactly 14 named fields
## plus 15 numeric bits; df.job_flags has exactly 14 keys with
## gaps: repeat=0, suspend=1, working=2, fetching=3, special=4,
## bringing=5, item_lost=6, noise=7, by_manager=9, store_item=10,
## quality=11, specific_dropoff=14, on_break=16, do_now=18
## (bits 8, 12, 13, 15 and 17 carry no named field). The only
## flag-named field on the job record is flags itself. The base
## fort held 5 world jobs across 2 types (Drink2=4, Fish=1);
## exactly 1 of 14 flags was set anywhere: special=5 (all 5
## jobs), every other named flag 0. Samples: Drink2 ids
## 81/83/85/86 at 97,95,175 with items=1, Fish id=84 at
## 163,123,175 with items=0, all true_flags=[special].
## Citizens with a current job 5/7 (4x Drink2, 1x Fish, all
## [special]; 2 idle). df.job_type keys=241. Granite boulder
## and steel bars controls staged at the first citizen, both
## survived; jobs 5->2 across the advance (3 Drink2 jobs
## completed), flag_fields=14, citizens=7.
##
## PARTIAL, named: OSDF jobs now carry a flags record in
## exactly this shape from queue_job/_ensure_job (repeat and
## suspend synced with the pre-existing repeat/suspended keys,
## by_manager when source is manager), set_job_flag writes
## named flags on live jobs, and job_flag_census cross-tabs
## active jobs by type x flag with per-flag true counts. No
## behaviour behind most flags is simulated yet: nothing sets
## working, fetching, special, bringing, item_lost, noise,
## store_item, quality, specific_dropoff, on_break or do_now
## from play (no needs-driven Drink/Fish job generation, item
## fetching/bringing phases, manager order validation stamping
## by_manager on queued jobs, break/do-now scheduling), the
## 241-key df.job_type enum is not reproduced (OSDF job types
## are strings), and the 15 unnamed numeric bits carry no
## values. The flag surface above is exact; the behaviour
## behind it is not simulated yet.

# Genuine df.job_flags, gapped: name -> measured bit.
const FLAGS := {
	"repeat": 0, "suspend": 1, "working": 2, "fetching": 3,
	"special": 4, "bringing": 5, "item_lost": 6, "noise": 7,
	"by_manager": 9, "store_item": 10, "quality": 11,
	"specific_dropoff": 14, "on_break": 16, "do_now": 18,
}

# Genuine job.flags numeric bits beside the 14 named fields.
const NUMERIC_BITS := 15

# Genuine df.job_type key count, recorded only: OSDF job
# types are strings, this enum is not reproduced — PARTIAL.
const JOB_TYPE_KEYS := 241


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


## A flags record in the genuine shape: all 14 named fields,
## all false unless overridden. Returns {} when an override
## names an unknown flag, so a bad staging stages nothing
## instead of half a record.
static func make_flags(overrides: Dictionary = {}) -> Dictionary:
	for n in overrides:
		if not FLAGS.has(str(n)):
			return {}
	var out := {}
	for n in FLAGS:
		out[str(n)] = bool(overrides.get(str(n), false))
	return out


static func is_valid_flags(record: Variant) -> bool:
	if not (record is Dictionary):
		return false
	var fields: Array = (record as Dictionary).keys()
	fields.sort()
	return fields == flag_names()


static func true_flags(record: Dictionary) -> Array:
	var out: Array = []
	for n in flag_names():
		if bool(record.get(str(n), false)):
			out.append(str(n))
	return out


## Live census over OSDF job records in the genuine readback
## shape: total, distinct types, by-type, per-flag true
## counts, flag x type cross-tab, nonzero flag count. Jobs
## staged before this owner existed (old saves) have no flags
## record; they census with every flag false and are counted
## in missing_flags so the gap is visible rather than
## silently repaired.
static func census(jobs: Array) -> Dictionary:
	var by_type := {}
	var true_counts := {}
	var flag_by_type := {}
	for n in FLAGS:
		true_counts[str(n)] = 0
		flag_by_type[str(n)] = {}
	var missing := 0
	for j in jobs:
		var jtype := str(j.get("type", ""))
		by_type[jtype] = int(by_type.get(jtype, 0)) + 1
		var record: Variant = j.get("flags")
		if not is_valid_flags(record):
			missing += 1
			continue
		for n in FLAGS:
			if bool((record as Dictionary).get(str(n), false)):
				true_counts[str(n)] = int(true_counts[str(n)]) + 1
				var cross: Dictionary = flag_by_type[str(n)]
				cross[jtype] = int(cross.get(jtype, 0)) + 1
	var nonzero := 0
	for n in true_counts:
		if int(true_counts[n]) > 0:
			nonzero += 1
	return {
		"total": jobs.size(),
		"distinct_types": by_type.size(),
		"by_type": by_type,
		"true_counts": true_counts,
		"flag_by_type": flag_by_type,
		"nonzero_flags": nonzero,
		"missing_flags": missing,
	}


static func validate() -> Array[String]:
	var errors: Array[String] = []
	if FLAGS.size() != 14:
		errors.append("flags %d want 14" % FLAGS.size())
	var want_bits := [0, 1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 14, 16, 18]
	var bits := {}
	for n in FLAGS:
		var bit := int(FLAGS[n])
		if bits.has(bit):
			errors.append("duplicate flag bit %d" % bit)
		bits[bit] = true
	for bit in want_bits:
		if not bits.has(bit):
			errors.append("flag bit %d missing" % bit)
	for bit in [8, 12, 13, 15, 17]:
		if bits.has(bit):
			errors.append("flag bit %d named, genuine gap" % bit)
	if NUMERIC_BITS != 15:
		errors.append("numeric bits %d want 15" % NUMERIC_BITS)
	if JOB_TYPE_KEYS != 241:
		errors.append("job_type keys %d want 241" % JOB_TYPE_KEYS)
	return errors
