extends SceneTree
## Prompt 15.34 gate PARTIAL: look-panel
## capacity forms census 5 surfaces x 11
## capacity forms x 3 boundaries = 159 rowed
## + 6 impossible, full 70.51 tuple per row;
## capacity in display rows per page, quota
## from panel geometry, no invented classic
## number, target and warning rows reserved
## before routine listings, headroom only
## over reachable pages, overflow paged,
## coalesced identical stacks only, or
## waitlisted in order, refresh preserves
## target place and waitlist order,
## under/at/over/reserved/waitlisted/
## expanded/contracted/no-capacity distinct,
## persistence exact.
## VERIFY-56.21-15-34-capacity.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_capacity_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append(
			"validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for b in L.BOUNDARIES:
				var v = L.resolve(s, f, b)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d boundaries=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.BOUNDARIES.size(), rowed, impossible])
	if rowed != 159 or impossible != 6:
		fails += 1; lines.append("census")
	if L.capacity({})["verdict"] \
			!= "under_capacity" \
			or L.capacity({"at_capacity": true})[
			"verdict"] != "at_capacity" \
			or L.capacity({"over_capacity": true})[
			"verdict"] != "over_capacity" \
			or L.capacity({"reserved": true})[
			"verdict"] != "reserved":
		fails += 1; lines.append(
			"under/at/over/reserved")
	if L.capacity({"waitlisted": true})[
			"verdict"] != "waitlisted" \
			or L.capacity({"expanded": true})[
			"verdict"] != "expanded" \
			or L.capacity({"contracted": true})[
			"verdict"] != "contracted" \
			or L.capacity({"no_capacity": true})[
			"verdict"] != "no_capacity":
		fails += 1; lines.append(
			"waitlisted/expanded/contracted/no-capacity")
	if L.capacity({"target_truncated": true})[
			"verdict"] != "unrowed" \
			or L.capacity(
			{"headroom_unreachable": true})[
			"verdict"] != "unrowed" \
			or L.capacity(
			{"warning_displaced": true})[
			"verdict"] != "unrowed" \
			or L.capacity({"waiter_vanished": true})[
			"verdict"] != "unrowed" \
			or L.capacity(
			{"unknown_capacity": true})[
			"unknown_unlimited"]:
		fails += 1; lines.append("hazard controls")
	if L.capacity_event("reserving")["verdict"] \
			!= "reserved" \
			or L.capacity_event("refusing")[
			"verdict"] != "refused" \
			or L.capacity_event("waitlisting")[
			"verdict"] != "waitlisted" \
			or L.capacity_event("contracting")[
			"verdict"] != "contracted":
		fails += 1; lines.append("events")
	if L.capacity_boundary("waitlisted",
			"transfer")["waiter_dropped_by_boundary"] \
			or L.capacity_boundary("unknown",
			"save_load")["unknown_made_unlimited"] \
			or L.capacity_boundary("reserved",
			"transform")[
			"reserved_freed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load("res://scripts/look_panel_cost_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.33 neighbour")
	var B = load("res://scripts/look_panel_risk_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.32 neighbour")
	var C = load(
		"res://scripts/look_panel_obligation_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.31 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-56.21-15-34-capacity") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_34_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
