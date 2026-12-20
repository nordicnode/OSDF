extends SceneTree
## Prompt 14.31 gate PASS PARTIAL VERIFY-197-01-F18-14-31-ties
const Owner = preload("res://scripts/intent_tie_breaking.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["classic_tie_break_keys_evidenced", "distance_tie_key_evidenced", "skill_age_identity_tie_keys_evidenced", "classic_decision_stream_evidenced", "draw_count_per_tie_evidenced", "reproducibility_guarantee_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["store_dist_container_storing_evidenced", "path_cost_traffic_weights_evidenced", "fps_cap_100_evidenced", "g_fps_cap_50_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["equality_definition", "primary_key", "secondary_key", "final_breaker", "draw_count", "forbidden_breakers", "observable_consequence", "loser_fate", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 63 or reachable != 58 or Owner.census()["rows"] != 63 or Owner.census()["impossible"] != 5: fails.append("census")
	for s in Owner.SURFACES:
		if Owner.primary_key(s) == "" or Owner.secondary_key(s) == "" or Owner.final_breaker(s) == "" or Owner.loser_fate(s) == "": fails.append("keys interim " + s)
		var drawn: bool = Owner.final_breaker(s) == "heap_mechanics_equal_value"
		if Owner.row(s, "draw_count")["reachable"] != drawn: fails.append("draw count reachability " + s)
	if Owner.primary_key("worker_vs_worker") != "highest_application_value": fails.append("worker auction value pinned")
	if Owner.secondary_key("need_vs_job") != "need_before_job": fails.append("need secondary interim")
	if Owner.final_breaker("job_vs_job") != "deterministic_lowest_identity": fails.append("job final interim")
	if Owner.draws_for("worker_vs_worker", 2) != 0 or Owner.draws_for("worker_vs_worker", 5) != 0: fails.append("heap tie no draw")
	if Owner.draws_for("need_vs_need", 5) != 0: fails.append("deterministic no draws interim")
	if Owner.draws_for("retired_class", 3) != -1: fails.append("unknown class refused draws")
	var contenders := [{"id": 9, "primary": 3, "secondary": 1}, {"id": 4, "primary": 3, "secondary": 1}, {"id": 7, "primary": 5, "secondary": 0}]
	if Owner.resolve_deterministic(contenders) != 4: fails.append("deterministic winner interim")
	contenders.reverse()
	if Owner.resolve_deterministic(contenders) != 4: fails.append("insertion order cannot change winner")
	if Owner.resolve_deterministic([{"id": 2, "primary": 1, "secondary": 9}, {"id": 3, "primary": 2, "secondary": 0}]) != 2: fails.append("primary before secondary interim")
	if Owner.resolve_deterministic([]) != -1: fails.append("empty contenders refused")
	if Owner.loser_fate("blocked_job_steal") != "steal_intent_discarded_retests_under_14_30": fails.append("loser fate interim")
	if Owner.primary_key("retired_class") != "" or Owner.final_breaker("retired_class") != "": fails.append("unknown class refused keys")
	if Owner.row("worker_vs_worker", "equality_definition")["behaviour"] == Owner.row("worker_vs_worker", "primary_key")["behaviour"]: fails.append("equality distinct from primary")
	if Owner.row("retired_class", "primary_key")["ok"]: fails.append("unknown class refused")
	if Owner.row("worker_vs_worker", "private_breaker")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean tie")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_31_gate PASS PARTIAL census rows 63 reachable 58 VERIFY-197-01-F18-14-31-ties"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
