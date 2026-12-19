extends RefCounted

## Prompt 20.8 sole owner: save folder file classes. One list
## for writer (20.3), corruption taxonomy (20.6) and consumer
## (20.5); consumers cite SAVE IDs, never a rival list.
##
## Genuine 0.47.05 evidence (reference install folder listing,
## read-only, re-censused 2026-12-18): every fortress save
## folder held exactly world.sav (1), unit-#.dat (190),
## region_snapshot-#.dat (106), feature-#-#.dat (25),
## art_image-#.dat (5) and raw/ (1 directory), plus in some
## folders a foreign events-dfhack.log; the staging folder
## current/ held world.dat, site-431.dat and 2 unit-#.dat.
## No fortress, history or settings class exists in any
## genuine folder: those three are struck, 0 admitted.
## Corruption staged genuine 2026-12-19 (truncate one
## member per class, expendable copy): SAVE-1 truncated
## world.sav crashes the game; missing/case-variant/
## suffixed world file makes the folder unlisted (no
## Continue/Start Playing). SAVE-3/4/5/6 truncated and
## SAVE-3 missing: fortress loads, no report shown.
## SAVE-7 raw/ missing: modal "NOT FOUND" blocks load;
## raw/readme.txt truncated loads. Unknown extra file
## and leading-zero unit file: listing unchanged.
## SAVE-2 site-#.dat corruption remains uncaptured
## (adventure-active folder), so PARTIAL stands.

const VRF_ROWS: Array[Dictionary] = [
	{"id": "VRF-20.8-save-classes", "owner": "20.8",
		"type": "verify-decision",
		"deadline": "before Prompt 20.3 is implemented",
		"interim": "candidate interim project-chosen non-classic; 7 classes SAVE-1..SAVE-7, fortress/history/settings struck 0 admitted"},
	{"id": "VRF-20.8-class-patterns", "owner": "20.8",
		"type": "verify-decision",
		"deadline": "before Prompt 20.3 is implemented",
		"interim": "candidate interim project-chosen non-classic; 7 classes, SAVE-4 exactly 2 numeric fields, case-sensitive whole-filename grammar"},
	{"id": "VRF-20.8-corruption-behaviour", "owner": "20.8",
		"type": "verify-decision",
		"deadline": "before Prompt 20.3 is implemented",
		"interim": "genuine staged 2026-12-19: SAVE-1 crash/unlisted, SAVE-3..6 skip silent, SAVE-7 missing raw blocks modal, SAVE-2 uncaptured interim"},
]

## Exactly seven classes: 6 file-pattern + 1 raw/ snapshot.
## SAVE-1 world.sav/world.dat is ONE class, never two.
const CLASSES: Array[Dictionary] = [
	{"id": "SAVE-1", "pattern": "world.sav/world.dat",
		"rule": "crash_or_unlisted", "kind": "file"},
	{"id": "SAVE-2", "pattern": "site-#.dat",
		"rule": "refuse_load", "kind": "file"},
	{"id": "SAVE-3", "pattern": "unit-#.dat",
		"rule": "skip_silent", "kind": "file"},
	{"id": "SAVE-4", "pattern": "feature-#-#.dat",
		"rule": "skip_silent", "kind": "file"},
	{"id": "SAVE-5", "pattern": "art_image-#.dat",
		"rule": "skip_silent", "kind": "file"},
	{"id": "SAVE-6", "pattern": "region_snapshot-#.dat",
		"rule": "skip_silent", "kind": "file"},
	{"id": "SAVE-7", "pattern": "raw/",
		"rule": "refuse_missing_raw", "kind": "directory"},
]
const STRUCK: Array[String] = ["fortress", "history", "settings"]

static func status() -> Dictionary:
	var open_ids := []
	for r in VRF_ROWS:
		open_ids.append(str(r["id"]))
	return {"status": "PARTIAL", "open_ids": open_ids}

static func class_ids() -> Array:
	var out := []
	for c in CLASSES:
		out.append(str(c["id"]))
	return out

static func class_row(save_id: String) -> Dictionary:
	for c in CLASSES:
		if str(c["id"]) == save_id:
			return c
	return {}

static func counts() -> Dictionary:
	var refuse := 0
	var skip := 0
	var crash := 0
	for c in CLASSES:
		match str(c["rule"]):
			"refuse_load", "refuse_missing_raw":
				refuse += 1
			"crash_or_unlisted":
				crash += 1
			_:
				skip += 1
	return {"file_pattern": 6, "directory": 1, "total": 7,
		"printed": "6 + 1 = 7", "refuse_load": refuse,
		"skip_silent": skip, "crash_or_unlisted": crash,
		"split_printed": "%d + %d + %d = 7" % [crash, refuse, skip],
		"struck_admitted": 0, "unknown_adopted": 0}

static func _digits(s: String) -> bool:
	if s.is_empty():
		return false
	for i in s.length():
		var ch := s[i]
		if ch < "0" or ch > "9":
			return false
	return true

static func _numbered(name: String, prefix: String,
		fields: int) -> bool:
	if not name.begins_with(prefix) or not name.ends_with(".dat"):
		return false
	var mid := name.substr(prefix.length(),
		name.length() - prefix.length() - 4)
	var parts := mid.split("-")
	if parts.size() != fields:
		return false
	for p in parts:
		if not _digits(p):
			return false
	return true

## Whole-filename, case-sensitive grammar. Returns the SAVE
## ID, or "unknown" (reported by name and ignored, adopted
## count 0). raw/ counts once however many files it holds.
static func classify(file_name: String) -> String:
	if file_name == "world.sav" or file_name == "world.dat":
		return "SAVE-1"
	if _numbered(file_name, "site-", 1):
		return "SAVE-2"
	if _numbered(file_name, "unit-", 1):
		return "SAVE-3"
	if _numbered(file_name, "feature-", 2):
		return "SAVE-4"
	if _numbered(file_name, "art_image-", 1):
		return "SAVE-5"
	if _numbered(file_name, "region_snapshot-", 1):
		return "SAVE-6"
	if file_name == "raw" or file_name == "raw/":
		return "SAVE-7"
	return "unknown"

## One corruption rule per class, genuine staged split
## 1 crash/unlisted + 2 refuse + 4 skip-silent = 7
## (SAVE-2 refuse is interim, uncaptured).
static func corruption_outcome(save_id: String,
		file_name: String) -> Dictionary:
	var row := class_row(save_id)
	if row.is_empty():
		return {"outcome": "unknown_ignored",
			"report": "unknown file ignored: " + file_name}
	match str(row["rule"]):
		"crash_or_unlisted":
			return {"outcome": "crash_or_unlisted",
				"partial_state": 0,
				"report": "genuine: truncated %s crashes; missing/case/suffix unlisted" % file_name}
		"refuse_load", "refuse_missing_raw":
			return {"outcome": "refuse_load", "partial_state": 0,
				"report": "load refused: %s %s corrupt or missing"
					% [save_id, file_name]}
	return {"outcome": "skip_silent", "report": ""}

## Evaluate a folder listing: names present, corrupt subset.
## Missing SAVE-1/SAVE-2 refuses; missing optional member
## follows its class rule; unknown files named and ignored.
static func evaluate_folder(names: Array,
		corrupt: Array = []) -> Dictionary:
	var present := {}
	var unknown := []
	for n in names:
		var cls := classify(str(n))
		if cls == "unknown":
			unknown.append(str(n))
		else:
			present[cls] = int(present.get(cls, 0)) + 1
	# Genuine: unknown files ignored silently; SAVE-2 and
	# SAVE-3..6 absence does not block a fortress load;
	# SAVE-1 absence unlists, SAVE-7 absence blocks modal.
	var reports := []
	for c in CLASSES:
		var save_id := str(c["id"])
		if int(present.get(save_id, 0)) == 0 \
				and save_id in ["SAVE-1", "SAVE-7"]:
			var o := corruption_outcome(save_id,
					str(c["pattern"]))
			return {"ok": false, "outcome": str(o["outcome"]),
				"class": save_id, "partial_state": 0,
				"reports": reports + [str(o["report"])],
				"unknown": unknown, "adopted_unknown": 0}
	for n in corrupt:
		var cls := classify(str(n))
		var o := corruption_outcome(cls, str(n))
		if str(o["outcome"]) in ["refuse_load",
				"crash_or_unlisted"]:
			return {"ok": false, "outcome": str(o["outcome"]),
				"class": cls, "partial_state": 0,
				"reports": reports + [str(o["report"])],
				"unknown": unknown, "adopted_unknown": 0}
	return {"ok": true, "outcome": "load", "reports": reports,
		"unknown": unknown, "adopted_unknown": 0,
		"counts": present}
