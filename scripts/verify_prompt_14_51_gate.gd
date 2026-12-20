extends SceneTree
## Prompt 14.51 gate PASS PARTIAL VERIFY-224-01-F18-14-51-boundary
const Owner = preload("res://scripts/scheduler_boundary_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["queue_cap_evidenced", "delay_cap_evidenced", "recurrence_cap_evidenced", "overflow_fate_evidenced", "exact_tick_inclusion_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["application_heap_cap_2000_evidenced", "cancel_job_announcement_evidenced", "season_announcements_evidenced", "mandate_announcements_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["boundary_census", "boundary_tuple", "queue_and_delay", "firing_and_recurrence", "hazard_labelling", "feedback_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 24: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 32 or c["reachable"] != 17 or c["impossible"] != 15: fails.append("boundary census")
	for s in Owner.SURFACES:
		if Owner.reachable(s, "overflow_drop"): fails.append("overflow drop impossible " + s)
		if Owner.reachable(s, "exclusive_tick_edge"): fails.append("exclusive edge impossible " + s)
	if not Owner.reachable("firing_tick", "inclusive_tick_edge") or not Owner.reachable("queue_length", "overflow_defer") or not Owner.reachable("delay", "saturation") or not Owner.reachable("recurrence_count", "cap"): fails.append("reachable forms")
	if Owner.reachable("delay", "inclusive_tick_edge") or Owner.reachable("firing_tick", "cap"): fails.append("scoped forms impossible")
	if Owner.reachable("lottery", "cap") or Owner.reachable("delay", "sideways"): fails.append("unknown refused reachable")
	# Queue exact interim cap-1/cap/cap+1.
	if Owner.QUEUE_CAP != 2000: fails.append("queue cap interim")
	if Owner.queue_admission(1999) != "accept" or Owner.queue_admission(2000) != "defer" or Owner.queue_admission(2001) != "defer" or Owner.queue_admission(-1) != "refused": fails.append("queue admission interim")
	var q: Dictionary = Owner.queue_excess(1999, 3)
	if q["accepted"] != 1 or q["deferred"] != 2 or q["dropped"] != 0: fails.append("queue excess interim")
	q = Owner.queue_excess(2000, 5)
	if q["accepted"] != 0 or q["deferred"] != 5 or q["dropped"] != 0: fails.append("queue full excess interim")
	q = Owner.queue_excess(0, 2000)
	if q["accepted"] != 2000 or q["deferred"] != 0: fails.append("queue exact fill interim")
	# Delay exact interim floor/cap/saturate, never wrap.
	if Owner.DELAY_MIN != 0 or Owner.DELAY_MAX != 403200: fails.append("delay bounds interim")
	if Owner.effective_delay(-1) != -1 or Owner.effective_delay(0) != 0 or Owner.effective_delay(403199) != 403199 or Owner.effective_delay(403200) != 403200 or Owner.effective_delay(403201) != 403200 or Owner.effective_delay(999999999) != 403200: fails.append("delay saturation interim")
	# Recurrence exact interim cap final fires, past defers.
	if Owner.RECURRENCE_CAP != 100: fails.append("recurrence cap interim")
	if Owner.recurrence_admission(0) != "refused" or Owner.recurrence_admission(1) != "fire" or Owner.recurrence_admission(99) != "fire" or Owner.recurrence_admission(100) != "fire" or Owner.recurrence_admission(101) != "defer": fails.append("recurrence admission interim")
	# Exact-tick inclusive interim, past next phase once.
	if Owner.firing_tick(100, 100, true) != 100: fails.append("exact tick inclusive interim")
	if Owner.firing_tick(100, 100, false) != 101: fails.append("exact tick during phase interim")
	if Owner.firing_tick(100, 99, true) != 101 or Owner.firing_tick(100, 1, true) != 101: fails.append("past tick interim")
	if Owner.firing_tick(100, 101, true) != 101 or Owner.firing_tick(100, 200, false) != 200: fails.append("future tick interim")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "boundary_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("delay", "boundary")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean boundary")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_51_gate PASS PARTIAL census combinations 32 reachable 17 VERIFY-224-01-F18-14-51-boundary"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
