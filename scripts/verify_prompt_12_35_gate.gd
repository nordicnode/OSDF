extends SceneTree
## Prompt 12.35 gate. PASS PARTIAL only:
## VERIFY-29.3-coalescing-key open.
const Owner := preload("res://scripts/announcement_coalescing.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 9, "census 9 classes")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled " + r["class"])
	# genuine pins: capture + labels/flags only
	check(Owner.GENUINE["same_speaker_text_separate_runs"], "x395/x20 separate runs")
	check(Owner.GENUINE["badge_right_aligned_xn_list"], "badge x<N> pinned")
	check(Owner.GENUINE["zoom_to_unit_footer"], "zoom to unit")
	check(Owner.GENUINE["cancel_job_display_only"], "cancel display only")
	check(not Owner.GENUINE["per_class_key_evidenced"], "key interim")
	check(not Owner.GENUINE["eviction_evidenced"], "eviction interim")
	# full tuple, channels cited never redefined
	for cls in Owner.CLASSES:
		var r := Owner.row(cls)
		check(r["ok"], "row " + cls)
		for k in ["source", "channel", "range", "occlusion", "eligible", "delay", "failure"]:
			check(r.has(k), "tuple " + cls + " " + k)
		check(r["range"].contains("12.33 cited"), "range cited " + cls)
		check(r["key"].contains("source"), "never text-only " + cls)
	# Check leg: identical text, three distinct speakers
	var three := Owner.coalesce([
		{"class": "cancellation", "text": "cancels Plant Seeds: Forbidden area.", "source_id": "u1", "place": "farm"},
		{"class": "cancellation", "text": "cancels Plant Seeds: Forbidden area.", "source_id": "u2", "place": "farm"},
		{"class": "cancellation", "text": "cancels Plant Seeds: Forbidden area.", "source_id": "u3", "place": "farm"}])
	check(three["ok"] and three["rows"].size() == 3, "distinct speakers never merge")
	for r in three["rows"]:
		check(r["count"] == 1 and r["badge"] == "", "no shared badge")
	# Check leg: one speaker repeating, run broken, repeats again
	var lines := []
	for i in 20:
		lines.append({"class": "cancellation", "text": "cancels Seek Infant: Infant inaccessible.", "source_id": "u9", "place": "nursery"})
	lines.append({"class": "cancellation", "text": "cancels Plant Seeds: Forbidden area.", "source_id": "u1", "place": "farm"})
	for i in 395:
		lines.append({"class": "cancellation", "text": "cancels Seek Infant: Infant inaccessible.", "source_id": "u9", "place": "nursery"})
	var rep := Owner.coalesce(lines)
	check(rep["rows"].size() == 3, "non-consecutive runs stay separate")
	check(rep["rows"][0]["badge"] == "x20", "badge x20")
	check(rep["rows"][2]["badge"] == "x395", "badge x395")
	check(rep["rows"][0]["source_id"] == "u9" and rep["rows"][2]["source_id"] == "u9", "source intact both runs")
	# name string never keys: same id merges, place splits cancellation
	var place := Owner.coalesce([
		{"class": "cancellation", "text": "cancels Dig.", "source_id": "u1", "place": "a"},
		{"class": "cancellation", "text": "cancels Dig.", "source_id": "u1", "place": "b"}])
	check(place["rows"].size() == 2, "cancellation key includes place")
	# alert letter resolves to its own line/source only
	var ok_letter := Owner.resolve_letter(three["rows"], 1, "u2")
	check(ok_letter["ok"] and ok_letter["row"]["source_id"] == "u2", "letter resolves own source")
	check(not Owner.resolve_letter(three["rows"], 1, "u3")["ok"], "letter never same-text successor")
	check(not Owner.resolve_letter(three["rows"], 99, "u1")["ok"], "letter target gone refused")
	# displaced recovery: repeats evict before sole-record lines
	var rec := Owner.recover(rep["rows"], 2)
	check(rec["ok"] and rec["kept"].size() == 2 and rec["tombstone_evicted"] == 1, "eviction tombstone")
	check(rec["kept"][0]["source_id"] == "u1", "sole-record line kept over repeat")
	var rec_all := Owner.recover(rep["rows"], 3)
	check(rec_all["kept"].size() == 3 and rec_all["tombstone_evicted"] == 0, "all recoverable within capacity")
	# refusals
	check(not Owner.row("bogus")["ok"], "unknown class row refused")
	check(not Owner.coalesce([{"class": "bogus", "text": "x", "source_id": "u1"}])["ok"], "unknown class refused")
	check(not Owner.coalesce([{"class": "death", "text": "x", "source_id": ""}])["ok"], "missing source identity refused")
	check(not Owner.recover(rep["rows"], -1)["ok"], "negative capacity refused")
	if fails == 0:
		print("verify_prompt_12_35_gate PASS PARTIAL census=9 VERIFY-29.3-coalescing-key open")
		quit(0)
	else:
		print("verify_prompt_12_35_gate FAIL count=", fails)
		quit(1)
