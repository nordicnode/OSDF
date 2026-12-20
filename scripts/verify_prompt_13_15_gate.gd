extends SceneTree
## Prompt 13.15 gate PASS PARTIAL VERIFY-112-01-F18-13-15-speaker-unread
const Owner = preload("res://scripts/report_speaker_unread.gd")
func _row(id: int, text: String, speaker: String, read: bool = false, unique: bool = false) -> Dictionary:
	return {"id": id, "text": text, "speaker_id": speaker, "read": read, "unique": unique, "entitled": true, "evicted": false, "tombstoned": false}
func _init() -> void:
	var fails: Array = []
	for k in ["unread_badge_evidenced", "unread_group_evidenced", "read_marking_evidenced", "mark_read_bind_evidenced", "ghost_accusation_type", "collapse_key_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["token_count_339", "routing_header_only", "new_demand_dd", "new_mandate_dd", "announce_reports_binds", "announce_zoom_binds", "announcement_xn_collapse", "same_text_separate_rows", "reports_flat_uncollapsed"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	for s in Owner.TABLE:
		var r: Dictionary = Owner.row(s)
		for f in ["grouping_key", "collapse", "read_scope", "badge_counts", "source", "channel", "range_occlusion", "perceiver", "delay", "failure_form"]:
			if not r.has(f) or String(r[f]) == "": fails.append("tuple " + s + " " + f)
	if Owner.row("ghost_accusation")["ok"]: fails.append("unknown surface refused")
	if Owner.census()["surfaces"] != 3: fails.append("census")
	# Capture 16 form: consecutive identical text+speaker collapse xN;
	# same text after a different row is a separate row; distinct
	# speakers with identical text never merge.
	var rows: Array = [_row(1, "cancels: Forbidden area.", "u1"), _row(2, "cancels: Forbidden area.", "u1"), _row(3, "cancels: Forbidden area.", "u1"), _row(4, "other line", "u2"), _row(5, "cancels: Forbidden area.", "u1"), _row(6, "cancels: Forbidden area.", "u9")]
	var c: Dictionary = Owner.collapse_announcements(rows)
	if not c["ok"] or c["groups"].size() != 4: fails.append("collapse group count")
	else:
		if int(c["groups"][0]["count"]) != 3 or not String(c["groups"][0]["display"]).ends_with("x3"): fails.append("xN form")
		if int(c["groups"][2]["count"]) != 1 or String(c["groups"][3]["speaker_id"]) != "u9": fails.append("separate rows / distinct speaker")
	# Unique row never merges into a cleared group.
	var urows: Array = [_row(1, "demand", "noble1", true), _row(2, "demand", "noble1", false, true)]
	var uc: Dictionary = Owner.collapse_announcements(urows)
	if uc["groups"].size() != 2: fails.append("unique never merges")
	if Owner.collapse_announcements([{"id": 1, "text": "x", "speaker_id": ""}])["ok"]: fails.append("empty speaker refused")
	# Capture 17 form: reports flat, duplicate labels distinct subject IDs.
	var reps: Array = [{"id": 1, "text": "the Kea is fighting!", "subject_id": "kea1"}, {"id": 2, "text": "the Kea is fighting!", "subject_id": "kea2"}]
	var rr: Dictionary = Owner.report_rows(reps)
	if rr["rows"].size() != 2 or rr["rows"][0]["collapsed"] or rr["rows"][0]["subject_id"] == rr["rows"][1]["subject_id"]: fails.append("reports flat distinct")
	if Owner.report_rows([{"id": 1, "text": "x", "subject_id": ""}])["ok"]: fails.append("empty subject refused")
	# Read-marking scope: only displayed rows marked; below-fold and
	# arriving-while-open rows stay unread.
	var mrows: Array = [_row(1, "a", "u1"), _row(2, "b", "u1"), _row(3, "c", "u2")]
	var m: Dictionary = Owner.mark_read(mrows, [1])
	if not m["rows"][0]["read"] or m["rows"][1]["read"] or m["rows"][2]["read"]: fails.append("displayed-only read scope")
	# Badge: counts underlying unread entitled rows; merged members
	# count, evicted/tombstoned/hidden never move it; new speaker and
	# fresh unique demand re-light a cleared badge.
	var brows: Array = [_row(1, "a", "u1", true), _row(2, "a", "u1"), _row(3, "a", "u1")]
	var b: Dictionary = Owner.badge(brows)
	if int(b["unread_rows"]) != 2 or not b["lit"]: fails.append("badge counts members")
	var cleared: Array = [_row(1, "a", "u1", true)]
	if Owner.badge(cleared)["lit"]: fails.append("cleared badge dark")
	cleared.append(_row(2, "demand", "noble1", false, true))
	var nb: Dictionary = Owner.badge(cleared)
	if not nb["lit"] or int(nb["unread_unique"]) != 1 or int(nb["unread_speakers"]) != 1: fails.append("fresh demand re-lights")
	var hidden: Array = [_row(1, "a", "u1")]
	hidden[0]["entitled"] = false
	var evicted: Array = [_row(2, "a", "u1")]
	evicted[0]["tombstoned"] = true
	if int(Owner.badge(hidden)["unread_rows"]) != 0 or int(Owner.badge(evicted)["unread_rows"]) != 0: fails.append("hidden/tombstoned never count")
	if fails.is_empty(): print("verify_prompt_13_15_gate PASS PARTIAL census surfaces 3 VERIFY-112-01-F18-13-15-speaker-unread"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
