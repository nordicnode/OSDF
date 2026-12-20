extends SceneTree
## Prompt 14.32 gate PASS PARTIAL VERIFY-198-01-F18-14-32-deferral
const Owner = preload("res://scripts/decision_deferral_budget.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["classic_decision_budget_evidenced", "classic_deferral_analogue_evidenced", "stale_intent_field_evidenced", "degraded_rule_evidenced", "aging_class_evidenced", "recovery_order_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["fps_cap_100_evidenced", "g_fps_cap_50_evidenced", "idlers_display_setting_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["deferral_verdict", "aging_class", "stale_age_cap", "stale_intent_guards", "accounting_boundary", "partial_work_fate", "recovery_order", "observable_symptom", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 63 or reachable != 61 or Owner.census()["rows"] != 63 or Owner.census()["impossible"] != 2: fails.append("census")
	for s in Owner.SURFACES:
		if Owner.verdict(s) == "" or Owner.aging_class(s) == "" or Owner.preempts_from(s) == "": fails.append("verdict interim " + s)
		if s != "need_interrupt" and Owner.stale_age_cap(s) <= 0: fails.append("bounded cap interim " + s)
		if Owner.may_defer(s, Owner.stale_age_cap(s)): fails.append("cap must run interim " + s)
		if s != "need_interrupt" and not Owner.may_defer(s, 0) and Owner.stale_age_cap(s) > 0: fails.append("below cap may defer interim " + s)
		var safety: bool = s in ["flee_threat_response", "need_interrupt"]
		if Owner.row(s, "partial_work_fate")["reachable"] == safety: fails.append("partial fate reachability " + s)
		for g in ["target_destroyed", "path_lethal", "order_retracted", "threat_transition"]:
			if not Owner.guard_invalidates(s, g): fails.append("guard interim " + s + " " + g)
	if Owner.verdict("flee_threat_response") != "degraded_rule_flee_directly_away_ignoring_path_quality": fails.append("flee degraded interim")
	if Owner.verdict("idle_work_rescan") != "go_idle": fails.append("idle verdict interim")
	if Owner.verdict("military_obey") != "keep_current_intent": fails.append("military verdict interim")
	if Owner.stale_age_cap("flee_threat_response") != 1 or Owner.stale_age_cap("need_interrupt") != -1: fails.append("need cap is threshold")
	if Owner.need_cancel_threshold("hunger") != 65000 or Owner.need_cancel_threshold("thirst") != 35000 or Owner.need_cancel_threshold("drowsiness") != -1: fails.append("need thresholds pinned")
	if Owner.stale_age_cap("idle_work_rescan") != 200: fails.append("routine cap interim")
	if Owner.aging_class("mood_claim") != "priority_medium": fails.append("mood aging interim")
	if Owner.preempts_from("flee_threat_response") != "idle_work_rescan": fails.append("safety preempts routine interim")
	if Owner.guard_invalidates("military_obey", "weather_changed"): fails.append("unrowed guard refused")
	if Owner.guard_invalidates("retired_class", "target_destroyed"): fails.append("unknown class guard refused")
	if not Owner.counts_against_budget("decision_evaluation"): fails.append("evaluation counts interim")
	if not Owner.counts_against_budget("tie_break_draw"): fails.append("tie draw counts interim")
	if Owner.counts_against_budget("perception"): fails.append("perception outside budget interim")
	if Owner.counts_against_budget("intent_field_update"): fails.append("intent update outside budget interim")
	if Owner.recovery_rank("flee_threat_response") != 0 or Owner.recovery_rank("idle_work_rescan") != 2: fails.append("recovery rank interim")
	if Owner.RECOVERY_PER_TICK != 8: fails.append("recovery cap interim")
	if Owner.may_defer("retired_class", 0): fails.append("unknown class refused defer")
	if Owner.verdict("retired_class") != "" or Owner.stale_age_cap("retired_class") != -1: fails.append("unknown class refused verdict")
	if Owner.row("flee_threat_response", "deferral_verdict")["behaviour"] == Owner.row("flee_threat_response", "aging_class")["behaviour"]: fails.append("verdict distinct from aging")
	if Owner.row("retired_class", "deferral_verdict")["ok"]: fails.append("unknown class refused")
	if Owner.row("flee_threat_response", "private_policy")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean deferral")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_32_gate PASS PARTIAL census rows 63 reachable 61 VERIFY-198-01-F18-14-32-deferral"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
