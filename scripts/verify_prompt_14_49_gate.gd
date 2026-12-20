extends SceneTree
## Prompt 14.49 gate PASS PARTIAL VERIFY-221-01-F18-14-49-absence
const Owner = preload("res://scripts/scheduler_absence_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["empty_queue_observability_evidenced", "zero_delay_firing_tick_evidenced", "absent_timer_default_phase_evidenced", "cancelled_vs_never_record_evidenced", "missed_event_fate_evidenced", "absence_persistence_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["cancel_job_announcement_evidenced", "dig_cancel_announcements_evidenced", "empty_container_announcement_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["absence_census", "absence_tuple", "empty_queue_behaviour", "zero_quantity_behaviour", "cancelled_missed_never", "negation_wording", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 18 or c["reachable"] != 14 or c["impossible"] != 4: fails.append("absence census")
	# Impossible combinations exact: queue has no delay/duration, timer/event never empty queue.
	if Owner.reachable("deferred_queue", "zero_delay") or Owner.reachable("deferred_queue", "zero_duration"): fails.append("queue zero impossible")
	if Owner.reachable("timer", "empty_queue") or Owner.reachable("scheduled_event", "empty_queue"): fails.append("timer event empty impossible")
	if not Owner.reachable("deferred_queue", "empty_queue") or not Owner.reachable("timer", "zero_delay") or not Owner.reachable("scheduled_event", "never_scheduled"): fails.append("reachable forms")
	if Owner.reachable("lottery", "missed") or Owner.reachable("timer", "vanished"): fails.append("unknown refused reachable")
	# Zero delay exact interim: offset 0 before phase, 1 during/after, never arbitrary or never.
	if Owner.zero_delay_offset(true) != 0 or Owner.zero_delay_offset(false) != 1: fails.append("zero delay offset interim")
	if Owner.delay_offset(0, true) != 0 or Owner.delay_offset(0, false) != 1 or Owner.delay_offset(5, true) != 5: fails.append("delay offset interim")
	if Owner.delay_offset(-1, true) != -1: fails.append("negative delay refused")
	# Zero duration present quantity exact, negative refused.
	if Owner.duration_ticks(0) != 0 or Owner.duration_ticks(7) != 7 or Owner.duration_ticks(-1) != -1: fails.append("duration interim")
	# Record states distinct exact; cancelled never equals never-scheduled.
	var states := {}
	for a in Owner.ABSENCE_FORMS:
		states[a] = Owner.record_state(a)
	if states["cancelled_to_none"] == states["never_scheduled"]: fails.append("cancelled distinct from never")
	if states["empty_queue"] != "known_empty_count_0" or states["missed"] != "missed_record" or states["never_scheduled"] != "no_record": fails.append("record states interim")
	if Owner.record_state("vanished") != "refused": fails.append("unknown absence refused")
	# Negation wording four distinct exact.
	var words := [Owner.negation_wording("never_scheduled"), Owner.negation_wording("cancelled_to_none"), Owner.negation_wording("not_yet_due"), Owner.negation_wording("missed")]
	if words != ["not scheduled", "no longer scheduled", "not yet due", "due but missed"]: fails.append("negation wording interim")
	if Owner.negation_wording("whenever") != "refused": fails.append("unknown wording refused")
	# Absent timer default named with source, not a present value.
	var d: Dictionary = Owner.absent_timer_default_phase()
	if d["phase"] != "scheduler_phase" or d["present_value"]: fails.append("absent timer default interim")
	# Persistence: every absence state survives reload unchanged.
	for a in Owner.ABSENCE_FORMS:
		if Owner.state_after_reload(a) != a: fails.append("reload survival " + a)
	if Owner.state_after_reload("vanished") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "absence_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("timer", "absence")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean absence")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_49_gate PASS PARTIAL census combinations 18 reachable 14 VERIFY-221-01-F18-14-49-absence"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
