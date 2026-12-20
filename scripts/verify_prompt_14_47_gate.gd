extends SceneTree
## Prompt 14.47 gate PASS PARTIAL VERIFY-218-01-F18-14-47-lifecycle
const Owner = preload("res://scripts/scheduled_event_lifecycle.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["missed_fate_general_evidenced", "cancellation_residue_evidenced", "expiry_guard_evidenced", "rearm_rule_evidenced", "timer_lifecycle_evidenced", "meeting_lifecycle_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["season_announcements_evidenced", "mandate_announcements_evidenced", "arrival_announcements_pause_recenter_evidenced", "one_migrant_wave_per_season_evidenced", "second_scheduling_skipped_while_pending_evidenced", "siege_blocked_wave_postponed_a_season_evidenced", "caravan_seasons_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for f in Owner.FAMILIES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(f, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + f + " " + form)
			if row["reachable"]: reachable += 1
			for fld in ["lifecycle_census", "lifecycle_tuple", "transition_guards", "missed_fate", "cancellation_residue", "rearm_rule", "hazard_labelling", "feedback_surface", "persistence", "unknown_family", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + f + " " + form + " " + fld)
	if n != 40 or reachable != 39 or Owner.census()["rows"] != 40 or Owner.census()["impossible"] != 1: fails.append("census")
	if Owner.STATES.size() != 6 or Owner.ABSENCES.size() != 3 or Owner.CANCELLABLE.size() != 4: fails.append("states absences cancellable")
	# Transitions exact interim: pending alone fires, terminal absorbing.
	if Owner.transition("created", "arm")["state"] != "pending": fails.append("arm interim")
	if Owner.transition("pending", "fire")["state"] != "fired": fails.append("fire interim")
	if Owner.transition("pending", "cancel")["state"] != "cancelled": fails.append("cancel interim")
	if Owner.transition("pending", "expire")["state"] != "expired": fails.append("expire interim")
	if Owner.transition("pending", "miss")["state"] != "missed": fails.append("miss interim")
	var rearm: Dictionary = Owner.transition("fired", "rearm")
	if not rearm["successor"] or rearm["state"] != "fired" or rearm["successor_state"] != "pending": fails.append("rearm successor interim")
	if Owner.transition("cancelled", "rearm")["successor"]: fails.append("cancelled never re-arms interim")
	if Owner.transition("fired", "fire")["state"] != "fired" or not Owner.transition("fired", "fire")["refused"]: fails.append("fired absorbing interim")
	if Owner.transition("created", "fire")["state"] != "created": fails.append("created cannot fire interim")
	if Owner.transition("limbo", "fire")["ok"]: fails.append("unknown state refused")
	if Owner.transition("pending", "explode")["ok"]: fails.append("unknown action refused")
	# Missed fate exact interim, same row every absence.
	for absence in Owner.ABSENCES:
		if Owner.missed_fate("timer", absence) != "fire_late_once": fails.append("timer missed " + absence)
		if Owner.missed_fate("season", absence) != "coalesce_to_current": fails.append("season missed " + absence)
		if Owner.missed_fate("mandate", absence) != "expire": fails.append("mandate missed " + absence)
		if Owner.missed_fate("meeting", absence) != "die": fails.append("meeting missed " + absence)
		if Owner.missed_fate("arrival", absence) != "postpone_one_season": fails.append("arrival missed " + absence)
	if Owner.missed_fate("lottery", "paused") != "refused": fails.append("unknown family refused")
	if Owner.missed_fate("timer", "whenever") != "refused": fails.append("unknown absence refused")
	# Coalescing exact interim: seasons one firing, timers each once.
	if Owner.coalesced_firings("season", 0) != 0 or Owner.coalesced_firings("season", 1) != 1 or Owner.coalesced_firings("season", 12) != 1: fails.append("season coalesce interim")
	if Owner.coalesced_firings("timer", 3) != 3: fails.append("timer late firings interim")
	if Owner.coalesced_firings("mandate", 3) != 0 or Owner.coalesced_firings("arrival", 3) != 0: fails.append("mandate arrival no late firing interim")
	if Owner.coalesced_firings("season", -1) != -1: fails.append("negative missed refused")
	# Evidenced arrival scheduling: second scheduling skipped while pending.
	if Owner.arrival_scheduling(true) != "skipped_while_pending": fails.append("arrival skipped while pending")
	if Owner.arrival_scheduling(false) != "scheduled": fails.append("arrival scheduled")
	# Re-arm and residue exact interim.
	if Owner.rearm_rule("season") != "successor_instance" or Owner.rearm_rule("mandate") != "successor_instance" or Owner.rearm_rule("arrival") != "successor_instance": fails.append("successor rearm interim")
	if Owner.rearm_rule("timer") != "explicit_creation_only" or Owner.rearm_rule("meeting") != "explicit_creation_only": fails.append("explicit rearm interim")
	if Owner.rearm_rule("lottery") != "refused": fails.append("unknown rearm refused")
	if Owner.cancellation_residue("season") != "impossible_season_cannot_be_cancelled": fails.append("season residue impossible")
	for f in Owner.CANCELLABLE:
		if not String(Owner.cancellation_residue(f)).ends_with("no_live_timer"): fails.append("residue no live timer " + f)
	if Owner.row("season", "cancellation_residue")["reachable"]: fails.append("season cancellation impossible")
	if not Owner.row("mandate", "cancellation_residue")["reachable"]: fails.append("mandate cancellation reachable")
	if Owner.row("lottery", "missed_fate")["ok"]: fails.append("unknown family row refused")
	if Owner.row("timer", "lifecycle")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean lifecycle")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_47_gate PASS PARTIAL census rows 40 reachable 39 VERIFY-218-01-F18-14-47-lifecycle"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
