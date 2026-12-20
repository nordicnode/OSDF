extends SceneTree
## Prompt 14.29 gate PASS PARTIAL VERIFY-195-01-F18-14-29-decision-phase
const Owner = preload("res://scripts/decision_phase_ownership.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["decision_phase_evidenced", "same_tick_decision_visibility_evidenced", "player_order_latency_evidenced", "mid_action_verdict_evidenced", "decision_stream_evidenced", "intent_change_timing_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["fps_cap_100_evidenced", "g_fps_cap_50_evidenced", "fps_cap_zero_uncapped_evidenced", "pause_on_load_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["phase_table", "same_tick_visibility", "mid_action_verdict", "latency_boundary", "determinism_conformance", "assertable_surface", "tuple_fields", "divergence_labelling", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 72 or reachable != 65 or Owner.census()["rows"] != 72 or Owner.census()["impossible"] != 7: fails.append("census")
	for s in Owner.SURFACES:
		if s != "player_order_landing" and Owner.row(s, "latency_boundary")["reachable"]: fails.append("latency impossible " + s)
	if not Owner.row("player_order_landing", "latency_boundary")["reachable"]: fails.append("latency reachable")
	if not Owner.may_change_intent("job_take", 2): fails.append("job take phase interim")
	if Owner.may_change_intent("job_take", 3): fails.append("job take unlawful phase")
	if not Owner.may_change_intent("flee_threat_response", 4): fails.append("flee combat phase interim")
	if Owner.may_change_intent("flee_threat_response", 3): fails.append("flee unlawful phase")
	if not Owner.may_change_intent("player_order_landing", 1): fails.append("order landing phase interim")
	if Owner.may_change_intent("mood_claim", 1): fails.append("mood unlawful phase")
	if not Owner.lawful_phases("retired_class").is_empty(): fails.append("unknown class refused phase")
	if not Owner.sees_same_tick(1, 2, false): fails.append("later phase sees earlier")
	if Owner.sees_same_tick(2, 2, false): fails.append("same phase snapshot interim")
	if not Owner.sees_same_tick(2, 2, true): fails.append("serialised take visible")
	if Owner.sees_same_tick(2, 1, false): fails.append("earlier phase blind")
	if Owner.order_latency_frames() != 1: fails.append("latency one frame interim")
	if Owner.order_visible(100, 100, 13): fails.append("order not visible issue frame")
	if not Owner.order_visible(100, 101, 1): fails.append("order visible next frame")
	if not Owner.order_visible(100, 105, 2): fails.append("order visible later")
	if Owner.mid_action_verdict("flee_threat_response") != "abort_now": fails.append("flee abort interim")
	if Owner.mid_action_verdict("mood_claim") != "abort_now": fails.append("mood abort interim")
	if Owner.mid_action_verdict("need_interrupt") != "finish_job_or_cancel_at_threshold": fails.append("need threshold verdict pinned")
	if Owner.mid_action_verdict("job_take") != "finish_job": fails.append("job take finish job interim")
	if Owner.mid_action_verdict("retired_class") != "": fails.append("unknown class refused verdict")
	if Owner.order_hash() != Owner.order_hash() or Owner.order_hash() == 0: fails.append("order hash stable")
	if Owner.row("job_take", "phase_table")["behaviour"] == Owner.row("job_take", "same_tick_visibility")["behaviour"]: fails.append("phase distinct from visibility")
	if Owner.row("retired_class", "phase_table")["ok"]: fails.append("unknown class refused")
	if Owner.row("job_take", "private_phase")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean decision phase")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_29_gate PASS PARTIAL census rows 72 reachable 65 VERIFY-195-01-F18-14-29-decision-phase"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
