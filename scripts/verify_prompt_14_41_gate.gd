extends SceneTree
## Prompt 14.41 gate PASS PARTIAL VERIFY-207-01-F18-14-41-aging
const Owner = preload("res://scripts/scheduler_aging_precedence.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["scheduler_aging_evidenced", "aging_ceiling_evidenced", "exempt_class_evidenced", "tie_at_cap_evidenced", "starvation_bound_evidenced", "evaluation_moment_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["fps_cap_100_evidenced", "g_fps_cap_50_evidenced", "designation_priority_1_7_strict_evidenced", "designation_default_4_evidenced", "low_priority_starves_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["claimant_census", "precedence_tuple", "aging_ceiling", "exemption_scope", "equal_rank_tie", "evaluation_order", "loser_fate", "hazard_labelling", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 51 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 3: fails.append("census")
	# Ceiling ruling interim: no non-exempt class reaches exempt base 90.
	for s in Owner.SURFACES:
		if s != "flee_combat" and Owner.effective_rank(s, 100000000) >= 90: fails.append("ceiling below exempt interim " + s)
	if Owner.effective_rank("routine_work", 100000000) != 89: fails.append("routine bounded 89 interim")
	if Owner.effective_rank("fluids_temperature", 100000000) != 89: fails.append("fluids bounded 89 interim")
	if Owner.effective_rank("stockpile_location", 100000000) != 35: fails.append("stockpile ceiling 35 interim")
	if Owner.effective_rank("flee_combat", 100000000) != 100: fails.append("flee ceiling 100 interim")
	# Aging formula shape cited from 14.17: base + floor(waited/period).
	if Owner.effective_rank("routine_work", 0) != 20: fails.append("fresh base interim")
	if Owner.effective_rank("routine_work", 9) != 20: fails.append("partial period zero interim")
	if Owner.effective_rank("routine_work", 10) != 21: fails.append("one period interim")
	if Owner.effective_rank("pathing", 100) != 80: fails.append("pathing cap interim")
	if Owner.effective_rank("retired_class", 10) != -1: fails.append("unknown class refused rank")
	if Owner.effective_rank("pathing", -1) != -1: fails.append("negative wait refused")
	# Overtaking interim: aged bulk passes non-exempt, never exempt.
	if not Owner.may_overtake("routine_work", "job_assignment", 1000): fails.append("aged routine overtakes job interim")
	if Owner.may_overtake("routine_work", "flee_combat", 100000000): fails.append("aged routine never overtakes exempt interim")
	if Owner.may_overtake("fluids_temperature", "flee_combat", 100000000): fails.append("aged fluids never overtakes exempt interim")
	if not Owner.may_overtake("stockpile_location", "routine_work", 100000000): fails.append("stockpile ceiling above routine base interim")
	if Owner.may_overtake("stockpile_location", "job_assignment", 100000000): fails.append("stockpile ceiling below job base interim")
	if Owner.EXEMPT_OUTSIDE.size() != 3: fails.append("exempt outside census interim")
	# Tie at cap interim: older enqueue, then stable identifier.
	if Owner.tie_winner({"id": 7, "enqueue": 100}, {"id": 3, "enqueue": 50}) != 3: fails.append("tie older enqueue interim")
	if Owner.tie_winner({"id": 7, "enqueue": 50}, {"id": 3, "enqueue": 50}) != 3: fails.append("tie stable identifier interim")
	if Owner.tie_winner({"id": 3, "enqueue": 50}, {"id": 7, "enqueue": 50}) != 3: fails.append("tie order invariant interim")
	if Owner.tie_winner({"id": 3}, {"id": 7, "enqueue": 50}) != -1: fails.append("malformed tie refused")
	for s in ["pathing", "job_assignment", "stockpile_location"]:
		if Owner.row(s, "exemption_scope")["reachable"]: fails.append("exemption impossible interim " + s)
	if Owner.row("routine_work", "aging_ceiling")["behaviour"] == Owner.row("routine_work", "exemption_scope")["behaviour"]: fails.append("ceiling distinct from exemption")
	if Owner.row("retired_class", "claimant_census")["ok"]: fails.append("unknown class refused")
	if Owner.row("pathing", "queue_order")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean aging precedence")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_41_gate PASS PARTIAL census rows 54 reachable 51 VERIFY-207-01-F18-14-41-aging"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
