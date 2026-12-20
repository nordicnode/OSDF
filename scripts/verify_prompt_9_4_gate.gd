extends SceneTree
## Prompt 9.4 gate PASS PARTIAL.
const Owner := preload("res://scripts/rect_designation_geometry.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 16: fails.append("census")
	for r in rows:
		if not r["ok"] or not str(r["geometry"]).contains("inclusive") \
				or not str(r["clamp"]).contains("never wrap") \
				or not str(r["hazards"]).contains("repaired-interim") \
				or r["label"] != Owner.LABEL:
			fails.append("row " + str(r.get("case", "?")))
	if not Owner.GENUINE["designate_key_d"] \
			or Owner.GENUINE["rectangle_geometry_evidenced"]:
		fails.append("genuine pin")
	var b := [0, 0, 47, 47]
	# four drag directions identical set, inclusive corners
	var a = Owner.rect(10, 10, 13, 12, b, 5)
	for d in [[13, 10, 10, 12], [10, 12, 13, 10], [13, 12, 10, 10]]:
		if Owner.rect(d[0], d[1], d[2], d[3], b, 5)["tiles"] != a["tiles"]:
			fails.append("direction set differs")
	if a["width"] != 4 or a["height"] != 3 or a["count"] != 12:
		fails.append("inclusive count")
	if [10, 10, 5] not in a["tiles"] or [13, 12, 5] not in a["tiles"]:
		fails.append("corner tile missing")
	# single tile
	var s = Owner.rect(7, 7, 7, 7, b, 5)
	if s["count"] != 1: fails.append("single tile")
	# per-axis clamp, no wrap
	var e = Owner.rect(45, 10, 60, 12, b, 5)
	if e["width"] != 3 or e["height"] != 3 or e["count"] != 9:
		fails.append("east clamp")
	for t in e["tiles"]:
		if t[0] < 0 or t[0] > 47: fails.append("wrapped tile")
	var corner = Owner.rect(-5, -5, 2, 2, b, 5)
	if corner["count"] != 9: fails.append("corner clamp")
	# entirely outside = empty, no sliver
	var out = Owner.rect(50, 50, 60, 60, b, 5)
	if not out["empty"] or out["count"] != 0 or out["form"] != "empty":
		fails.append("entirely outside not empty")
	var out2 = Owner.rect(-10, 10, -1, 12, b, 5)
	if not out2["empty"]: fails.append("west outside sliver")
	# whole embark allowed, no cap
	if Owner.rect(0, 0, 47, 47, b, 5)["count"] != 2304:
		fails.append("whole embark capped")
	# shown count excludes unrevealed
	if Owner.shown_count(12, 500) != 12 or Owner.shown_count(12, 0) != 12:
		fails.append("shown count leaked")
	# fate
	if Owner.fate("release_outside")["designate"] != "clamped_rectangle":
		fails.append("release fate")
	if Owner.fate("cancel")["designate"] != "nothing":
		fails.append("cancel fate")
	if Owner.fate("nope")["ok"]: fails.append("unknown action accepted")
	if Owner.table_row("nope")["ok"]: fails.append("unknown case accepted")
	if Owner.rect(0, 0, 1, 1, [0, 0], 5)["ok"]:
		fails.append("bad bounds accepted")
	if fails.is_empty():
		print("verify_prompt_9_4_gate PASS PARTIAL census=16")
		quit(0)
	else:
		print("verify_prompt_9_4_gate FAIL ", fails)
		quit(1)
