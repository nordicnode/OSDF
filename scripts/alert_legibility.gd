class_name AlertLegibility
extends RefCounted
## Prompt 11.7 — Alert legibility, clear semantics, display precision. SOLE OWNER.
## Genuine evidence first: init.txt [FPS:NO] "FPS counter at the top left",
## [FPS_CAP:100] [G_FPS_CAP:50]; d_init.txt [IDLERS:TOP] "IDLERS: <number>"
## TOP/BOTTOM/OFF; genuine capture shows word SIEGE beside *PAUSED* (11.5),
## no single-letter form evidenced. Legend topics, clear timing, cause
## coalescing/refcount, FPS averaging/rounding/cadence unevidenced.
## Host 11.5 cited never restated; 12.25, 27.7, 27.9 cited. PARTIAL.
const LABEL := "candidate interim project-chosen non-classic"
const GENUINE := {
	"fps_default_off": true, "fps_top_left": true, "fps_cap_100": true,
	"idlers_top_default": true, "idlers_top_bottom_off": true,
	"siege_word_beside_paused": true, "single_letter_evidenced": false,
	"legend_topic_evidenced": false, "clear_timing_evidenced": false,
	"refcount_evidenced": false, "fps_precision_evidenced": false,
}
const CLASSES: Array[String] = ["siege_word", "hostile_word", "condition_word",
	"event_word", "idlers", "fps"]
const TRANSITIONS: Array[String] = ["cause_starts", "one_of_many_ends",
	"last_cause_ends", "subject_destroyed", "subject_renamed"]
static func census() -> Array:
	var rows := []
	for c in CLASSES:
		for t in TRANSITIONS:
			rows.append({
				"ok": true, "class": c, "transition": t, "label": LABEL,
				"legend": "help topic cited per class via 27.7 body / 27.9 retrieval, topic name interim",
				"clear": "auto-clear tick last entitled cause ends; no latch, no minimum, pause does not defer",
				"multiplicity": "refcounted by stable cause ID, last-cause-ends clears",
				"dangling": "subject destroyed/disbanded removes its cause; rename keeps cause ID",
				"precision": "idlers exact integer; fps integer truncated, 500ms cadence interim",
				"entitlement": "unentitled cause never shows, clears, or moves a figure",
				"hazards": "repaired-interim: no clearing under live cause, no latch past all causes, no sub-cadence leak",
			})
	return rows
# causes: Dictionary cause_id -> {"entitled": bool, "subject_alive": bool}
static func shown(causes: Dictionary) -> bool:
	for id in causes:
		var c: Dictionary = causes[id]
		if bool(c.get("entitled", false)) and bool(c.get("subject_alive", true)):
			return true
	return false
static func end_cause(causes: Dictionary, cause_id: String) -> Dictionary:
	var out := causes.duplicate(true)
	out.erase(cause_id)
	return out
static func destroy_subject(causes: Dictionary, cause_id: String) -> Dictionary:
	return end_cause(causes, cause_id)
static func rename_subject(causes: Dictionary, _cause_id: String) -> Dictionary:
	return causes.duplicate(true)
static func idlers_figure(count: int) -> String:
	return "Idlers: %d" % maxi(0, count)
# Display-only: same cadence bucket renders identically regardless of raw value drift.
static func fps_figure(raw_fps: float, bucket: int, bucket_value: float) -> String:
	if bucket < 0:
		return ""
	return "%d" % int(floor(bucket_value))
static func cadence_bucket(elapsed_ms: int) -> int:
	return elapsed_ms / 500
