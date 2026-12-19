class_name AutosaveSlotsNaming
extends RefCounted

## Prompt 20.2 sole owner: autosave slots, AUTOBACKUP,
## save-folder naming.
##
## Exact-DF evidence first (genuine 0.47.05 data/init/
## d_init.txt, quoted): "AUTOSAVE can be set to NONE,
## SEASONAL or YEARLY. This updates your save at these
## intervals... You can set AUTOBACKUP to YES if you want
## the updated save to be copied to another folder so that
## you'll have several copies of your world at different
## times." Defaults [AUTOSAVE:NONE] [AUTOBACKUP:YES]
## [AUTOSAVE_PAUSE:NO] [INITIAL_SAVE:NO]
## [PAUSE_ON_LOAD:YES]; PAUSE_ON_LOAD:NO "remain in the
## saved pause state when you load".
## The spec interim table (default SEASONAL, SEMIANNUAL
## accepted, 3 rotating slots, region1-autosave-<slot>,
## region1-backup) is therefore struck, not built: no
## SEMIANNUAL/SEMIANNUALLY value exists in 0.47.05, the
## shipped default is NONE, autosave updates the active
## save in place, and AUTOBACKUP copies accumulate as
## dated sibling folders ("several copies... at different
## times"), not a fixed slot rotation. The dated pattern
## region#-year-month-day is the saved-game-folder lead;
## its exact zero-padding is unpinned behind the VERIFY
## row below, so this prompt reports PARTIAL.
## Prompt 20 owns the d_init parse/boundary trigger and
## Prompt 20.1 compression/failure, cited, never restated.

const ACCEPTED: Array[String] = ["NONE", "SEASONAL", "YEARLY"]
const SHIPPED_DEFAULT := "NONE"
const TICKS_PER_DAY := 1200
const DAYS_PER_MONTH := 28
const MONTHS_PER_YEAR := 12
const FORBIDDEN_SURFACES: Array[String] = [
	"autosave_indicator", "timeline_save", "thumbnail",
	"in_game_rename", "slot_browser",
]
const VRF_ROWS: Array = [
	{
		"id": "VRF-20.2-autobackup-folder-pattern",
		"owner": "20.2",
		"type": "verify-decision",
		"deadline": "before Prompt 23.1 is implemented",
		"interim": "candidate interim project-chosen non-classic; AUTOBACKUP copy folder is <folder>-<year>-<month>-<day> with 5-digit year and 2-digit month/day (genuine dated folders on disk: gen2-region6-01050-01-15, region2-00125-04-01), accumulating without a slot cap, listed in Load Game like any save folder; staged genuine seasonal firing not yet captured (VM genuine launch blocked on graphics libraries 2026-12-19)",
		"evidence": "genuine d_init AUTOBACKUP copy-to-another-folder/several-copies wording and NONE/SEASONAL/YEARLY values pinned; dated padded pattern from genuine save folders on disk; firing leg not staged",
	},
	{
		"id": "VRF-20.2-namespace-collisions",
		"owner": "20.2",
		"type": "verify-decision",
		"deadline": "before Prompt 20.3 is implemented",
		"interim": "candidate interim project-chosen non-classic; copy never overwrites a foreign folder (exists without our world record), skip plus report line; region number present on disk never reused (max+1); case-folded names collide; failure leaves prior copies byte-identical",
		"evidence": "Round-22 tuple; classic collision behaviour not staged",
	},
]

static func status() -> Dictionary:
	return {"status": "PARTIAL", "owner": "20.2", "verify": VRF_ROWS}

## Accepted-spellings table, pinned from genuine d_init.
## Every other spelling (SEMIANNUAL, SEMIANNUALLY,
## abbreviations) is errorlog-refused and falls back to
## the shipped default NONE, never silently accepted.
static func spelling_table() -> Array:
	return [
		{"value": "NONE", "fires_per_year": 0, "dates": [],
			"shipped_default": true, "status": "pinned genuine d_init"},
		{"value": "SEASONAL", "fires_per_year": 4,
			"dates": ["1 Granite", "1 Hematite", "1 Limestone", "1 Moonstone"],
			"shipped_default": false, "status": "pinned genuine d_init"},
		{"value": "YEARLY", "fires_per_year": 1, "dates": ["1 Granite"],
			"shipped_default": false, "status": "pinned genuine d_init"},
		{"value": "SEMIANNUAL/SEMIANNUALLY/other", "fires_per_year": 0,
			"dates": [], "shipped_default": false,
			"status": "refused, errorlog, fallback NONE"},
	]

static func resolve_spelling(raw: String) -> Dictionary:
	var val := raw.strip_edges().to_upper()
	if val in ACCEPTED:
		return {"ok": true, "value": val, "error": ""}
	return {"ok": false, "value": SHIPPED_DEFAULT,
		"error": "errorlog: AUTOSAVE:%s not classic 0.47.05 (NONE/SEASONAL/YEARLY), refused, fallback %s" % [val, SHIPPED_DEFAULT]}

## Folder naming table: one row per folder kind.
static func naming_table() -> Array:
	return [
		{"kind": "world/manual", "pattern": "region#",
			"starts": 1, "increments": "max present + 1, never reuses a present number",
			"exists": "skip to next number", "status": "pinned genuine capture Folder: region1"},
		{"kind": "autosave", "pattern": "same folder as active save (updates in place)",
			"starts": 0, "increments": "none, no separate slot",
			"exists": "n/a", "status": "pinned genuine d_init wording"},
		{"kind": "autobackup copy", "pattern": "<folder>-<year>-<month>-<day>",
			"starts": 0, "increments": "one dated copy per updated save, accumulates",
			"exists": "own copy replaced; foreign folder skipped with report",
			"status": "VERIFY VRF-20.2-autobackup-folder-pattern"},
		{"kind": "staging", "pattern": "current",
			"starts": 0, "increments": "none",
			"exists": "n/a", "status": "cited Prompt 20.7"},
	]

## In-game date of a record: start_year plus sim tick.
## 1200 ticks/day, 28 days/month, 12 months/year.
static func record_date(record: Dictionary) -> Dictionary:
	var sim: Dictionary = record.get("fortress_sim", {}) if record.get("fortress_sim") is Dictionary else {}
	var tick := int(sim.get("tick", 0))
	var day_index := tick / TICKS_PER_DAY
	return {
		"year": int(record.get("start_year", 0)) + day_index / (DAYS_PER_MONTH * MONTHS_PER_YEAR),
		"month": (day_index / DAYS_PER_MONTH) % MONTHS_PER_YEAR + 1,
		"day": day_index % DAYS_PER_MONTH + 1,
	}

static func autobackup_folder(folder: String, record: Dictionary) -> String:
	var d := record_date(record)
	return "%s-%05d-%02d-%02d" % [folder, int(d["year"]), int(d["month"]), int(d["day"])]

## Next world folder: max region number present + 1.
## A number present on disk is never reused, and a
## case-variant (Region3) counts as present.
static func next_region_folder(existing: Array) -> String:
	var folded: Dictionary = {}
	var top := 0
	for f in existing:
		var name := str(f)
		folded[name.to_lower()] = true
		var low := name.to_lower()
		if low.begins_with("region"):
			var rest := low.substr(6)
			# Dated copies region1-01053-01-01 do not claim a number.
			if rest.is_valid_int():
				top = maxi(top, int(rest))
	var n := top + 1
	while folded.has("region%d" % n):
		n += 1
	return "region%d" % n

## Collision ruling for writing a copy folder. Foreign =
## exists without our world record inside; never
## overwritten, skip plus report. Case-folded clash with
## a different existing name is also foreign.
static func copy_target_ruling(target: String, existing: Array, target_has_record: bool) -> Dictionary:
	for f in existing:
		var name := str(f)
		if name != target and name.to_lower() == target.to_lower():
			return {"ok": false, "action": "skip",
				"report": "AUTOBACKUP copy skipped: %s collides case-insensitively with existing folder %s; left untouched" % [target, name]}
	if target in existing and not target_has_record:
		return {"ok": false, "action": "skip",
			"report": "AUTOBACKUP copy skipped: %s already exists and is not a save folder we created; left untouched" % target}
	if target in existing:
		return {"ok": true, "action": "replace_own", "report": ""}
	return {"ok": true, "action": "create", "report": ""}

## Loading a dated AUTOBACKUP copy makes that folder the
## save target; the next copy is dated from the new state
## and never overwrites the just-saved folder itself.
static func save_target_after_load(loaded_folder: String) -> String:
	return loaded_folder

static func census() -> Array:
	var rows: Array = []
	for surface in ["title_start_playing", "load_game_list",
			"fortress_main", "esc_save_flow", "autosave_boundary"]:
		for event in ["manual_save", "autosave", "initial_save",
				"load_copy", "foreign_collision", "case_collision"]:
			rows.append({
				"surface": surface, "event": event,
				"naming": "region# / dated autobackup copy, no slots",
				"forbidden_absent": FORBIDDEN_SURFACES.duplicate(),
				"verify": "VRF-20.2-autobackup-folder-pattern",
			})
	return rows
