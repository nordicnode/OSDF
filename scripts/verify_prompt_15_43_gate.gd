extends SceneTree
## Prompt 15.43 gate PARTIAL: look-panel
## feedback forms census 6 surfaces
## x 12 feedback forms x 4 transitions
## (sense/compare/decide/respond) = 288
## rowed + 0 impossible, full 70.60 tuple
## per row; only rowed variables sensed by
## a named sensor with staleness stated,
## deviation only beyond the rowed deadband
## against a rowed setpoint, controller
## chooses a rowed response, gain one
## rowed step toward the setpoint with no
## invented classic figure and no cursor
## overshoot onto a neighbouring tile,
## delay the rowed ordering with no
## invented figure, negative feedback
## settles, positive amplifies, feedforward
## acts before deviation, saturation
## clamping stated, persistence exact.
## VERIFY-65-01-F21-15-43-feedback.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_feedback_forms.gd")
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
	if rowed != 288 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["regulated", "unregulated",
			"feedback", "feedforward",
			"positive_feedback",
			"negative_feedback", "stable",
			"oscillating", "overshooting",
			"saturated", "no_feedback"]:
		if L.feedback({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["cursor_repeat_overshoots_subject",
			"regulates_neighbouring_tile",
			"stale_subject_presented_current",
			"scroll_saturation_silent_clamp",
			"clamped_input_presented_accepted",
			"responds_to_unsensed_variable",
			"responds_to_unrowed_setpoint",
			"gain_invented",
			"delay_invented",
			"positive_presented_negative",
			"feedforward_presented_feedback",
			"oscillating_presented_stable",
			"saturated_presented_responsive",
			"unregulated_presented_regulated",
			"no_feedback_presented_regulated"]:
		if L.feedback({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.feedback(
			{"unknown_feedback": true})[
			"unknown_assumed_regulated"] \
			or L.feedback({"no_feedback": true})[
			"sensor"] != "no sensor" \
			or L.feedback({"unregulated": true})[
			"controller"] != "no controller" \
			or L.feedback({"regulated": true})[
			"regulated_unregulated_same"] \
			or L.feedback({"positive_feedback": true})[
			"positive_negative_same"] \
			or L.feedback({"feedforward": true})[
			"feedback_feedforward_same"] \
			or L.feedback({"saturated": true})[
			"saturated_presented_responsive"]:
		fails += 1; lines.append(
			"unknown/no-feedback/variant distinct")
	if L.feedback_event("sensing")[
			"verdict"] != "sensed" \
			or L.feedback_event("comparing")[
			"verdict"] != "compared" \
			or L.feedback_event("deciding")[
			"verdict"] != "decided" \
			or L.feedback_event("responding")[
			"verdict"] != "responded" \
			or L.feedback_event("saturating")[
			"verdict"] != "saturated":
		fails += 1; lines.append("events")
	if L.feedback_boundary("saturated",
			"save_load")["saturated_responsive_by_boundary"] \
			or L.feedback_boundary("unknown",
			"transfer")["unknown_assumed_regulated_by_boundary"] \
			or L.feedback_boundary("positive_feedback",
			"transform")["positive_negative_by_boundary"] \
			or L.feedback_boundary("feedforward",
			"transfer")["feedforward_feedback_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_interruption_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.42 neighbour")
	var B = load(
		"res://scripts/look_panel_granularity_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.41 neighbour")
	var C = load(
		"res://scripts/look_panel_correspondence_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.40 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-65-01-F21-15-43-feedback") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_43_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
