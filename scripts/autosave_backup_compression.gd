class_name AutosaveBackupCompression
extends RefCounted

## Prompt 20.1 sole owner: autosave, backup rotation,
## compression and load exactness.
##
## Exact-DF evidence first (genuine 0.47.05 init files):
## d_init.txt: "AUTOSAVE can be set to NONE, SEASONAL or
## YEARLY. This updates your save at these intervals... You
## can set AUTOBACKUP to YES if you want the updated save to
## be copied to another folder so that you'll have several
## copies of your world at different times." Defaults
## [AUTOSAVE:NONE] [AUTOBACKUP:YES] [AUTOSAVE_PAUSE:NO]
## [INITIAL_SAVE:NO] [PAUSE_ON_LOAD:YES]; PAUSE_ON_LOAD:NO
## "remain in the saved pause state when you load".
## init.txt: [COMPRESSED_SAVES:YES], NO leaves the save
## uncompressed. The spec's SEMIANNUAL value and its
## "autosave slots never overwrite the manual save" form are
## therefore struck, not built: classic autosave updates the
## active save in place and AUTOBACKUP rotation is the copy
## that protects earlier states (slot naming is Prompt 20.2,
## cited, never restated). Prompt 20 owns the d_init family
## parse and boundary trigger, cited, never restated.
##
## Interim, labelled: the compressed container form below is
## project-chosen (classic world.sav is version integer +
## compression flag + length + zlib, Prompt 20.6 evidence);
## loading detects the form in front of it either way. The
## failed-save player moment is interim behind its VERIFY
## row; failing loudly is a deliberate labelled deviation
## from the classic silent-corruption bug (Bug:2587).

const MAGIC := "OSDFZ1 "
const FORBIDDEN_SURFACES: Array[String] = [
	"timeline_save", "progress_bar", "percentage_saving",
	"continue_playing_entry", "thumbnail",
]
const VRF_ROWS: Array = [
	{
		"id": "VRF-20.1-failed-save-moment",
		"owner": "20.1",
		"type": "verify-decision",
		"deadline": "before Prompt 20.5 is implemented",
		"interim": "candidate interim project-chosen non-classic; disk-full/corrupt failure shows a plain message naming the folder, play resumes in the fortress after a failed save and returns to title after a failed load, Esc save-and-return unchanged; exact classic screen text/flow not yet captured",
		"evidence": "genuine d_init/init autosave and compression defaults pinned; no genuine failed-save screen capture yet",
	},
	{
		"id": "VRF-20.1-compression-form",
		"owner": "20.1",
		"type": "verify-decision",
		"deadline": "before Prompt 20.10 is implemented",
		"interim": "candidate interim project-chosen non-classic; OSDFZ1 header plus deflate payload, form detected on load regardless of COMPRESSED_SAVES; classic container is version/flag/length/zlib per Prompt 20.6",
		"evidence": "genuine init.txt COMPRESSED_SAVES:YES pinned; exact classic byte form not reproduced",
	},
	{
		"id": "VRF-20.1-autobackup-slot-form",
		"owner": "20.2",
		"type": "verify-decision",
		"deadline": "before Prompt 20.2 is implemented",
		"interim": "candidate interim project-chosen non-classic; autobackup-N copies inside the region folder, depth 3, never listed as worlds; exact classic backup folder naming deferred to Prompt 20.2",
		"evidence": "genuine d_init AUTOBACKUP copy-to-another-folder wording pinned; slot names not yet captured",
	},
]

static func status() -> Dictionary:
	return {"status": "PARTIAL", "owner": "20.1", "verify": VRF_ROWS}

## COMPRESSED_SAVES lives in init.txt (genuine default YES).
static func parse_compressed_saves(raw_text: String) -> Dictionary:
	var out := {"compressed_saves": true, "errors": []}
	for line in raw_text.split("\n"):
		var o := line.find("[")
		var c := line.find("]", o + 1)
		if o == -1 or c == -1:
			continue
		var parts := line.substr(o + 1, c - o - 1).split(":")
		if parts.size() < 2:
			continue
		if parts[0].strip_edges() == "COMPRESSED_SAVES":
			var val := parts[1].strip_edges().to_upper()
			if val == "YES":
				out["compressed_saves"] = true
			elif val == "NO":
				out["compressed_saves"] = false
			else:
				(out["errors"] as Array).append(
					"errorlog: COMPRESSED_SAVES:%s not classic 0.47.05 (YES/NO), refused" % val)
	return out

static func load_compression_config() -> Dictionary:
	for path in ["user://init.txt", "res://data/init/init.txt"]:
		if FileAccess.file_exists(path):
			var f := FileAccess.open(path, FileAccess.READ)
			if f != null:
				var text := f.get_as_text()
				f.close()
				return parse_compressed_saves(text)
	return {"compressed_saves": true, "errors": []}

## Encode one save record. Compressed form carries its
## uncompressed length so decode never guesses; plain form
## is the JSON text itself, exactly as before this prompt.
static func encode_record(record: Dictionary, compressed: bool) -> PackedByteArray:
	var plain := JSON.stringify(record).to_utf8_buffer()
	if not compressed:
		return plain
	var header := (MAGIC + str(plain.size()) + "\n").to_utf8_buffer()
	var body := plain.compress(FileAccess.COMPRESSION_DEFLATE)
	var out := PackedByteArray()
	out.append_array(header)
	out.append_array(body)
	return out

## Decode detects the form in front of it, never the current
## COMPRESSED_SAVES setting: a compressed save loads with
## the option off and a plain save loads with it on.
static func decode_bytes(bytes: PackedByteArray) -> Dictionary:
	if bytes.is_empty():
		return {"ok": false, "form": "empty", "record": {},
			"error": "save file is empty"}
	var magic_bytes := MAGIC.to_utf8_buffer()
	var is_compressed := bytes.size() > magic_bytes.size()
	if is_compressed:
		for i in magic_bytes.size():
			if bytes[i] != magic_bytes[i]:
				is_compressed = false
				break
	if is_compressed:
		var nl := bytes.find(10)
		var text := bytes.slice(0, nl).get_string_from_utf8() if nl != -1 else ""
		if nl == -1:
			return {"ok": false, "form": "compressed", "record": {},
				"error": "compressed save header truncated"}
		var declared := text.substr(MAGIC.length(), nl - MAGIC.length()).to_int()
		var body := bytes.slice(nl + 1)
		var plain := body.decompress(declared, FileAccess.COMPRESSION_DEFLATE)
		if plain.size() != declared:
			return {"ok": false, "form": "compressed", "record": {},
				"error": "compressed save payload truncated or corrupt"}
		var json_c := JSON.new()
		var parsed_c: Variant = json_c.data if json_c.parse(plain.get_string_from_utf8()) == OK else null
		if parsed_c is Dictionary:
			return {"ok": true, "form": "compressed",
				"record": parsed_c, "error": ""}
		return {"ok": false, "form": "compressed", "record": {},
			"error": "compressed save payload is not a save record"}
	var json := JSON.new()
	var parsed: Variant = json.data if json.parse(bytes.get_string_from_utf8()) == OK else null
	if parsed is Dictionary:
		return {"ok": true, "form": "plain", "record": parsed, "error": ""}
	return {"ok": false, "form": "plain", "record": {},
		"error": "save file is corrupt or truncated"}

## PAUSE_ON_LOAD:YES pauses on load; NO remains in the pause
## state the save was saved in (genuine d_init wording). A
## legacy save with no recorded state pauses, matching the
## genuine default rather than force-unpausing.
static func resolve_pause_on_load(cfg: Dictionary, saved_paused: Variant) -> bool:
	if bool(cfg.get("pause_on_load", true)):
		return true
	if saved_paused is bool:
		return bool(saved_paused)
	return true

static func initial_save_due(cfg: Dictionary) -> bool:
	return bool(cfg.get("initial_save", false))

## Classic autosave updates the active save in place;
## AUTOBACKUP rotation copies the previous state aside.
## There is no separate autosave slot and no SEMIANNUAL.
static func autosave_target(cfg: Dictionary, folder: String) -> Dictionary:
	return {
		"folder": folder,
		"updates_active_save": true,
		"autobackup": bool(cfg.get("autobackup", true)),
		"pause_after": bool(cfg.get("autosave_pause", false)),
		"separate_slot": false,
	}

## Failure text always names the folder. Disk-full is
## reported as disk-full with the previous save preserved;
## corrupt/version failures never fall back to a new world.
static func failure_message(kind: String, folder: String) -> Dictionary:
	match kind:
		"disk_full":
			return {"ok": false, "kind": kind, "folder": folder,
				"error": "Save failed: disk full while saving %s; previous save preserved." % folder,
				"flow": "message shown, play resumes in the fortress",
				"verify": "VRF-20.1-failed-save-moment"}
		"corrupt":
			return {"ok": false, "kind": kind, "folder": folder,
				"error": "Failed to load saved world folder %s: save is corrupt or truncated." % folder,
				"flow": "message shown, return to title, other saves untouched",
				"verify": "VRF-20.1-failed-save-moment"}
		"version":
			return {"ok": false, "kind": kind, "folder": folder,
				"error": "Failed to load saved world folder %s: save version not supported." % folder,
				"flow": "message shown, return to title, other saves untouched",
				"verify": "VRF-20.1-failed-save-moment"}
	return {"ok": false, "kind": kind, "folder": folder,
		"error": "Save failed for folder %s." % folder,
		"flow": "message shown, play resumes in the fortress",
		"verify": "VRF-20.1-failed-save-moment"}

static func census() -> Array:
	var rows: Array = []
	for surface in ["title_start_playing", "fortress_main",
			"esc_save_flow", "autosave_boundary", "load_flow"]:
		for event in ["manual_save", "autosave", "initial_save",
				"load", "disk_full", "corrupt_load"]:
			rows.append({
				"surface": surface, "event": event,
				"autosave_form": "updates active save, autobackup copies aside",
				"compression_form": "detected on load, either form loads",
				"forbidden_absent": FORBIDDEN_SURFACES.duplicate(),
				"verify": "VRF-20.1-failed-save-moment",
			})
	return rows
