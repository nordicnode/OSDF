extends SceneTree
## Prompt 15.54 gate PARTIAL: look-panel scope
## forms census 5 surfaces x 9 scope forms x 4
## transitions (scope/include/exclude/nest)
## = 180 rowed + 0 impossible, full 70.71 tuple
## per row; scoped subjects only a rowed
## individual look entry, tile contents entry,
## detail entry, description block or standing
## panel entry, scope sources only tile contents
## source, detail definition, description source
## or panel state, kind
## global/local/conditional/excluded/none as
## rowed, scope included or excluded only under
## rowed inclusion, exclusion and scope-change
## rules, scoping only by rowed rule, nested
## never unscoped, conditional never global,
## entry displayed included while rowed scope
## excluded with a second entry silently sharing
## that inclusion never occurs, scope-changed
## never reverts to its earlier scope on reload,
## no-scope never unscoped, persistence exact.
## Earlier scope owners tile and scheduler
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-76-01-F21-15-54-scope.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_scope_table_forms.gd")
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
	if rowed != 180 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unscoped", "global", "local",
			"conditional", "included",
			"excluded", "nested",
			"ambiguous", "no_scope"]:
		if L.scope({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["displayed_included_scope_excluded_shares",
			"scope_changed_reverts_earlier_reload",
			"scope_unrowed_source",
			"scope_changed_without_trigger",
			"excluded_invented",
			"nested_presented_unscoped",
			"conditional_presented_global",
			"no_scope_presented_unscoped",
			"scope_invented_none_rowed",
			"scope_display_accident",
			"excluded_presented_included",
			"nest_silent_unrowed"]:
		if L.scope({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.scope(
			{"unknown_scope": true})[
			"unknown_assumed_unscoped"] \
			or L.scope({"no_scope": true})[
			"pool"] != "no scope" \
			or L.scope({"nested": true})[
			"nested_unscoped_same"] \
			or L.scope({"conditional": true})[
			"conditional_global_presented_same"] \
			or L.scope({"ambiguous": true})[
			"ambiguous_no_scope_same"] \
			or L.scope({"local": true})[
			"local_conditional_same"]:
		fails += 1; lines.append(
			"unknown/no-scope/variant distinct")
	if L.scope_event("scoping")[
			"verdict"] != "scoped" \
			or L.scope_event("including")[
			"verdict"] != "included" \
			or L.scope_event("excluding")[
			"verdict"] != "excluded" \
			or L.scope_event("global")[
			"verdict"] != "global" \
			or L.scope_event("local")[
			"verdict"] != "local" \
			or L.scope_event("changing")[
			"verdict"] != "scope_changed" \
			or L.scope_event("nesting")[
			"verdict"] != "nested" \
			or L.scope_event("displaying")[
			"verdict"] != "displayed" \
			or L.scope_event("unscoping")[
			"verdict"] != "unscoped":
		fails += 1; lines.append("events")
	if L.scope_boundary("nested",
			"save_load")["nested_unscoped_by_boundary"] \
			or L.scope_boundary("unknown",
			"transfer")["unknown_assumed_unscoped_by_boundary"] \
			or L.scope_boundary("conditional",
			"transform")["conditional_global_by_boundary"] \
			or L.scope_boundary("no_scope",
			"transfer")["no_scope_unscoped_by_boundary"] \
			or L.scope_boundary("global",
			"save_load")["scope_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_classification_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.53 neighbour")
	var B = load(
		"res://scripts/look_panel_naming_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.52 neighbour")
	var C = load(
		"res://scripts/look_panel_ordering_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.51 neighbour")
	var D = load(
		"res://scripts/tile_scope_forms.gd")
	if not bool(D.validate_census()["ok"]):
		fails += 1; lines.append("earlier tile scope owner preserved")
	var E = load(
		"res://scripts/scheduler_scope_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler scope owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-76-01-F21-15-54-scope") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_54_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
