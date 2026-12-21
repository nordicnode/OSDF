extends SceneTree
## Prompt 15.44 gate PARTIAL: look-panel
## propagation forms census 5 surfaces
## x 11 propagation forms x 4 transitions
## (origin/spread/block/extinct) = 220
## rowed + 0 impossible, full 70.61 tuple
## per row; spread only from a rowed source
## through a rowed medium by the rowed signal
## rule to the rowed reach, speed the rowed
## ordering and attenuation a rowed rule with
## no invented classic figures, blocked at
## rowed barriers, amplification only where
## rowed, contained never extinct, latent
## never extinct, extinct never resuming
## after save or load, no selection leak into
## another mode, no panel state carrying into
## the next inspection, persistence exact.
## VERIFY-66-01-F21-15-44-propagation.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_propagation_forms.gd")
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
	if rowed != 220 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["propagating", "contained",
			"blocked", "attenuating",
			"amplifying", "diffusing",
			"directed", "extinct",
			"latent", "no_propagation"]:
		if L.propagation({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["selection_leaks_into_other_mode",
			"acts_on_never_inspected",
			"panel_state_carries_wrong_subject",
			"extinct_resumes_after_load",
			"latent_discarded_as_extinct",
			"spread_unrowed_source",
			"spread_unrowed_medium",
			"blocked_presented_propagating",
			"latent_presented_extinct",
			"contained_presented_extinct",
			"amplification_collapsed_attenuation",
			"speed_invented",
			"attenuation_invented",
			"no_propagation_presented_propagating"]:
		if L.propagation({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.propagation(
			{"unknown_propagation": true})[
			"unknown_assumed_propagating"] \
			or L.propagation({"no_propagation": true})[
			"source"] != "no source" \
			or L.propagation({"extinct": true})[
			"resumes_after_load"] \
			or not L.propagation({"latent": true})[
			"dormant_retained"] \
			or L.propagation({"blocked": true})[
			"blocked_propagating_same"] \
			or L.propagation({"latent": true})[
			"latent_extinct_same"] \
			or L.propagation({"contained": true})[
			"contained_extinct_same"] \
			or L.propagation({"amplifying": true})[
			"amplifying_diffusing_same"]:
		fails += 1; lines.append(
			"unknown/no-propagation/variant distinct")
	if L.propagation_event("originating")[
			"verdict"] != "originated" \
			or L.propagation_event("spreading")[
			"verdict"] != "spread" \
			or L.propagation_event("blocking")[
			"verdict"] != "blocked" \
			or L.propagation_event("extinguishing")[
			"verdict"] != "extinct" \
			or L.propagation_event("going_latent")[
			"verdict"] != "latent":
		fails += 1; lines.append("events")
	if L.propagation_boundary("extinct",
			"save_load")["extinct_resumed_by_boundary"] \
			or L.propagation_boundary("unknown",
			"transfer")["unknown_assumed_propagating_by_boundary"] \
			or L.propagation_boundary("latent",
			"transform")["latent_extinct_by_boundary"] \
			or L.propagation_boundary("blocked",
			"transfer")["blocked_propagating_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_feedback_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.43 neighbour")
	var B = load(
		"res://scripts/look_panel_interruption_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.42 neighbour")
	var C = load(
		"res://scripts/look_panel_granularity_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.41 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-66-01-F21-15-44-propagation") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_44_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
