extends SceneTree
## Prompt 15.55 gate PARTIAL: look-panel
## signalling forms census 5 surfaces x 10
## signalling forms x 4 transitions
## (send/receive/lose/acknowledge)
## = 200 rowed + 0 impossible, full 70.72 tuple
## per row; signalled subjects only a rowed
## inspected tile, selected unit, item detail,
## building state or hidden-content marker,
## senders only look cursor, inspection panel,
## selection control or reveal system, channel
## and encoding exactly as rowed, signal sent,
## received, misread, lost, delayed or
## acknowledged only under rowed reception,
## distortion/loss and acknowledgement rules,
## sending only by rowed rule, acknowledged
## never received, ambiguous never misread,
## acknowledgement for a misread encoding while
## a second panel silently shares that
## selection never occurs, delayed signal never
## refreshes after its target moved as current
## on reload, no-signal never unsignalled,
## persistence exact.
## Earlier signalling owners tile and scheduler
## re-validated preserved; distinct file/class,
## no collision.
## VERIFY-77-01-F21-15-55-signalling.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_signalling_table_forms.gd")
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
	if rowed != 200 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unsignalled", "sent", "received", "misread", "lost", "delayed", "acknowledged", "ambiguous", "no_signal"]:
		if L.signalling({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["ack_misread_second_panel_shares",
			"delayed_refresh_target_moved_current_reload",
			"signal_unrowed_channel",
			"received_unrowed_receiver",
			"ack_invented",
			"lost_presented_received",
			"misread_presented_acknowledged",
			"no_signal_presented_unsignalled",
			"signal_invented_none_rowed",
			"signal_display_accident",
			"delayed_presented_unsignalled",
			"acknowledged_presented_received"]:
		if L.signalling({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.signalling(
			{"unknown_signal": true})[
			"unknown_assumed_unsignalled"] \
			or L.signalling({"no_signal": true})[
			"pool"] != "no signal" \
			or L.signalling({"delayed": true})[
			"delayed_unsignalled_same"] \
			or L.signalling({"lost": true})[
			"lost_received_presented_same"] \
			or L.signalling({"misread": true})[
			"misread_acknowledged_presented_same"] \
			or L.signalling({"acknowledged": true})[
			"acknowledged_received_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-signal/variant distinct")
	if L.signalling_event("sending")[
			"verdict"] != "sent" \
			or L.signalling_event("receiving")[
			"verdict"] != "received" \
			or L.signalling_event("misreading")[
			"verdict"] != "misread" \
			or L.signalling_event("losing")[
			"verdict"] != "lost" \
			or L.signalling_event("delaying")[
			"verdict"] != "delayed" \
			or L.signalling_event("acknowledging")[
			"verdict"] != "acknowledged" \
			or L.signalling_event("displaying")[
			"verdict"] != "displayed" \
			or L.signalling_event("withholding")[
			"verdict"] != "unsignalled":
		fails += 1; lines.append("events")
	if L.signalling_boundary("delayed",
			"save_load")["delayed_current_by_boundary"] \
			or L.signalling_boundary("unknown",
			"transfer")["unknown_assumed_unsignalled_by_boundary"] \
			or L.signalling_boundary("lost",
			"transform")["lost_received_by_boundary"] \
			or L.signalling_boundary("no_signal",
			"transfer")["no_signal_unsignalled_by_boundary"] \
			or L.signalling_boundary("sent",
			"save_load")["signal_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_scope_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.54 neighbour")
	var B = load(
		"res://scripts/look_panel_classification_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.53 neighbour")
	var C = load(
		"res://scripts/look_panel_naming_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.52 neighbour")
	var D = load(
		"res://scripts/tile_signalling_forms.gd")
	if not bool(D.validate_census()["ok"]):
		fails += 1; lines.append("earlier tile signalling owner preserved")
	var E = load(
		"res://scripts/scheduler_signalling_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler signalling owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-77-01-F21-15-55-signalling") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_55_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
