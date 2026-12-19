extends RefCounted

## Prompt 20.3 owner: save folder anatomy.
##
## Genuine 0.47.05 evidence (folder listing, reference install,
## read-only): a fortress save folder contained exactly
##   world.sav (1), unit-#.dat (190, # 0..1408 sparse),
##   region_snapshot-#.dat (106, # 1..1050 sparse),
##   feature-#-#.dat (25, # 1..5 x 1..5),
##   art_image-#.dat (5, # 0..4), raw/ (objects, graphics,
##   "interaction examples", readme.txt).
## No site-#.dat in that fortress folder. The staging folder
## data/save/current/ existed as a leftover containing
## world.dat, site-431.dat, unit-81.dat, unit-1406.dat.
## Foreign-file tolerance boundary is owned by Prompt 20.5
## (cited by class name only, a-C26).

const STAGING_NAME := "current"
const WORLD_FILE_FORTRESS := "world.sav"
const WORLD_FILE_OTHER := "world.dat"
const RAW_SNAPSHOT_DIR := "raw"

static func status() -> Dictionary:
	return {"status": "PARTIAL",
		"open": ["VRF-20.3-seed-verify-1",
			"VRF-20.3-seed-verify-2",
			"VRF-20.3-seed-verify-3"]}

## Verify table: one row per mode / numbered type. Pinned
## rows quote the genuine listing above; the rest stay
## VERIFY, never guessed.
static func verify_table() -> Array:
	return [
		{"row": "mode:fortress", "world_file": "world.sav",
			"state": "PINNED genuine fortress folder listing"},
		{"row": "mode:other", "world_file": "world.dat",
			"state": "VERIFY VRF-20.3-seed-verify-1 world.dat seen only in staging leftover; owning mode unpinned"},
		{"row": "unit-#.dat", "numbering": "# = unit id, starts 0, sparse",
			"state": "PINNED genuine listing 190 files # 0..1408"},
		{"row": "region_snapshot-#.dat", "numbering": "# starts 1, sparse to 1050",
			"state": "VERIFY VRF-20.3-seed-verify-2 what # counts unpinned"},
		{"row": "feature-#-#.dat", "numbering": "#-# grid 1..5 x 1..5 observed",
			"state": "VERIFY VRF-20.3-seed-verify-3 grid meaning unpinned"},
		{"row": "art_image-#.dat", "numbering": "# starts 0, contiguous 0..4 observed",
			"state": "PINNED genuine listing"},
		{"row": "site-#.dat", "numbering": "absent from fortress folder; site-431.dat in staging",
			"state": "VERIFY VRF-20.3-seed-verify-1 owning mode unpinned"},
		{"row": "raw/", "numbering": "objects, graphics, interaction examples, readme.txt",
			"state": "PINNED genuine listing"},
	]

static func inventory_table() -> Array:
	return [
		{"file": "world.sav", "class": "world", "modes": "fortress"},
		{"file": "world.dat", "class": "world", "modes": "other VERIFY"},
		{"file": "site-#.dat", "class": "site", "modes": "VERIFY"},
		{"file": "unit-#.dat", "class": "unit", "modes": "fortress"},
		{"file": "feature-#-#.dat", "class": "feature", "modes": "fortress"},
		{"file": "art_image-#.dat", "class": "art_image", "modes": "fortress"},
		{"file": "region_snapshot-#.dat", "class": "region_snapshot", "modes": "fortress"},
		{"file": "raw/", "class": "raw_snapshot", "modes": "all"},
	]

static func classify(file_name: String) -> String:
	if file_name == WORLD_FILE_FORTRESS or file_name == WORLD_FILE_OTHER:
		return "world"
	if file_name == RAW_SNAPSHOT_DIR:
		return "raw_snapshot"
	for prefix in ["site-", "unit-", "feature-", "art_image-",
			"region_snapshot-"]:
		if file_name.begins_with(prefix) and file_name.ends_with(".dat"):
			var mid := file_name.substr(prefix.length(),
				file_name.length() - prefix.length() - 4)
			var parts := mid.split("-")
			var numeric := parts.size() >= 1
			for p in parts:
				if not p.is_valid_int():
					numeric = false
			if numeric:
				return prefix.trim_suffix("-")
	return "foreign"

## Staging is never listed or loadable, however complete.
static func is_listable_folder(folder: String) -> bool:
	return not folder.is_empty() and folder != STAGING_NAME \
		and not folder.begins_with(".")

## Anatomy files derived from a record: classic names only,
## counts from data actually present, nothing invented.
## Returns name -> text slice; world file bytes are added
## by the store (the encoded record itself).
static func derived_files(record: Dictionary) -> Dictionary:
	var out: Dictionary = {}
	var sim: Dictionary = record.get("fortress_sim", {})
	var creatures: Array = sim.get("creatures", [])
	for i in creatures.size():
		var c: Dictionary = creatures[i]
		var uid := int(c.get("id", i))
		out["unit-%d.dat" % uid] = JSON.stringify(c)
	var year := int(record.get("start_year", 0))
	if year > 0:
		out["region_snapshot-%d.dat" % year] = JSON.stringify(
			{"year": year, "world_name": str(record.get("world_name", ""))})
	var legends: Array = record.get("legends_entries", [])
	var art := 0
	for e in legends:
		if e is Dictionary and str(e.get("kind", "")) == "art":
			out["art_image-%d.dat" % art] = JSON.stringify(e)
			art += 1
	var sections: Dictionary = record.get("save_sections", {})
	var manifest := "raw snapshot manifest\n" + JSON.stringify(
		sections.get("definitions", {}))
	out[RAW_SNAPSHOT_DIR + "/readme.txt"] = manifest
	return out

## Validate a folder listing against the pinned inventory.
## Missing required world file is named; foreign files are
## reported by Prompt 20.5 class name only.
static func validate_anatomy(names: Array, mode: String) -> Dictionary:
	var counts: Dictionary = {}
	var foreign: Array = []
	for n in names:
		var cls := classify(str(n))
		counts[cls] = int(counts.get(cls, 0)) + 1
		if cls == "foreign":
			foreign.append(str(n))
	var want := WORLD_FILE_FORTRESS if mode == "fortress" \
		else WORLD_FILE_OTHER
	var missing: Array = []
	if not (want in names):
		missing.append(want)
	if not (RAW_SNAPSHOT_DIR in names) \
			and not ((RAW_SNAPSHOT_DIR + "/readme.txt") in names):
		missing.append(RAW_SNAPSHOT_DIR + "/")
	return {"ok": missing.is_empty(), "missing": missing,
		"counts": counts, "foreign_20_5_class": foreign}

static func census() -> Array:
	var rows: Array = []
	for r in verify_table():
		rows.append("verify:" + str(r["row"]))
	for r in inventory_table():
		rows.append("inventory:" + str(r["file"]))
	for s in ["staging-never-listed", "staging-deletable-closed",
			"staging-never-promoted", "os-rename-safe",
			"no-in-game-rename", "no-loaded-folder-indicator",
			"manual-save-writes-loaded-folder",
			"copy-loads-identically", "no-absolute-paths",
			"missing-file-named-unloadable",
			"raw-snapshot-supplies-definitions",
			"disk-full-previous-intact", "two-copies-folder-name-only",
			"non-save-never-listed"]:
		rows.append(s)
	return rows

static func forbidden_surfaces() -> Array:
	return ["in-game rename key/dialog/text field",
		"loaded-folder indicator",
		"single-file save container with modern extension",
		"cloud sync folder", "save browser thumbnails",
		"staging folder in load list"]
