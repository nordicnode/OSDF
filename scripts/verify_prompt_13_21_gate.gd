extends SceneTree
## Prompt 13.21 gate PASS PARTIAL VERIFY-118-01-F18-13-21-protection-precedence
const Owner = preload("res://scripts/report_protection_precedence.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["unique_speech_protection_evidenced", "report_age_expiry_evidenced", "report_flood_eviction_evidenced", "report_aggregation_evidenced", "read_marking_evidenced", "protection_marker_evidenced", "evaluation_order_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["regular_conversation_a_d", "conflict_conversation_a_d_ucr_a", "demand_mandate_announcements", "crime_witness_box"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for c in Owner.CLASSES:
		for r in Owner.RULES:
			var row: Dictionary = Owner.row(c, r)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + c + " " + r)
			for f in ["verdict", "rank_composition", "exemption_scope", "exemption_duration", "lawful_tie_break", "loser_fate", "evaluation_order", "feedback_surface", "aggregation_form"]:
				if not row.has(f) or String(row[f]) == "": fails.append("tuple " + c + " " + r + " " + f)
			var want := "protection overrides interim" if Owner.PROTECTION_WINS.has(r) else "rule overrides protection interim"
			if row["verdict"] != want: fails.append("verdict " + c + " " + r)
	if n != 36 or Owner.census()["rows"] != 36: fails.append("census")
	if Owner.row("demand", "siege")["ok"]: fails.append("unknown rule refused")
	if Owner.row("siege", "age_expiry")["ok"]: fails.append("unknown class refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	# Live protection defeats expiry/eviction/aggregation/read-marking,
	# never explicit deletion or world end; lapse this tick survives
	# the tick with marker gone; after lapse the rule acts.
	for r in Owner.PROTECTION_WINS:
		var e: Dictionary = Owner.evaluate("demand", r, true, false)
		if e["outcome"] != "survives" or not e["marker"] or not e["findable"]: fails.append("live protection " + r)
		var l: Dictionary = Owner.evaluate("demand", r, false, true)
		if l["outcome"] != "survives" or l["marker"]: fails.append("lapse tick " + r)
		var a: Dictionary = Owner.evaluate("demand", r, false, false)
		if a["outcome"] != "rule_acts" or a["marker"]: fails.append("after lapse " + r)
	for r in Owner.RULE_WINS:
		var e2: Dictionary = Owner.evaluate("demand", r, true, false)
		if e2["outcome"] != "removed" or e2["marker"]: fails.append("overriding rule " + r)
	if Owner.evaluate("demand", "group_aggregation", false, false)["findable"] != true: fails.append("aggregation never hides")
	if Owner.evaluate("x", "age_expiry", true, false)["ok"]: fails.append("unknown evaluate refused")
	if fails.is_empty(): print("verify_prompt_13_21_gate PASS PARTIAL census rows 36 VERIFY-118-01-F18-13-21-protection-precedence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
