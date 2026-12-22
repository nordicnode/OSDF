extends SceneTree
## Prompt 15.48 gate PARTIAL: look-panel
## allocation forms census 5 surfaces
## x 9 allocation forms x 5 transitions
## (allocate/share/rotate/reallocate/withdraw)
## = 225 rowed + 0 impossible, full 70.65
## tuple per row; allocated subjects only a
## rowed panel row, detail page, scroll share,
## selection slot or description budget,
## recipient pools only an inspected creature,
## item, building, tile layer or panel pool,
## kind exclusive/shared/rotating/
## proportional/none as rowed, recipient
## counted only with rowed share or quota,
## distribution only by rowed allocation rule,
## remainder never unallocated, over-allocated
## never shared, first subject never takes
## every panel row, scroll remainder never
## stranded contrary to rows, no-allocation
## never unallocated, persistence exact.
## VERIFY-70-01-F21-15-48-allocation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_allocation_forms.gd")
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
	if rowed != 225 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unallocated", "allocated",
			"shared", "rotated",
			"reallocated", "remainder",
			"over_allocated", "withdrawn",
			"no_allocation"]:
		if L.allocation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["first_subject_all_panel_rows",
			"scroll_remainder_stranded_no_reallocation",
			"recipient_unrowed_allocation_rule",
			"share_without_rowed_quota",
			"rotation_invented",
			"remainder_presented_unallocated",
			"over_allocated_presented_shared",
			"no_allocation_presented_unallocated",
			"allocation_invented_none_rowed",
			"quota_assumed_neighbour",
			"over_allocation_allowed_past_bound_unrowed",
			"reallocation_invented_no_trigger"]:
		if L.allocation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.allocation(
			{"unknown_allocation": true})[
			"unknown_assumed_unallocated"] \
			or L.allocation({"no_allocation": true})[
			"pool"] != "no allocation" \
			or L.allocation({"remainder": true})[
			"remainder_unallocated_same"] \
			or L.allocation({"over_allocated": true})[
			"over_allocated_shared_same"] \
			or L.allocation({"withdrawn": true})[
			"withdrawn_no_allocation_same"] \
			or L.allocation({"reallocated": true})[
			"reallocated_remainder_same"]:
		fails += 1; lines.append(
			"unknown/no-allocation/variant distinct")
	if L.allocation_event("allocating")[
			"verdict"] != "allocated" \
			or L.allocation_event("sharing")[
			"verdict"] != "shared" \
			or L.allocation_event("rotating")[
			"verdict"] != "rotated" \
			or L.allocation_event("reallocating")[
			"verdict"] != "reallocated" \
			or L.allocation_event("remaindered")[
			"verdict"] != "remainder" \
			or L.allocation_event("over_allocating")[
			"verdict"] != "over_allocated" \
			or L.allocation_event("withdrawing")[
			"verdict"] != "withdrawn" \
			or L.allocation_event("unallocating")[
			"verdict"] != "unallocated":
		fails += 1; lines.append("events")
	if L.allocation_boundary("remainder",
			"save_load")["remainder_unallocated_by_boundary"] \
			or L.allocation_boundary("unknown",
			"transfer")["unknown_assumed_unallocated_by_boundary"] \
			or L.allocation_boundary("over_allocated",
			"transform")["over_allocated_shared_by_boundary"] \
			or L.allocation_boundary("no_allocation",
			"transfer")["no_allocation_unallocated_by_boundary"] \
			or L.allocation_boundary("allocated",
			"save_load")["recipient_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_contention_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.47 neighbour")
	var B = load(
		"res://scripts/look_panel_synchronisation_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.46 neighbour")
	var C = load(
		"res://scripts/look_panel_redundancy_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.45 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-70-01-F21-15-48-allocation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_48_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
