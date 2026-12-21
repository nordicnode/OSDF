extends SceneTree
## Prompt 14.83 gate PASS PARTIAL VERIFY-256-01-F18-14-83-signalling
const Owner = preload("res://scripts/scheduler_signalling_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["signalled_subject_evidenced", "sender_evidenced", "channel_medium_evidenced", "signal_encoding_evidenced", "intended_receiver_evidenced", "reception_rule_evidenced", "distortion_loss_handling_evidenced", "acknowledgement_rule_evidenced", "display_rule_evidenced", "signal_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "stockpiles_bind_evidenced", "hauling_bind_evidenced", "buildjob_now_bind_evidenced", "manager_binds_evidenced", "cancel_suspended_quota_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["signal_census", "signal_tuple", "send_receive_rule", "distortion_ack_boundary", "hazard_labelling", "signal_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 50 or c["reachable"] != 48 or c["impossible"] != 2: fails.append("signal census")
	if Owner.reachable("manager_order_list", "distortion_loss_handling"): fails.append("signal impossible 1")
	if Owner.reachable("hauling_labour_allocation", "acknowledgement_rule"): fails.append("signal impossible 2")
	if not Owner.reachable("job_scheduling_assignment", "channel_medium") or not Owner.reachable("workshop_order_queue", "acknowledgement_rule"): fails.append("reachable forms")
	if Owner.reachable("lottery", "channel_medium") or Owner.reachable("job_scheduling_assignment", "sideways"): fails.append("unknown refused reachable")
	if Owner.send(true, true, true) != "sent_rowed_channel_encoding_receiver_stated_never_received": fails.append("send interim")
	if Owner.send(false, true, true) != "send_refused_no_rowed_channel_nothing_sent_stated": fails.append("send unrowed channel interim")
	if Owner.send(true, false, true) != "send_refused_no_rowed_encoding_nothing_sent_stated": fails.append("send unrowed encoding interim")
	if Owner.send(true, true, false) != "send_refused_no_rowed_receiver_nothing_sent_stated": fails.append("send unrowed receiver interim")
	if Owner.receive("received", true) != "received_rowed_reception_stated_never_lost": fails.append("receive interim")
	if Owner.receive("lost", true) != "lost_rowed_reception_stated_never_received": fails.append("lost interim")
	if Owner.receive("misread", true) != "misread_rowed_reception_stated_never_received": fails.append("misread interim")
	if Owner.receive("delayed", true) != "delayed_rowed_reception_stated_never_received": fails.append("delayed interim")
	if Owner.receive("received", false) != "reception_refused_no_rowed_rule_signal_held_stated_never_received": fails.append("receive unrowed interim")
	if Owner.receive("sideways", true) != "refused": fails.append("receive refused")
	if Owner.acknowledge("received", true) != "acknowledged_received_signal_stated_never_merely_received": fails.append("ack interim")
	if Owner.acknowledge("misread", true) != "acknowledgement_refused_state_misread_stated_never_acknowledged": fails.append("ack misread interim")
	if Owner.acknowledge("lost", true) != "acknowledgement_refused_state_lost_stated_never_acknowledged": fails.append("ack lost interim")
	if Owner.acknowledge("received", false) != "acknowledgement_refused_no_rowed_rule_left_unacknowledged_stated": fails.append("ack unrowed interim")
	if Owner.acknowledge("sideways", true) != "refused": fails.append("ack refused")
	if Owner.boundary("no_subject") != "no_signalled_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_sender") != "no_sender_absence_stated_nothing_sent": fails.append("boundary sender interim")
	if Owner.boundary("no_channel") != "no_channel_absence_stated_nothing_sent": fails.append("boundary channel interim")
	if Owner.boundary("no_receiver") != "no_intended_receiver_absence_stated_nothing_received": fails.append("boundary receiver interim")
	if Owner.boundary("no_reception_rule") != "no_reception_rule_absence_stated_signal_held": fails.append("boundary reception interim")
	if Owner.boundary("no_acknowledgement_rule") != "no_acknowledgement_rule_absence_stated_unacknowledged": fails.append("boundary ack interim")
	if Owner.boundary("no_signal") != "no_signal_surface_row_stated_never_unsignalled": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused interim")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	var vs := ["unsignalled", "sent", "received", "misread", "lost", "delayed", "acknowledged", "ambiguous", "no_signal"]
	for i in 8:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("variants distinct " + str(i))
	if Owner.variant_state("delayed") == Owner.variant_state("unsignalled"): fails.append("variants distinct 8")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "signal_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("job_scheduling_assignment", "signal")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean signal")
	for i in 7:
		var arr := [false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_83_gate PASS PARTIAL census combinations 50 reachable 48 VERIFY-256-01-F18-14-83-signalling"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
