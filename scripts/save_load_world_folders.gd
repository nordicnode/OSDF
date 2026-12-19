class_name SaveLoadWorldFolders
extends RefCounted

## Prompt 20 sole owner: save/load world folders.
##
## Exact-DF evidence first (genuine 0.47.05 data/init/d_init.txt):
## "AUTOSAVE can be set to NONE, SEASONAL or YEARLY" with defaults
## [AUTOSAVE:NONE] [AUTOBACKUP:YES] [AUTOSAVE_PAUSE:NO]
## [INITIAL_SAVE:NO] [PAUSE_ON_LOAD:YES]. The spec parent's
## "semiannual" option is therefore struck, not built: no such
## classic value exists and a veteran editing d_init would spot it.
## Saves are data/save/regionN folders plus current staging
## (20.7 owns staging lifecycle), listed by Start Playing by folder
## name only. No Continue entry, thumbnails, timeline saves, or
## in-game rename/delete. Exact folder anatomy is Prompt 20.3 and
## autosave slot naming is Prompt 20.2, cited, never restated:
## until they land, section/backup forms below are interim
## candidate project-chosen non-classic behind the VERIFY row.

const TICKS_PER_SEASON := 100800
const TICKS_PER_YEAR := 403200
const BACKUP_DEPTH := 3
const SECTIONS: Array[String] = ["world", "site", "fortress", "history", "settings", "definitions"]
const FORBIDDEN_SURFACES: Array[String] = [
	"continue_playing_entry", "thumbnail", "timeline_save",
	"in_game_rename", "in_game_delete", "world_name_age_header",
]
const VRF_ROWS: Array = [{
	"id": "VRF-20-save-folder-form",
	"owner": "20",
	"type": "verify-decision",
	"deadline": "before Prompt 20.3 is implemented",
	"interim": "candidate interim project-chosen non-classic; section index plus hashed definition manifest inside world.json, autobackup rotation inside the region folder, exact anatomy deferred to 20.2/20.3",
	"evidence": "genuine d_init autosave family and regionN/current folder names pinned; per-file anatomy and backup slot names not yet captured",
}]

static func status() -> Dictionary:
	return {"status": "PARTIAL", "owner": "20", "verify": VRF_ROWS}

static func default_config() -> Dictionary:
	return {
		"autosave": "NONE", "autobackup": true, "autosave_pause": false,
		"initial_save": false, "pause_on_load": true, "errors": [],
	}

## Parse the genuine d_init autosave family. Unknown autosave
## values (including SEMIANNUAL) are refused with an error and
## the previous/default value kept, never silently accepted.
static func parse_config(raw_text: String) -> Dictionary:
	var cfg := default_config()
	var errors: Array[String] = []
	for line in raw_text.split("\n"):
		var o := line.find("[")
		var c := line.find("]", o + 1)
		if o == -1 or c == -1:
			continue
		var parts := line.substr(o + 1, c - o - 1).split(":")
		if parts.size() < 2:
			continue
		var key := parts[0].strip_edges()
		var val := parts[1].strip_edges().to_upper()
		match key:
			"AUTOSAVE":
				if val in ["NONE", "SEASONAL", "YEARLY"]:
					cfg["autosave"] = val
				else:
					errors.append("errorlog: AUTOSAVE:%s not classic 0.47.05 (NONE/SEASONAL/YEARLY), refused" % val)
			"AUTOBACKUP":
				cfg["autobackup"] = val == "YES"
			"AUTOSAVE_PAUSE":
				cfg["autosave_pause"] = val == "YES"
			"INITIAL_SAVE":
				cfg["initial_save"] = val == "YES"
			"PAUSE_ON_LOAD":
				cfg["pause_on_load"] = val == "YES"
	cfg["errors"] = errors
	return cfg

static func load_config() -> Dictionary:
	for path in ["user://d_init.txt", "res://data/init/d_init.txt"]:
		if FileAccess.file_exists(path):
			var f := FileAccess.open(path, FileAccess.READ)
			if f != null:
				var text := f.get_as_text()
				f.close()
				return parse_config(text)
	return default_config()

## Autosave fires when a step crosses a season/year boundary.
## NONE never fires (genuine default). Multi-boundary skips
## coalesce to one autosave (20.16 owns the detailed ruling).
static func autosave_due(prev_tick: int, new_tick: int, cfg: Dictionary) -> bool:
	if new_tick <= prev_tick:
		return false
	match str(cfg.get("autosave", "NONE")):
		"SEASONAL":
			return prev_tick / TICKS_PER_SEASON != new_tick / TICKS_PER_SEASON
		"YEARLY":
			return prev_tick / TICKS_PER_YEAR != new_tick / TICKS_PER_YEAR
	return false

static func _sha256_text(text: String) -> String:
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(text.to_utf8_buffer())
	return ctx.finish().hex_encode()

## Canonical form stable across JSON round-trip: integral floats
## and ints hash identically, dictionary keys sorted. Without
## this a freshly saved record fails its own section hash.
static func _canonical(v: Variant) -> String:
	if v is Dictionary:
		var keys: Array = (v as Dictionary).keys()
		keys.sort_custom(func(a, b): return str(a) < str(b))
		var parts: Array[String] = []
		for k in keys:
			parts.append(JSON.stringify(str(k)) + ":" + _canonical((v as Dictionary)[k]))
		return "{" + ",".join(parts) + "}"
	if v is Array:
		var parts: Array[String] = []
		for e in v:
			parts.append(_canonical(e))
		return "[" + ",".join(parts) + "]"
	if v is float and is_equal_approx(v, roundf(v)) and absf(v) < 9007199254740992.0:
		return str(int(roundf(v)))
	return JSON.stringify(v)

static func _hash_variant(v: Variant) -> String:
	return _sha256_text(_canonical(v))

## Section index for one region folder: world, site, fortress,
## history, settings and the definition snapshot manifest.
## Hashes pin content without duplicating the fortress payload;
## the definition snapshot records which definition set the
## world was generated/saved under (manifest form interim).
static func build_sections(record: Dictionary, cfg: Dictionary) -> Dictionary:
	var sim: Dictionary = record.get("fortress_sim", {}) if record.get("fortress_sim") is Dictionary else {}
	var legends: Array = record.get("legends_entries", []) if record.get("legends_entries") is Array else []
	return {
		"world": {
			"world_name": str(record.get("world_name", "")),
			"world_seed": int(record.get("world_seed", 0)),
			"start_year": int(record.get("start_year", 0)),
			"worldgen_params_hash": _hash_variant(record.get("worldgen_params", {})),
		},
		"site": {
			"fortress_name": str(record.get("fortress_name", "")),
			"group_name": str(record.get("group_name", "")),
			"active_mode": str(record.get("active_mode", "")),
		},
		"fortress": {
			"present": not sim.is_empty(),
			"tick": int(sim.get("tick", 0)),
			"hash": _hash_variant(sim),
		},
		"history": {
			"legends_entries": legends.size(),
			"hash": _hash_variant(legends),
		},
		"settings": {
			"autosave": str(cfg.get("autosave", "NONE")),
			"autobackup": bool(cfg.get("autobackup", true)),
			"autosave_pause": bool(cfg.get("autosave_pause", false)),
			"pause_on_load": bool(cfg.get("pause_on_load", true)),
		},
		"definitions": {
			"schema": int(record.get("schema", 0)),
			"sim_schema": int(sim.get("schemaVersion", 0)),
			"worldgen_params_hash": _hash_variant(record.get("worldgen_params", {})),
			"manifest_hash": _hash_variant({
				"schema": int(record.get("schema", 0)),
				"sim_schema": int(sim.get("schemaVersion", 0)),
				"params": record.get("worldgen_params", {}),
			}),
		},
	}

## A record whose section hashes no longer match its payload is
## torn/corrupt and must not load as if whole.
static func validate_sections(record: Dictionary) -> Dictionary:
	var sections: Variant = record.get("save_sections", null)
	if not (sections is Dictionary):
		return {"ok": true, "legacy": true, "error": ""}
	var sim: Dictionary = record.get("fortress_sim", {}) if record.get("fortress_sim") is Dictionary else {}
	var fort: Dictionary = (sections as Dictionary).get("fortress", {}) if (sections as Dictionary).get("fortress") is Dictionary else {}
	if str(fort.get("hash", "")) != _hash_variant(sim):
		return {"ok": false, "legacy": false, "error": "fortress section hash mismatch"}
	var legends: Array = record.get("legends_entries", []) if record.get("legends_entries") is Array else []
	var hist: Dictionary = (sections as Dictionary).get("history", {}) if (sections as Dictionary).get("history") is Dictionary else {}
	if str(hist.get("hash", "")) != _hash_variant(legends):
		return {"ok": false, "legacy": false, "error": "history section hash mismatch"}
	return {"ok": true, "legacy": false, "error": ""}

static func census() -> Array:
	var rows: Array = []
	for surface in ["start_playing_list", "fortress_main", "esc_save_flow", "saving_screen", "loading_screen"]:
		for event in ["save_continue", "save_return_title", "autosave", "load", "crash_mid_save", "corrupt_newest"]:
			rows.append({
				"surface": surface, "event": event,
				"folder_form": "regionN folder name only",
				"forbidden_absent": FORBIDDEN_SURFACES.duplicate(),
				"verify": "VRF-20-save-folder-form",
			})
	return rows
