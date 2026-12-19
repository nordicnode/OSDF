class_name TileFieldConcurrency
extends RefCounted

## Prompt 2.11 sole owner: tile-field concurrent writers,
## commit order, read snapshot and lost-update exclusion
## per field. Host Prompt 2 cited by label only, restated
## none; neighbours 2.6 and 14.40 cited, not re-audited;
## concurrency template Prompt 70.31 cited, never
## redefined; registers 140.19/444.16 cited by label
## only. Every row is candidate, interim, project-chosen
## and non-classic while VERIFY-39.16-2-11-concurrency
## is open; template 70.31 not landed, PARTIAL.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no concurrency, snapshot, commit
## order, last-writer, lost-update, tick-order,
## processing-order or atomicity rule in announcements,
## d_init, init, interface or world_gen text, so no
## classic tick order, claim winner, snapshot basis,
## atomicity or queue-timing rule is claimed.

const VERIFY_ID := "VERIFY-39.16-2-11-concurrency"
const TEMPLATE := "70.31"
const HOST := "2"
const REGISTERS := "140.19/444.16"
const LABEL := "candidate interim project-chosen non-classic"
const CHAIN_BOUND := 8

# Every tile field in the Prompt 2.1 registry, in
# registry order. No field inherits another's rule.
const FIELDS: Array[String] = [
	"shape", "material", "flora", "designation",
	"fluid_type", "fluid_depth", "temperature",
	"biome_id", "region_id", "tile_flags",
	"traffic_cost", "smoothing", "stockpile",
	"tile_engravings", "tile_contaminants",
	"tile_vapors", "designation_priority",
	"tile_items", "tile_creatures", "tile_buildings"]

# Writer systems that can write a tile field in one
# tick, with processing-order key parts (phase, then
# subsystem, then canonical writer id citing Prompt
# 14.5) and the read basis each writer is rowed to.
const WRITERS := {
	"player_designation": {"phase": 10, "subsystem": 1,
		"read_basis": "live at input phase"},
	"creature_movement": {"phase": 20, "subsystem": 1,
		"read_basis": "named phase movement"},
	"digging": {"phase": 30, "subsystem": 1,
		"read_basis": "tick-start snapshot"},
	"construction": {"phase": 30, "subsystem": 2,
		"read_basis": "tick-start snapshot"},
	"collapse": {"phase": 40, "subsystem": 1,
		"read_basis": "named phase structural"},
	"fluid_flow": {"phase": 50, "subsystem": 1,
		"read_basis": "tick-start snapshot"},
	"temperature_sim": {"phase": 60, "subsystem": 1,
		"read_basis": "named phase temperature"},
	"vegetation_weather": {"phase": 70, "subsystem": 1,
		"read_basis": "tick-start snapshot"}}

# Lost-update rule per field, in words: merge combines
# every concurrent update, sum adds every concurrent
# delta under the printed cap, last-wins names the
# winning writer by processing-order key and reports
# every loser, single-writer states no competing claim,
# no-tick-writer states the field is never written in
# a tick. Caps are interim and printed per field.
const RULES := {
	"shape": {"rule": "last-wins", "cap": -1},
	"material": {"rule": "last-wins", "cap": -1},
	"flora": {"rule": "last-wins", "cap": -1},
	"designation": {"rule": "merge", "cap": -1},
	"fluid_type": {"rule": "last-wins", "cap": -1},
	"fluid_depth": {"rule": "sum", "cap": 7},
	"temperature": {"rule": "sum", "cap": 60000},
	"biome_id": {"rule": "no-tick-writer", "cap": -1},
	"region_id": {"rule": "no-tick-writer", "cap": -1},
	"tile_flags": {"rule": "merge", "cap": -1},
	"traffic_cost": {"rule": "single-writer", "cap": -1},
	"smoothing": {"rule": "last-wins", "cap": -1},
	"stockpile": {"rule": "single-writer", "cap": -1},
	"tile_engravings": {"rule": "single-writer",
		"cap": -1},
	"tile_contaminants": {"rule": "sum", "cap": 100000},
	"tile_vapors": {"rule": "sum", "cap": 1000},
	"designation_priority": {"rule": "single-writer",
		"cap": -1},
	"tile_items": {"rule": "merge", "cap": -1},
	"tile_creatures": {"rule": "merge", "cap": -1},
	"tile_buildings": {"rule": "last-wins", "cap": -1}}

# Writers that can lawfully write each field in one
# tick. Every other field x writer pair prints as
# impossible with a reason; nothing is inherited by
# analogy from a neighbouring field.
const LAWFUL := {
	"shape": ["digging", "construction", "collapse"],
	"material": ["digging", "construction", "collapse"],
	"flora": ["digging", "construction", "collapse",
		"vegetation_weather"],
	"designation": ["player_designation", "digging",
		"construction"],
	"fluid_type": ["digging", "fluid_flow",
		"temperature_sim"],
	"fluid_depth": ["digging", "collapse", "fluid_flow",
		"temperature_sim"],
	"temperature": ["fluid_flow", "temperature_sim",
		"vegetation_weather"],
	"biome_id": [],
	"region_id": [],
	"tile_flags": ["digging", "construction", "collapse"],
	"traffic_cost": ["player_designation"],
	"smoothing": ["digging", "collapse"],
	"stockpile": ["player_designation"],
	"tile_engravings": ["digging"],
	"tile_contaminants": ["creature_movement",
		"fluid_flow", "temperature_sim"],
	"tile_vapors": ["fluid_flow", "temperature_sim"],
	"designation_priority": ["player_designation"],
	"tile_items": ["creature_movement", "collapse",
		"fluid_flow"],
	"tile_creatures": ["creature_movement", "collapse"],
	"tile_buildings": ["construction", "collapse"]}

# Reader systems that can read each field before
# commit. Every such reader is rowed to the tick-start
# snapshot; the committed value is visible only after
# the indivisible commit, never half-committed.
const READERS := {
	"shape": ["renderer", "pathfinding", "look", "jobs"],
	"material": ["renderer", "look", "jobs"],
	"flora": ["renderer", "look", "jobs"],
	"designation": ["renderer", "jobs", "look"],
	"fluid_type": ["renderer", "look", "fluid_sim"],
	"fluid_depth": ["renderer", "pathfinding", "look",
		"fluid_sim"],
	"temperature": ["look", "temperature_sim",
		"fluid_sim"],
	"biome_id": ["renderer", "look"],
	"region_id": ["look"],
	"tile_flags": ["renderer", "pathfinding", "look"],
	"traffic_cost": ["pathfinding", "look"],
	"smoothing": ["renderer", "look"],
	"stockpile": ["renderer", "jobs", "look"],
	"tile_engravings": ["look"],
	"tile_contaminants": ["renderer", "look"],
	"tile_vapors": ["renderer", "look"],
	"designation_priority": ["jobs", "look"],
	"tile_items": ["renderer", "jobs", "look"],
	"tile_creatures": ["renderer", "jobs", "look"],
	"tile_buildings": ["renderer", "pathfinding",
		"look", "jobs"]}

# Feedback surface per field: which committed value a
# screen shows. No marker distinguishes a merged or
# summed value from a last-wins value on any surface;
# a discarded update is reported in the commit report
# by writer and reason, never silently lost, and no
# surface discloses order, basis or queue state.
const FEEDBACK := {
	"shape": "map glyph and look shape name",
	"material": "map glyph colour and look material",
	"flora": "map glyph and look flora name",
	"designation": "designation highlight and look",
	"fluid_type": "map glyph and look fluid name",
	"fluid_depth": "depth glyph and look depth",
	"temperature": "look temperature only",
	"biome_id": "grass tint and look biome name",
	"region_id": "look region id only",
	"tile_flags": "revealed rendering and look flags",
	"traffic_cost": "look traffic label only",
	"smoothing": "map glyph and look smoothing name",
	"stockpile": "stockpile glyph and look",
	"tile_engravings": "look engraving text only",
	"tile_contaminants": "map tint and look list",
	"tile_vapors": "map glyph and look vapor",
	"designation_priority": "look priority only",
	"tile_items": "item glyph and look item list",
	"tile_creatures": "creature glyph and look list",
	"tile_buildings": "building glyph and look"}

# Hazards, ruled repaired and labelled interim while
# the VERIFY row is open; none silently preserved.
const HAZARDS := {
	"scan_order_outcome":
		"repaired: outcome changing when tile scan, "
		+ "writer list or entity iteration order is "
		+ "permuted is refused; claims compose as a "
		+ "set under the printed processing-order key",
	"silent_lost_update":
		"repaired: a concurrent update silently lost "
		+ "without a row is refused; merge and sum "
		+ "combine every update exactly once, "
		+ "last-wins reports every loser by writer "
		+ "and reason, capped excess is reported",
	"half_committed_read":
		"repaired: no reader observes, pauses, saves "
		+ "or exports a half-committed field; commit "
		+ "is indivisible and pre-commit readers see "
		+ "the tick-start snapshot"}


static func order_key(writer: String) -> String:
	var w: Dictionary = WRITERS[writer]
	return "phase %d subsystem %d writer %s" % [
		int(w["phase"]), int(w["subsystem"]), writer]


static func _order_rank(writer: String) -> int:
	var w: Dictionary = WRITERS[writer]
	return int(w["phase"]) * 100 + int(w["subsystem"])


static func row_for(field: String, writer: String) -> Dictionary:
	if not FIELDS.has(field) or not WRITERS.has(writer):
		return {}
	var lawful: bool = (LAWFUL[field] as Array).has(writer)
	var rule: String = str(RULES[field]["rule"])
	var w: Dictionary = WRITERS[writer]
	var winner := "no competing claim"
	var loser := "none"
	if rule == "last-wins":
		winner = "highest processing-order key writer"
		loser = "dropped-with-reason in commit report"
	elif rule == "merge" or rule == "sum":
		winner = "every concurrent update combined"
		loser = "none; capped excess reported"
	var impossible_reason := ""
	if not lawful:
		if rule == "no-tick-writer":
			impossible_reason = field + " is set at " \
				+ "worldgen only; no system writes it " \
				+ "in a tick, so " + writer \
				+ " cannot claim it"
		else:
			impossible_reason = writer + " never writes " \
				+ field + " in one tick; the lawful " \
				+ "writers are printed in this row"
	return {
		"field": field,
		"writer": writer,
		"impossible": not lawful,
		"impossible_reason": impossible_reason,
		"operation_or_reader_and_host":
			"tile field write on host Prompt " + HOST,
		"actors_systems": writer,
		"readers_before_commit":
			", ".join(READERS[field]),
		"processing_order_key": order_key(writer),
		"read_basis": str(w["read_basis"]),
		"reader_read_basis": "tick-start snapshot",
		"atomic_unit": "one field on one tile, "
			+ "indivisible commit",
		"observable_intermediates":
			"no observable intermediate",
		"simultaneous_claim_winner": winner,
		"loser_fate": loser,
		"lost_update_rule": rule,
		"cap": int(RULES[field]["cap"]),
		"deferred_queue_enqueue":
			"writes enqueued during commit defer; "
			+ "ordinary writes enqueue at writer phase",
		"deferred_execution_tick":
			"next tick commit phase",
		"chain_bound": CHAIN_BOUND,
		"exactly_once_scope":
			"write_id applied once across pause, save, "
			+ "load and activation",
		"permutation_invariance":
			"committed field identical under permuted "
			+ "tile scan, writer list and entity "
			+ "iteration order",
		"scan_order_guarantee":
			"scan order never decides the outcome",
		"feedback_surface": str(FEEDBACK[field]),
		"merged_marker":
			"none; no marker distinguishes merged, "
			+ "summed or last-wins values",
		"discarded_report":
			"commit report names writer and reason",
		"verify_id": VERIFY_ID,
		"interim_label": LABEL}


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for field in FIELDS:
		for writer in WRITERS.keys():
			var row := row_for(field, writer)
			if bool(row["impossible"]):
				impossible += 1
			rows.append(row)
	return {"rows": rows, "impossible": impossible,
		"fields": FIELDS.size(),
		"writers": WRITERS.size(),
		"template": TEMPLATE, "host_cite": HOST,
		"registers_cite": REGISTERS,
		"verify_id": VERIFY_ID, "label": LABEL}


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var c := census()
	var rows: Array = c["rows"]
	if rows.size() != FIELDS.size() * WRITERS.size():
		errors.append("row count")
	var seen := {}
	var tuple_keys := [
		"operation_or_reader_and_host", "actors_systems",
		"processing_order_key", "read_basis",
		"atomic_unit", "observable_intermediates",
		"simultaneous_claim_winner", "loser_fate",
		"deferred_queue_enqueue",
		"deferred_execution_tick", "chain_bound",
		"exactly_once_scope", "permutation_invariance",
		"verify_id", "interim_label",
		"lost_update_rule", "scan_order_guarantee",
		"readers_before_commit", "feedback_surface",
		"merged_marker", "discarded_report"]
	for row in rows:
		var key := str(row["field"]) + "|" \
			+ str(row["writer"])
		if seen.has(key):
			errors.append("duplicate " + key)
		seen[key] = true
		for k in tuple_keys:
			if not row.has(k) or str(row[k]) == "":
				errors.append("tuple " + key + " " + k)
		if bool(row["impossible"]) \
				and str(row["impossible_reason"]) == "":
			errors.append("impossible reason " + key)
		var text := str(row).to_lower()
		for banned in ["simultaneous claim applies",
				"eventually consistent",
				"atomic by nature"]:
			if text.contains(banned):
				errors.append("unnotated " + key)
	for field in FIELDS:
		if not RULES.has(field) or not LAWFUL.has(field) \
				or not READERS.has(field) \
				or not FEEDBACK.has(field):
			errors.append("field tables " + field)
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": rows.size(),
		"impossible": int(c["impossible"]),
		"fields": FIELDS.size(),
		"writers": WRITERS.size()}


# A claimed decision source is lawful only if it is
# the printed processing-order key or set composition.
# Scan, iteration, list or frame order, and silent
# last-writer-wins, are refused by name.
static func resolve_claimed_source(source: String) -> Dictionary:
	if source == "processing_order_key" \
			or source == "set_composition":
		return {"ok": true, "source": source}
	return {"ok": false,
		"error": "unrowed decision source refused: "
			+ source}


# Commit one field on one tile from concurrent writes.
# Each write: {write_id, writer, value} for last-wins
# and merge-bitmask/set fields, or {write_id, writer,
# delta} for sum fields. Merge fields combine integer
# bitmasks by OR, or arrays by set union when the base
# is an array. Writes compose as a set: input order,
# tile scan order and writer list order never decide
# the outcome. Duplicate write_id applies exactly
# once. Returns committed value, winner, losers with
# reasons, capped excess and applied write ids.
static func commit(field: String, base: Variant,
		writes: Array) -> Dictionary:
	if not FIELDS.has(field):
		return {"ok": false,
			"error": "unrowed field refused: " + field}
	var rule: String = str(RULES[field]["rule"])
	if rule == "no-tick-writer":
		if writes.is_empty():
			return {"ok": true, "value": base,
				"winner": "no competing claim",
				"losers": [], "excess": 0,
				"applied": []}
		return {"ok": false,
			"error": field + " has no tick writer; "
				+ "claim refused"}
	var seen_ids := {}
	var accepted: Array = []
	var losers: Array = []
	for write in writes:
		var writer := str(write.get("writer", ""))
		var write_id := str(write.get("write_id", ""))
		if not WRITERS.has(writer):
			return {"ok": false,
				"error": "unrowed writer refused: "
					+ writer}
		if not (LAWFUL[field] as Array).has(writer):
			return {"ok": false,
				"error": "impossible writer refused: "
					+ writer + " cannot write " + field}
		if write_id == "":
			return {"ok": false,
				"error": "write without write_id refused"}
		if seen_ids.has(write_id):
			losers.append({"writer": writer,
				"write_id": write_id,
				"reason": "duplicate write_id; "
					+ "exactly-once, already applied"})
			continue
		seen_ids[write_id] = true
		accepted.append(write)
	if rule == "single-writer" and accepted.size() > 1:
		# One lawful writer may still issue several
		# writes; the highest order key is that writer
		# itself, so the last rowed write_id in
		# canonical order wins and the rest report.
		pass
	# Canonical order: processing-order key, then
	# write_id. Input permutation cannot change this.
	accepted.sort_custom(func(a: Dictionary,
			b: Dictionary) -> bool:
		var ra := _order_rank(str(a["writer"]))
		var rb := _order_rank(str(b["writer"]))
		if ra != rb:
			return ra < rb
		return str(a["write_id"]) < str(b["write_id"]))
	var applied: Array = []
	for write in accepted:
		applied.append(str(write["write_id"]))
	if accepted.is_empty():
		return {"ok": true, "value": base,
			"winner": "no competing claim",
			"losers": losers, "excess": 0,
			"applied": applied}
	if rule == "sum":
		var total := int(base)
		for write in accepted:
			total += int(write.get("delta", 0))
		var cap := int(RULES[field]["cap"])
		var excess := 0
		if cap >= 0 and total > cap:
			excess = total - cap
			total = cap
		if total < 0:
			excess += -total
			total = 0
		return {"ok": true, "value": total,
			"winner": "every concurrent update summed",
			"losers": losers, "excess": excess,
			"applied": applied}
	if rule == "merge":
		if base is Array:
			var union: Array = []
			for item in base:
				if not union.has(item):
					union.append(item)
			for write in accepted:
				for item in write.get("value", []):
					if not union.has(item):
						union.append(item)
			union.sort()
			return {"ok": true, "value": union,
				"winner": "every concurrent update "
					+ "merged",
				"losers": losers, "excess": 0,
				"applied": applied}
		var bits := int(base)
		for write in accepted:
			bits |= int(write.get("value", 0))
		return {"ok": true, "value": bits,
			"winner": "every concurrent update merged",
			"losers": losers, "excess": 0,
			"applied": applied}
	# last-wins and single-writer: highest canonical
	# order wins; every other accepted write reports.
	var winner_write: Dictionary = accepted[-1]
	for write in accepted:
		if write != winner_write:
			losers.append({"writer": str(write["writer"]),
				"write_id": str(write["write_id"]),
				"reason": "last-wins by processing-"
					+ "order key; winner "
					+ str(winner_write["writer"])})
	return {"ok": true,
		"value": winner_write.get("value", base),
		"winner": str(winner_write["writer"]),
		"losers": losers, "excess": 0,
		"applied": applied}


# Reader basis: before the commit phase a reader sees
# the tick-start snapshot; after it, the committed
# value. No phase exposes a half-committed field.
static func read_value(field: String, snapshot: Variant,
		committed: Variant, after_commit: bool) -> Dictionary:
	if not FIELDS.has(field):
		return {"ok": false,
			"error": "unrowed field refused: " + field}
	return {"ok": true,
		"value": committed if after_commit else snapshot,
		"basis": "committed" if after_commit \
			else "tick-start snapshot"}


# Pending writes between writer and commit, as saved
# across pause/save/load. Restoring and committing
# applies each write_id exactly once; resuming twice
# or replaying a saved queue cannot double-apply.
static func serialize_pending(field: String, base: Variant,
		writes: Array, applied_ids: Array) -> Dictionary:
	return {"field": field, "base": base,
		"writes": writes.duplicate(true),
		"applied_ids": applied_ids.duplicate()}


static func resume_pending(saved: Dictionary) -> Dictionary:
	var field := str(saved.get("field", ""))
	var writes: Array = []
	var already: Array = saved.get("applied_ids", [])
	var skipped: Array = []
	for write in saved.get("writes", []):
		if already.has(str(write.get("write_id", ""))):
			skipped.append(str(write["write_id"]))
		else:
			writes.append(write)
	var result := commit(field, saved.get("base", 0),
		writes)
	result["skipped_already_applied"] = skipped
	return result


# Deferred queue: a write enqueued during commit runs
# at the next tick commit phase, never re-entering the
# running commit. Chain depth beyond the printed bound
# is refused with a report, never silently dropped.
static func enqueue_deferred(queue: Array, write: Dictionary,
		during_commit: bool, chain_depth: int) -> Dictionary:
	if chain_depth > CHAIN_BOUND:
		return {"ok": false,
			"error": "deferred chain bound exceeded; "
				+ "write reported, not dropped: "
				+ str(write.get("write_id", ""))}
	var entry := write.duplicate(true)
	entry["execution"] = "next tick commit phase" \
		if during_commit else "this tick commit phase"
	entry["chain_depth"] = chain_depth
	queue.append(entry)
	return {"ok": true, "queue": queue,
		"execution": entry["execution"]}
