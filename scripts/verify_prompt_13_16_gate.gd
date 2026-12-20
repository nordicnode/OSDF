extends SceneTree
## Prompt 13.16 gate PASS PARTIAL VERIFY-113-01-F18-13-16-expiry-cleanup
const Owner = preload("res://scripts/report_expiry_cleanup.gd")
func _row(id: int, read: bool = false, unique: bool = false) -> Dictionary:
	return {"id": id, "read": read, "unique": unique, "refs": ["unit:u%d" % id]}
func _init() -> void:
	var fails: Array = []
	for k in ["expiry_cause_evidenced", "unread_aggregation_evidenced", "bookmark_evidenced", "protected_class_evidenced", "row_disappearance_evidenced", "dead_subject_form_evidenced", "slot_reuse_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["token_count_339", "flags_display_pause_recenter_ucr_only", "announce_reports_binds", "announce_zoom_binds", "capture16_pages_retained_xn", "capture17_flat_enter_view", "selection_arrow_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	for s in Owner.TABLE:
		var r: Dictionary = Owner.row(s)
		for f in ["fate", "order", "selection", "zoom", "unread", "source", "channel", "range_occlusion", "perceiver", "delay", "failure_form"]:
			if not r.has(f) or String(r[f]) == "": fails.append("tuple " + s + " " + f)
	if Owner.row("bookmark_expiry")["ok"]: fails.append("unknown cause refused")
	if Owner.census()["causes"] != 4 or Owner.census()["reference_classes"] != 4: fails.append("census")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	# Expiry: unread decremented once, never negative; unique row
	# tombstones, ordinary row counted trace only; survivors keep state.
	var rows: Array = [_row(1), _row(2, true), _row(3, false, true), _row(4)]
	var e: Dictionary = Owner.expire(rows, [1, 3], 4, 4)
	if e["survivors"].size() != 2 or int(e["unread_before"]) != 3 or int(e["unread_after"]) != 1: fails.append("unread decrement once")
	if e["tombstones"].size() != 1 or int(e["tombstones"][0]["id"]) != 3: fails.append("unique tombstone only")
	if int(e["selected_id"]) != 4 or int(e["zoom_id"]) != 4: fails.append("surviving selection/zoom stand")
	# Selected row expires: retarget next neighbour, else previous,
	# else none; zoom on expired row cleared, never dangling.
	var e2: Dictionary = Owner.expire(rows, [2], 2, 2)
	if int(e2["selected_id"]) != 3 or int(e2["zoom_id"]) != -1: fails.append("selection retarget next, zoom cleared")
	var e3: Dictionary = Owner.expire(rows, [4], 4, -1)
	if int(e3["selected_id"]) != 3: fails.append("selection retarget previous")
	var e4: Dictionary = Owner.expire(rows, [1, 2, 3, 4], 2, 2)
	if int(e4["selected_id"]) != -1 or int(e4["unread_after"]) != 0 or e4["survivors"].size() != 0: fails.append("all expired: no selection, count zero not negative")
	# Read row expiry does not decrement; double-expire cannot
	# double-decrement (id listed once in survivors computation).
	var e5: Dictionary = Owner.expire(rows, [2, 2], -1, -1)
	if int(e5["unread_after"]) != 3: fails.append("read expiry no decrement")
	# Mirror case: subject deleted first, per reference class.
	for c in ["unit", "item", "place", "speaker"]:
		var live: Dictionary = Owner.reference_fate(c, false)
		var dead: Dictionary = Owner.reference_fate(c, true)
		if not live["zoom_allowed"] or dead["zoom_allowed"]: fails.append("zoom fate " + c)
		if live["keeps_alive"] or dead["keeps_alive"]: fails.append("reference never keeps alive " + c)
		if String(dead["form"]) != "text only interim": fails.append("dead subject text only " + c)
	if Owner.reference_fate("bookmark", true)["ok"]: fails.append("unknown reference class refused")
	# Slot reuse: fresh row, no inherited refs/unread/selection, no
	# resurrection of the expired report by a later same-subject event.
	var s: Dictionary = Owner.reuse_slot(99, "u1")
	if not s["ok"] or s["refs"].size() != 0 or s["selected"] or s["resurrected"] or int(s["id"]) == 1: fails.append("slot reuse fresh")
	if Owner.reuse_slot(100, "")["ok"]: fails.append("empty subject refused")
	if fails.is_empty(): print("verify_prompt_13_16_gate PASS PARTIAL census causes 4 reference_classes 4 VERIFY-113-01-F18-13-16-expiry-cleanup"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
