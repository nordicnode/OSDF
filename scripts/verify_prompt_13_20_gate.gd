extends SceneTree
## Prompt 13.20 gate PASS PARTIAL VERIFY-117-01-F18-13-20-precedence
const Owner = preload("res://scripts/report_retention_precedence.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["fortress_report_pin_evidenced", "zoom_protection_evidenced", "recency_protection_evidenced", "unread_protection_evidenced", "retention_cap_evidenced", "precedence_rank_evidenced", "stacking_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association", "ucr_a_no_create", "reports_bind_r", "announce_zoom_binds", "adventure_log_pin_only"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for c in Owner.CLASSES:
		for p in Owner.PRESSURES:
			var r: Dictionary = Owner.row(c, p)
			n += 1
			if not r["ok"] or not r["classic"]: fails.append("row " + c + " " + p)
			for f in ["rank_composition", "exemption_scope", "exemption_duration", "lawful_tie_break", "loser_fate", "evaluation_order", "feedback_surface", "dangling_reference"]:
				if not r.has(f) or String(r[f]) == "": fails.append("tuple " + c + " " + p + " " + f)
	if n != 15 or Owner.census()["rows"] != 15: fails.append("census")
	for c in Owner.NON_CLASSIC:
		if Owner.row(c, "cap_reached")["ok"]: fails.append("non-classic refused " + c)
	if Owner.row("ucr_associated", "siege")["ok"]: fails.append("unknown pressure refused")
	if Owner.row("siege", "cap_reached")["ok"]: fails.append("unknown class refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	# Total order: rank wins, oldest loses at equal rank, id breaks ties,
	# insertion order irrelevant, stacking is max-only.
	var reports := [
		{"id": "old-ucr", "classes": ["ucr_associated"], "age": 90},
		{"id": "young-plain", "classes": ["unassociated"], "age": 1},
		{"id": "mid-ucra", "classes": ["ucr_a_associated", "unassociated"], "age": 5},
		{"id": "young-ucr", "classes": ["ucr_associated"], "age": 2},
	]
	var s: Dictionary = Owner.survivors(reports, 2)
	if s["survivors"] != ["young-ucr", "old-ucr"] or s["losers"] != ["mid-ucra", "young-plain"]: fails.append("survivor order " + str(s))
	var shuffled: Array = reports.duplicate()
	shuffled.reverse()
	if Owner.survivors(shuffled, 2)["survivors"] != s["survivors"]: fails.append("insertion order leaked")
	if Owner.survivors(reports, 0)["survivors"] != []: fails.append("cap zero")
	if Owner.survivors([{"id": "x", "classes": ["fortress_pin"], "age": 0}], 1)["ok"]: fails.append("pin refused in survivors")
	if Owner.survivors([{"id": "", "classes": ["unassociated"], "age": 0}], 1)["ok"]: fails.append("empty id refused")
	if fails.is_empty(): print("verify_prompt_13_20_gate PASS PARTIAL census rows 15 VERIFY-117-01-F18-13-20-precedence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
