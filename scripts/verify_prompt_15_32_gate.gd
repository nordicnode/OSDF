extends SceneTree
## Prompt 15.32 gate PARTIAL: look-panel risk
## forms census 3 surfaces x 11 risk forms x
## 3 boundaries = 90 rowed + 9 impossible, full
## 70.49 tuple per row; invisible/misidentified
## hazard exposure in inspection, player exposed
## to misdecision and citizen only when ordered
## in, known danger never buried, undiscovered
## worded nothing known never safe, no invented
## risk numbers, mitigation leaves stated
## residual, player-only recorded acceptance,
## named-bearer transfer, realised harm recorded
## against the inspection pathway, exposed/
## unexposed/mitigated/residual/accepted/
## realised/averted/no-risk distinct, persistence
## exact. VERIFY-54.21-15-32-risk.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_risk_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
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
	if rowed != 90 or impossible != 9:
		fails += 1; lines.append("census")
	if L.risk({})["verdict"] != "exposed" \
			or L.risk({"exposed": false})[
			"verdict"] != "unexposed" \
			or L.risk({"mitigated": true})[
			"verdict"] != "mitigated" \
			or L.risk({"mitigated": true,
			"residual_remains": true})[
			"verdict"] != "residual":
		fails += 1; lines.append("exposed/unexposed/mitigated/residual")
	if L.risk({"accepted": true})["verdict"] \
			!= "accepted" \
			or L.risk({"realised": true})[
			"verdict"] != "realised" \
			or L.risk({"averted": true,
			"mitigated": true})["verdict"] \
			!= "averted" \
			or L.risk({"hazard_exists": false})[
			"verdict"] != "no_risk":
		fails += 1; lines.append("accepted/realised/averted/no-risk")
	if L.risk({"realised": true,
			"prior_exposure": false})["verdict"] \
			!= "unrowed" \
			or L.risk({"averted": true})[
			"verdict"] != "unrowed" \
			or L.risk({"accepted": true,
			"beyond_tolerance": true})[
			"verdict"] != "exposed" \
			or L.risk({"unknown_risk": true})[
			"unknown_safe"]:
		fails += 1; lines.append("hazard controls")
	if L.risk_event("transfer")["verdict"] \
			!= "exposed" \
			or L.risk_event("acceptance_refused")[
			"verdict"] != "residual" \
			or L.risk_event("harm_recorded")[
			"verdict"] != "realised":
		fails += 1; lines.append("events")
	if L.risk_boundary("residual",
			"transfer")["accepted_by_boundary"] \
			or L.risk_boundary("unknown",
			"save_load")["unknown_made_safe"]:
		fails += 1; lines.append("persistence exact")
	var A = load("res://scripts/look_panel_obligation_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.31 neighbour")
	var B = load("res://scripts/look_panel_authority_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.30 neighbour")
	var C = load("res://scripts/look_panel_topology_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.29 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-54.21-15-32-risk") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_32_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
