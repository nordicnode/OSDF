extends SceneTree
## Prompt 15.56 gate PARTIAL: look-panel
## retention forms census 5 surfaces x 9
## retention forms x 4 transitions
## (retain/refresh/forget/expire)
## = 180 rowed + 0 impossible, full 70.73 tuple
## per row; retained subjects only a rowed
## individual inspected object, detail entry,
## cursor figure, description entry or standing
## look-panel list, retention sources only
## cursor position, inspected-object state,
## panel designation or history setting, kind,
## duration and refresh trigger named in words,
## record retained, refreshed, stale, decaying,
## forgotten, expired or archived only under
## rowed duration, refresh, forgetting and
## stale-handling rules, retaining only by
## rowed rule, forgotten never archived,
## expired never refreshed, current record for
## a stale object while a second object shares
## that refreshed record never occurs, stale
## record never arrives as archived on reload
## where no archive was rowed, no-retention
## never unretained, persistence exact.
## Earlier retention owners tile and scheduler
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-78-01-F21-15-56-retention.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_retention_table_forms.gd")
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
	for v in ["unretained", "retained", "refreshed", "stale", "decaying", "forgotten", "expired", "archived", "no_retention"]:
		if L.retention({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["stale_current_second_object_shares",
			"stale_archived_no_archive_reload",
			"record_unrowed_source",
			"refreshed_unrowed_trigger",
			"expiry_invented",
			"stale_presented_current",
			"forgotten_presented_archived",
			"no_retention_presented_unretained",
			"record_invented_none_rowed",
			"retention_display_accident",
			"stale_presented_unretained",
			"expired_presented_refreshed"]:
		if L.retention({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.retention(
			{"unknown_retention": true})[
			"unknown_assumed_unretained"] \
			or L.retention({"no_retention": true})[
			"pool"] != "no retention" \
			or L.retention({"stale": true})[
			"stale_unretained_same"] \
			or L.retention({"stale": true})[
			"stale_current_presented_same"] \
			or L.retention({"forgotten": true})[
			"forgotten_archived_presented_same"] \
			or L.retention({"expired": true})[
			"expired_refreshed_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-retention/variant distinct")
	if L.retention_event("retaining")[
			"verdict"] != "retained" \
			or L.retention_event("refreshing")[
			"verdict"] != "refreshed" \
			or L.retention_event("going_stale")[
			"verdict"] != "stale" \
			or L.retention_event("decaying")[
			"verdict"] != "decaying" \
			or L.retention_event("forgetting")[
			"verdict"] != "forgotten" \
			or L.retention_event("expiring")[
			"verdict"] != "expired" \
			or L.retention_event("archiving")[
			"verdict"] != "archived" \
			or L.retention_event("displaying")[
			"verdict"] != "displayed" \
			or L.retention_event("withholding")[
			"verdict"] != "unretained":
		fails += 1; lines.append("events")
	if L.retention_boundary("stale",
			"save_load")["stale_archived_by_boundary"] \
			or L.retention_boundary("unknown",
			"transfer")["unknown_assumed_unretained_by_boundary"] \
			or L.retention_boundary("stale",
			"transform")["stale_current_by_boundary"] \
			or L.retention_boundary("no_retention",
			"transfer")["no_retention_unretained_by_boundary"] \
			or L.retention_boundary("retained",
			"save_load")["record_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_signalling_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.55 neighbour")
	var B = load(
		"res://scripts/look_panel_scope_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.54 neighbour")
	var C = load(
		"res://scripts/look_panel_classification_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.53 neighbour")
	var D = load(
		"res://scripts/tile_retention_forms.gd")
	if not bool(D.validate_census()["ok"]):
		fails += 1; lines.append("earlier tile retention owner preserved")
	var E = load(
		"res://scripts/scheduler_retention_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler retention owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-78-01-F21-15-56-retention") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_56_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
