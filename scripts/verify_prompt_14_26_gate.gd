extends SceneTree
## Prompt 14.26 gate PASS PARTIAL VERIFY-192-01-F18-14-26-speech
const Owner = preload("res://scripts/communication_phase_order.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["phase_order_evidenced", "same_tick_visibility_evidenced", "preemption_evidenced", "input_phase_evidenced", "speech_range_timing_evidenced", "omniscience_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["box_pauses_game_evidenced", "pause_flag_evidenced", "recenter_flag_evidenced", "bottom_display_flag_evidenced", "ucr_routing_evidenced", "announce_binds_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["phase_table", "same_tick_visibility", "preemption_rows", "input_quantisation", "determinism_hash", "assertable_surface", "divergence_labelling", "tuple_fields", "omniscience_ruling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 51 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("speech", "input_quantisation")["reachable"]: fails.append("input impossible speech")
	if Owner.row("announcement", "input_quantisation")["reachable"]: fails.append("input impossible announcement")
	if Owner.row("report_delivery", "input_quantisation")["reachable"]: fails.append("input impossible report")
	if Owner.row("player_order", "phase_table")["reachable"] != true: fails.append("order phase reachable")
	if Owner.phase_index("player_order") != 10: fails.append("order phase")
	if Owner.phase_index("report_delivery") != 60: fails.append("report phase")
	if Owner.phase_index("siege_banner") != -1: fails.append("unknown class refused")
	if not Owner.visible_same_tick("alarm", "announcement"): fails.append("alarm visible to announcement")
	if Owner.visible_same_tick("announcement", "alarm"): fails.append("announcement not visible backwards")
	if Owner.visible_same_tick("speech", "speech"): fails.append("same phase not visible")
	if not Owner.visible_same_tick("announcement", "player_order"): fails.append("player sees announcement own phase")
	if Owner.visible_same_tick("speech", "player_order"): fails.append("player not omniscient to speech")
	if Owner.visible_same_tick("siege_banner", "alarm"): fails.append("unknown never visible")
	if Owner.act_completes("speech", "speaker_dies"): fails.append("speech preempted by death")
	if Owner.act_completes("player_order", "target_dies"): fails.append("order to dying dwarf does not land")
	if Owner.act_completes("speech", "hearer_leaves_range"): fails.append("hearer leaving range does not receive")
	if not Owner.act_completes("announcement", "speaker_dies"): fails.append("minted announcement survives death")
	if not Owner.act_completes("speech", "none"): fails.append("unpreempted speech completes")
	if Owner.act_completes("siege_banner", "none"): fails.append("unknown never completes")
	var order := ["player_order", "demand", "speech", "alarm", "announcement", "report_delivery"]
	var reversed_order := order.duplicate()
	reversed_order.reverse()
	if Owner.order_hash(order) != Owner.order_hash(order.duplicate()): fails.append("hash stable across replays")
	if Owner.order_hash(order) == Owner.order_hash(reversed_order): fails.append("reordering changes hash")
	if Owner.row("player_order", "phase_table")["behaviour"] == Owner.row("player_order", "preemption_rows")["behaviour"]: fails.append("phase distinct from preemption")
	if Owner.row("siege_list", "phase_table")["ok"]: fails.append("unknown surface refused")
	if Owner.row("alarm", "cadence")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean communication")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_26_gate PASS PARTIAL census rows 54 reachable 51 VERIFY-192-01-F18-14-26-speech"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
