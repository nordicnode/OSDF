extends SceneTree
## Prompt 15.42 gate PARTIAL: look-panel
## interruption forms census 4 surfaces
## x 10 interruption forms x 6 transitions
## (interrupt/preempt/suspend/resume/
## restart/abandon) = 240 rowed + 0
## impossible, full 70.59 tuple per row;
## rowed sources only, higher rowed
## priority preempts and equal or lower
## queues, suspension only at a safe
## boundary never mid-render saving cursor,
## inspected subject, panel page and
## session state and discarding the partial
## render, resumption on rowed trigger with
## prerequisites rechecked continuing,
## restarting, compensating or abandoning
## as rowed with costs stated, nested
## interruptions stack inner-first without
## corrupting the outer suspension,
## persistence exact.
## VERIFY-64-01-F21-15-42-interruption.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_interruption_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append(
			"validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for t in L.TRANSITIONS:
				var v = L.resolve(s, f, t)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d transitions=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.TRANSITIONS.size(), rowed, impossible])
	if rowed != 240 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["running", "interrupted",
			"preempted", "suspended", "resumed",
			"restarted", "abandoned",
			"compensated", "uninterruptible",
			"no_interruption"]:
		if L.interruption({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["resumed_different_subject",
			"cursor_state_invented",
			"abandoned_presented_active",
			"abandoned_silently_completes",
			"unrowed_source",
			"unrowed_priority",
			"nested_corrupts_outer",
			"suspension_loses_saved_state",
			"suspension_invents_state",
			"continues_where_restart_promised",
			"restarts_where_continue_promised",
			"suspended_presented_running",
			"uninterruptible_presented_interruptible"]:
		if L.interruption({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.interruption(
			{"unknown_interruption": true})[
			"unknown_assumed_running"] \
			or L.interruption({"no_interruption": true})[
			"source"] != "no source" \
			or L.interruption({"uninterruptible": true})[
			"source"] != "no interrupting source" \
			or L.interruption({"running": true})[
			"running_interrupted_same"] \
			or L.interruption({"interrupted": true})[
			"interrupted_preempted_same"] \
			or L.interruption({"preempted": true})[
			"preempted_suspended_same"] \
			or L.interruption({"suspended": true})[
			"suspended_presented_running"] \
			or L.interruption({"resumed": true})[
			"resumed_restarted_same"] \
			or L.interruption({"abandoned": true})[
			"abandoned_presented_active"]:
		fails += 1; lines.append(
			"unknown/no-interruption/variant distinct")
	if L.interruption_event("preempting")[
			"verdict"] != "preempted" \
			or L.interruption_event("suspending")[
			"verdict"] != "suspended" \
			or L.interruption_event("resuming")[
			"verdict"] != "resumed" \
			or L.interruption_event("restarting")[
			"verdict"] != "restarted" \
			or L.interruption_event("nesting")[
			"verdict"] != "nested":
		fails += 1; lines.append("events")
	if L.interruption_boundary("suspended",
			"save_load")["suspended_running_by_boundary"] \
			or L.interruption_boundary("unknown",
			"transfer")["unknown_assumed_running_by_boundary"] \
			or L.interruption_boundary("abandoned",
			"transform")["abandoned_active_by_boundary"] \
			or L.interruption_boundary("resumed",
			"transfer")["different_subject_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_granularity_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.41 neighbour")
	var B = load(
		"res://scripts/look_panel_correspondence_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.40 neighbour")
	var C = load(
		"res://scripts/look_panel_custody_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.39 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-64-01-F21-15-42-interruption") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_42_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
