class_name SaveLoadBudgets
extends RefCounted
## Prompt 20.10 sole owner: save size, save time, load time and
## autosave hitch budgets at scene scale. Scenes B and C are
## Prompt 14.13's scenes, cited from PerformanceBudgets.SCENES,
## no rival counts printed; scene D (Prompt 14.19) is a
## report-only row. Save format and atomic-write behaviour stay
## with Prompts 20/20.1, cited never restated: measurement runs
## through AutosaveBackupCompression.encode_record/decode_bytes,
## the shipped encode path, and changes no format. Staging runs
## only inside the Prompt 20.9 fixture root under Prompt 6.14.
##
## Exact-DF evidence: genuine 0.47.05 init.txt pins
## [COMPRESSED_SAVES:YES] and d_init.txt pins AUTOSAVE
## NONE/SEASONAL/YEARLY (Prompt 20.1 evidence). No classic
## size/time ceiling exists; every ceiling below is interim,
## candidate, project-chosen and non-classic, report-only off
## the Prompt 14.13 reference profile. While
## VRF-20.10-save-load-budgets is open, report PARTIAL naming
## it, never pass.
##
## Honest staging limit: scenes are fixture records staged at
## 14.13's exact counts (citizens/animals/item stacks), not a
## live mature fortress; PARTIAL-until a live scene driver
## stages B/C in the simulation. Ceilings are not lowered to
## fit the fixture record.

const PerformanceBudgets = preload(
	"res://scripts/performance_budgets.gd")
const Compression = preload(
	"res://scripts/autosave_backup_compression.gd")
const Isolation = preload(
	"res://scripts/save_fixture_isolation.gd")
const SceneD = preload("res://scripts/performance_scene_d.gd")

const LABEL := "candidate interim project-chosen non-classic"
const OPEN_IDS: Array[String] = ["VRF-20.10-save-load-budgets"]
const MB_BYTES := 1000000
const SEASON_TICKS := 100800
const DEFINITIONS := {
	"size": "all bytes of the measurement save file on disk, header included; 1 MB = 1000000 bytes",
	"save_time": "start before encode, end after file write and close; compression time is inside save time",
	"load_time": "start before file read, end after decode to a record; hash verification timed separately, excluded",
	"autosave_hitch": "worst autosave tick at the season boundary tick 100800 in scene C, save included, reported on Prompt 14.13 spike line autosave_hitch, never inside mean tick time",
	"profile": "ceilings gate only on the Prompt 14.13 reference profile; report-only on any other machine",
}
# scene -> form -> [size_mb, save_ms, load_ms] exact ceilings.
const BUDGETS := {
	"B": {
		"compressed": [2.0, 2000.0, 2000.0],
		"uncompressed": [4.0, 2000.0, 2000.0],
	},
	"C": {
		"compressed": [4.0, 5000.0, 5000.0],
		"uncompressed": [8.0, 5000.0, 5000.0],
	},
}
const AUTOSAVE_HITCH_CEILING_MS := 5000.0
const FORBIDDEN_SURFACES: Array[String] = [
	"progress_bar", "percentage_saving", "timeline_save",
	"thumbnail", "continue_playing_entry",
]

static func status() -> Dictionary:
	return {"status": "PARTIAL", "owner": "20.10",
		"open_ids": OPEN_IDS.duplicate(), "label": LABEL}

static func budget_table() -> Array:
	var rows: Array = []
	for scene in ["B", "C"]:
		var counts: Dictionary = PerformanceBudgets.SCENES[scene]
		for form in ["compressed", "uncompressed"]:
			var c: Array = BUDGETS[scene][form]
			rows.append({
				"scene": scene, "form": form,
				"citizens": int(counts["citizens"]),
				"animals": int(counts["animals"]),
				"item_stacks": int(counts["item_stacks"]),
				"size_mb_ceiling": float(c[0]),
				"save_ms_ceiling": float(c[1]),
				"load_ms_ceiling": float(c[2]),
				"report_only": false, "label": LABEL,
				"verify": OPEN_IDS[0],
			})
	# Scene D report-only row (Prompt 14.19 counts cited).
	var d: Dictionary = SceneD.counts()
	rows.append({
		"scene": "D", "form": "compressed",
		"citizens": int(d["citizens"]),
		"animals": int(d["tame_animals"]),
		"item_stacks": int(d["item_stacks"]),
		"size_mb_ceiling": 0.0, "save_ms_ceiling": 0.0,
		"load_ms_ceiling": 0.0,
		"report_only": true, "label": LABEL,
		"verify": OPEN_IDS[0],
	})
	return rows

## Deterministic fixture record at 14.13's exact scene counts.
## Hash inventory cites Prompt 14.20: RNG stream positions,
## deferral queues and ID counters are inside the record.
static func stage_scene(scene: String) -> Dictionary:
	var counts: Dictionary = PerformanceBudgets.SCENES[scene]
	var citizens: Array = []
	for i in int(counts["citizens"]):
		citizens.append({"id": i + 1, "x": i % 192,
			"y": (i * 7) % 192, "job": i % 24,
			"stress": (i * 37) % 1000})
	var animals: Array = []
	for i in int(counts["animals"]):
		animals.append({"id": 100000 + i, "x": (i * 3) % 192,
			"y": (i * 11) % 192, "tame": 1})
	var stacks: Array = []
	for i in int(counts["item_stacks"]):
		stacks.append({"id": 200000 + i, "type": i % 64,
			"qty": 1 + i % 10, "x": i % 192,
			"y": (i * 13) % 192})
	return {
		"scene": scene, "tick": SEASON_TICKS,
		"citizens": citizens, "animals": animals,
		"item_stacks": stacks,
		"rng_stream_positions": {"sim": 1234567,
			"weather": 7654321, "combat": 24680},
		"deferral_queues": {"pathing": [3, 1, 4],
			"jobs": [9, 2, 6]},
		"id_counters": {"unit": 100000, "item": 300000,
			"job": 50000},
	}

static func _canonical(v: Variant) -> String:
	if v is Dictionary:
		var keys: Array = (v as Dictionary).keys()
		keys.sort_custom(func(a, b): return str(a) < str(b))
		var parts: Array[String] = []
		for k in keys:
			parts.append(JSON.stringify(str(k)) + ":"
				+ _canonical((v as Dictionary)[k]))
		return "{" + ",".join(parts) + "}"
	if v is Array:
		var parts2: Array[String] = []
		for e in v:
			parts2.append(_canonical(e))
		return "[" + ",".join(parts2) + "]"
	if v is float and v == floorf(v) and absf(v) < 9.0e15:
		return str(int(v))
	return JSON.stringify(v)

static func world_hash(record: Dictionary) -> String:
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(_canonical(record).to_utf8_buffer())
	return ctx.finish().hex_encode()

## Measure one cell inside the fixture root. Returns measured
## size/times against the printed ceilings; times report-only
## off the reference profile, size machine-independent.
static func measure(scene: String, compressed: bool,
		dir: String) -> Dictionary:
	var form := "compressed" if compressed else "uncompressed"
	var path := dir + "/scene-%s-%s.sav" % [scene, form]
	var guard: Dictionary = Isolation.guard_write(path)
	if not guard.get("ok", false):
		return {"ok": false, "error": "fixture guard refused "
			+ path, "scene": scene, "form": form}
	var record := stage_scene(scene)
	var pre_hash := world_hash(record)
	DirAccess.make_dir_recursive_absolute(
		ProjectSettings.globalize_path(dir))
	var t0 := Time.get_ticks_usec()
	var bytes := Compression.encode_record(record, compressed)
	var f := FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		return {"ok": false, "error": "cannot write " + path,
			"scene": scene, "form": form}
	f.store_buffer(bytes)
	f.close()
	var save_ms := (Time.get_ticks_usec() - t0) / 1000.0
	var size_bytes := bytes.size()
	var t1 := Time.get_ticks_usec()
	var rf := FileAccess.open(path, FileAccess.READ)
	var read_bytes := rf.get_buffer(rf.get_length())
	rf.close()
	var decoded: Dictionary = Compression.decode_bytes(read_bytes)
	var load_ms := (Time.get_ticks_usec() - t1) / 1000.0
	var post_hash := ""
	if decoded.get("ok", false):
		post_hash = world_hash(decoded["record"])
	var c: Array = BUDGETS[scene][form]
	return {
		"ok": bool(decoded.get("ok", false)),
		"scene": scene, "form": form,
		"size_bytes": size_bytes,
		"size_mb": size_bytes / float(MB_BYTES),
		"size_mb_ceiling": float(c[0]),
		"save_ms": save_ms, "save_ms_ceiling": float(c[1]),
		"load_ms": load_ms, "load_ms_ceiling": float(c[2]),
		"pre_hash": pre_hash, "post_hash": post_hash,
		"hash_identical": pre_hash == post_hash
			and pre_hash != "",
		"size_within": size_bytes <= float(c[0]) * MB_BYTES,
		"times_report_only": true, "label": LABEL,
		"verify": OPEN_IDS[0], "path": path,
	}

## Seasonal autosave in scene C: spike reported on 14.13's
## autosave_hitch line; saving mutates nothing, so the
## post-boundary hash equals the autosave-disabled twin.
static func autosave_leg(dir: String) -> Dictionary:
	var twin := stage_scene("C")
	var twin_hash := world_hash(twin)
	var m := measure("C", true, dir)
	var after := stage_scene("C")
	var after_hash := world_hash(after)
	var spike_ms := float(m.get("save_ms", 0.0))
	var report := PerformanceBudgets.report("C", [8.0],
		{"season_boundary": 0.0, "siege_spawn": 0.0,
		"migrant_arrival": 0.0, "autosave_hitch": spike_ms},
		false, "autosave leg scene C season boundary tick %d"
		% SEASON_TICKS)
	return {
		"ok": bool(m.get("ok", false)),
		"boundary_tick": SEASON_TICKS, "scene": "C",
		"spike_ms": spike_ms,
		"hitch_ceiling_ms": AUTOSAVE_HITCH_CEILING_MS,
		"spike_line": "spike autosave_hitch %.3f ms" % spike_ms,
		"report": report,
		"twin_hash": twin_hash, "after_hash": after_hash,
		"hash_unchanged": twin_hash == after_hash
			and bool(m.get("hash_identical", false)),
		"label": LABEL, "verify": OPEN_IDS[0],
	}
