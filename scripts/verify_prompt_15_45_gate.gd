extends SceneTree
## Prompt 15.45 gate PARTIAL: look-panel
## redundancy forms census 6 surfaces
## x 9 redundancy forms x 4 transitions
## (primary/backup/switchover/restore) = 216
## rowed + 0 impossible, full 70.62 tuple
## per row; backup only a rowed substitute
## listed entry, standby description source,
## degraded abbreviated description or fallback
## panel route, equivalence met or substitute
## refused, activation only on the rowed
## trigger, switchover cost as rowed with no
## invented classic figure, degraded capability
## precise and never full, departed primary
## never presented present, abbreviated
## fallback never presented full, contested
## substitute never settled, no-backup never
## backup-unavailable, restoration its own
## transition never collapsed into switchover,
## persistence exact.
## VERIFY-67-01-F21-15-45-redundancy.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_redundancy_forms.gd")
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
	if rowed != 216 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["primary_active", "backup_active",
			"substituted", "degraded",
			"failed_over", "restored",
			"no_backup", "backup_unavailable",
			"contested_substitute"]:
		if L.redundancy({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["departed_primary_presented_present",
			"abbreviated_fallback_presented_full",
			"backup_unrowed_trigger",
			"ineligible_substitute_accepted",
			"switchover_cost_invented",
			"restoration_collapsed_switchover",
			"instant_free_return_primary",
			"degraded_presented_full_capability",
			"no_backup_presented_backup_unavailable",
			"contested_substitute_presented_settled",
			"backup_invented_none_rowed",
			"equivalence_assumed"]:
		if L.redundancy({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.redundancy(
			{"unknown_redundancy": true})[
			"unknown_assumed_primary_active"] \
			or L.redundancy({"no_backup": true})[
			"backup"] != "no backup" \
			or L.redundancy({"backup_unavailable": true})[
			"backup"] == "no backup" \
			or L.redundancy({"degraded": true})[
			"full_capability"] \
			or L.redundancy({"contested_substitute": true})[
			"contested_settled"] \
			or L.redundancy({"degraded": true})[
			"degraded_primary_active_same"] \
			or L.redundancy({"no_backup": true})[
			"no_backup_backup_unavailable_same"]:
		fails += 1; lines.append(
			"unknown/no-backup/variant distinct")
	if L.redundancy_event("activating")[
			"verdict"] != "activated" \
			or L.redundancy_event("switching_over")[
			"verdict"] != "switched_over" \
			or L.redundancy_event("degrading")[
			"verdict"] != "degraded" \
			or L.redundancy_event("failing_over")[
			"verdict"] != "failed_over" \
			or L.redundancy_event("restoring")[
			"verdict"] != "restored" \
			or L.redundancy_event("refusing_substitute")[
			"verdict"] != "refused" \
			or L.redundancy_event("contesting")[
			"verdict"] != "contested":
		fails += 1; lines.append("events")
	if L.redundancy_boundary("degraded",
			"save_load")["degraded_primary_active_by_boundary"] \
			or L.redundancy_boundary("unknown",
			"transfer")["unknown_assumed_primary_active_by_boundary"] \
			or L.redundancy_boundary("contested_substitute",
			"transform")["contested_settled_by_boundary"] \
			or L.redundancy_boundary("no_backup",
			"transfer")["no_backup_backup_unavailable_by_boundary"] \
			or L.redundancy_boundary("restored",
			"save_load")["restoration_collapsed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_propagation_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.44 neighbour")
	var B = load(
		"res://scripts/look_panel_feedback_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.43 neighbour")
	var C = load(
		"res://scripts/look_panel_interruption_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.42 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-67-01-F21-15-45-redundancy") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_45_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
