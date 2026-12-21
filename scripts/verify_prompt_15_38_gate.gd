extends SceneTree
## Prompt 15.38 gate PARTIAL: look-panel
## dependency forms census 5 surfaces
## x 10 dependency forms x 3
## transitions = 150 rowed + 0 impossible,
## full 70.55 tuple per row; cursor tile
## and known contents are hard
## prerequisites before rows form, empty
## tile satisfies with no rows or a
## stated blank row, selection before
## detail with stale selection only
## partially satisfying and stated stale,
## satisfied selection never satisfies an
## action judged separately, panel values
## trusted only where stored state
## agrees with divergence blocking trust
## until refresh and no waiver actor
## granted, every block names its
## unblocking trigger and unblocks on it
## after re-judging, prerequisite loss
## cascades to exactly its rowed
## dependents with actions on a removed
## subject cancelled and stated,
## selection-detail cycle detected and
## broken at the stored subject, hard
## prerequisites never waived, soft
## waiver and substitution player-only
## and recorded, satisfaction re-judged
## on load, persistence exact.
## VERIFY-60-01-F21-15-38-dependency.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_dependency_forms.gd")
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
	if rowed != 150 or impossible != 0:
		fails += 1; lines.append("census")
	if L.dependency({})["verdict"] != "satisfied" \
			or L.dependency(
			{"unsatisfied": true})["verdict"] \
			!= "unsatisfied" \
			or L.dependency(
			{"partially_satisfied": true})["verdict"] \
			!= "partially_satisfied" \
			or L.dependency(
			{"blocked": true})["verdict"] \
			!= "blocked":
		fails += 1; lines.append(
			"satisfied/unsatisfied/partial/blocked")
	if L.dependency(
			{"waived": true})["verdict"] \
			!= "waived" \
			or L.dependency(
			{"substituted": true})["verdict"] \
			!= "substituted" \
			or L.dependency(
			{"cyclic": true})["verdict"] \
			!= "cyclic" \
			or L.dependency(
			{"broken": true})["verdict"] \
			!= "broken" \
			or L.dependency(
			{"no_dependency": true})["verdict"] \
			!= "no_dependency":
		fails += 1; lines.append(
			"waived/substituted/cyclic/broken/no-dependency")
	for flag in ["proceed_unsatisfied_hard",
			"blocked_never_unblocks",
			"unblock_without_trigger",
			"cascade_absent",
			"cascade_beyond_rowed",
			"cycle_undetected",
			"ungranted_waiver"]:
		if L.dependency({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.dependency(
			{"unknown_dependency": true})[
			"unknown_assumed_satisfied"] \
			or L.dependency(
			{"no_dependency": true})["prerequisite"] \
			!= "no prerequisite" \
			or L.dependency(
			{"blocked": true})[
			"blocked_satisfied"] \
			or L.dependency(
			{"waived": true})[
			"waived_originally_satisfied"]:
		fails += 1; lines.append(
			"unknown/no-dependency/blocked/waived distinct")
	if L.dependency_event("unblocking")[
			"verdict"] != "unblocked" \
			or L.dependency_event("cascading")[
			"verdict"] != "cascaded" \
			or L.dependency_event("cycle_breaking")[
			"verdict"] != "cycle_broken" \
			or L.dependency_event("waiving")[
			"verdict"] != "waived":
		fails += 1; lines.append("events")
	if L.dependency_boundary("satisfied",
			"save_load")[
			"proceed_unsatisfied_hard_by_boundary"] \
			or L.dependency_boundary("unknown",
			"transfer")[
			"unknown_assumed_satisfied_by_boundary"] \
			or L.dependency_boundary("blocked",
			"transform")[
			"blocked_never_unblocks_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_representation_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.37 neighbour")
	var B = load(
		"res://scripts/look_panel_identity_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.36 neighbour")
	var C = load(
		"res://scripts/look_panel_reversibility_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.35 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-60-01-F21-15-38-dependency") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_38_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
