class_name AnnouncementCoalescing
extends RefCounted
## Prompt 12.35 — Announcement flood identity: coalescing
## keys and displaced-line recovery. SOLE OWNER of speaker
## and source identity preservation under flooding and
## coalescing. 12.25 displacement/alert letters and 12.33
## channel rows cited, never restated.
## Genuine evidence first: capture 16-announcements.png
## pins identical speaker+text as SEPARATE x395 and x20
## rows (non-consecutive runs never merge globally),
## count badge right-aligned 'x<N>' in the announcements
## list, 'z: Zoom to unit' footer (attribution is
## actionable); announcements.txt:117 CANCEL_JOB:A_D:D_D,
## :191 CITIZEN_TANTRUM:A_D:D_D, :107 BERSERK_CITIZEN
## A_D:D_D:P:R pin labels/flags only. Per-class key,
## run-vs-window scope, bottom-line badge, cap/overflow,
## displacement attribution and eviction unevidenced.
## Every row prints the full tuple: speaker/source,
## channel, range/occlusion (12.33 cited), eligible
## audience, delay, comprehension/failure form. PARTIAL
## under VERIFY-29.3-coalescing-key.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-29.3-coalescing-key"
const GENUINE := {
	"same_speaker_text_separate_runs": true,
	"badge_right_aligned_xn_list": true,
	"zoom_to_unit_footer": true,
	"cancel_job_display_only": true,
	"tantrum_display_only": true,
	"berserk_pause_recenter": true,
	"per_class_key_evidenced": false,
	"run_vs_window_scope_evidenced": false,
	"bottom_line_badge_evidenced": false,
	"badge_cap_evidenced": false,
	"displacement_attribution_evidenced": false,
	"eviction_evidenced": false,
}
# Interim per-class key, tied to VERIFY row, never classic.
# Distinct speakers NEVER merge under a text-only key; no
# class row rules text-only merging, so no attribution
# loss is printed as accepted anywhere. Source keyed by
# stable identity, never name string. Scope: consecutive
# run only interim (capture rules out global merging).
const CLASSES := {
	"siege": {"key": "class+text+source", "place": false},
	"berserk": {"key": "class+text+source", "place": false},
	"death": {"key": "class+text+source", "place": false},
	"tantrum": {"key": "class+text+source", "place": false},
	"mood": {"key": "class+text+source", "place": false},
	"missing": {"key": "class+text+source", "place": false},
	"arrival": {"key": "class+text+source", "place": false},
	"season": {"key": "class+text+source", "place": false},
	"cancellation": {"key": "class+text+source+place", "place": true},
}

static func row(cls: String) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown announcement class"}
	return {"ok": true, "class": cls,
		"source": "stable source identity, never name string interim",
		"channel": "12.33 cited, not redefined",
		"range": "12.33 cited, not redefined",
		"occlusion": "12.33 cited, not redefined",
		"eligible": "player announcements list; audience per 12.31 cited",
		"delay": "none added by coalescing interim",
		"key": CLASSES[cls]["key"], "scope": "consecutive run interim",
		"badge": "right-aligned x<N> list pinned; bottom-line same form interim, no cap interim badge widens",
		"badge_counts": "repeat acts by the one keyed source in the run; several speakers never share a badge interim",
		"displaced": "speaker, source and place kept in list interim; alert letter (12.25 cited) bound to line identity+source, never same-text successor",
		"recovery": "displaced lines recoverable in list with source intact interim; eviction drops oldest repeats before sole-record lines, evicted count kept as tombstone interim",
		"failure": "identity unrecoverable or letter reassigned: defect, never silent interim",
		"label": LABEL, "verify": VERIFY}

static func _key_of(line: Dictionary) -> String:
	var k := "%s|%s|%s" % [line["class"], line["text"], line["source_id"]]
	if CLASSES[line["class"]]["place"]:
		k += "|" + str(line.get("place", ""))
	return k

# lines: [{class, text, source_id, place?}] in arrival
# order. Consecutive same-key lines merge into one row
# with count badge; any intervening line breaks the run
# (capture x395/x20). Distinct source_id never merges
# even with identical text and identical name.
static func coalesce(lines: Array) -> Dictionary:
	var rows := []
	for line in lines:
		if line.get("class", "") not in CLASSES:
			return {"ok": false, "reason": "unknown announcement class"}
		if str(line.get("source_id", "")) == "":
			return {"ok": false, "reason": "source identity required, name string never keys"}
		var k := _key_of(line)
		if rows.size() > 0 and rows[-1]["key"] == k:
			rows[-1]["count"] += 1
		else:
			rows.append({"key": k, "class": line["class"],
				"text": line["text"], "source_id": line["source_id"],
				"place": line.get("place", ""), "count": 1,
				"line_id": rows.size()})
	for r in rows:
		r["badge"] = "x%d" % r["count"] if r["count"] > 1 else ""
	return {"ok": true, "rows": rows, "label": LABEL, "verify": VERIFY}

# Alert letter assignment itself is 12.25 cited; here the
# letter binds to line_id+source_id and resolves only to
# that row, never to a later same-text row.
static func resolve_letter(rows: Array, line_id: int, source_id: String) -> Dictionary:
	for r in rows:
		if r["line_id"] == line_id and r["source_id"] == source_id:
			return {"ok": true, "row": r, "label": LABEL, "verify": VERIFY}
	return {"ok": false, "reason": "letter target gone; never reassigned to same-text successor interim"}

# Displaced rows stay recoverable with source intact.
# Eviction interim: oldest repeat rows (count>1) evict
# before sole-record rows (count==1); evicted rows leave
# a tombstone count, never vanish without trace.
static func recover(rows: Array, capacity: int) -> Dictionary:
	if capacity < 0:
		return {"ok": false, "reason": "negative capacity refused"}
	var kept := rows.duplicate()
	var evicted := 0
	while kept.size() > capacity:
		var idx := -1
		for i in kept.size():
			if kept[i]["count"] > 1:
				idx = i
				break
		if idx == -1:
			idx = 0
		kept.remove_at(idx)
		evicted += 1
	return {"ok": true, "kept": kept, "tombstone_evicted": evicted,
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for cls in CLASSES:
		var r := row(cls)
		rows.append({"ok": true, "class": cls, "key": r["key"],
			"scope": r["scope"], "label": LABEL, "verify": VERIFY})
	return rows
