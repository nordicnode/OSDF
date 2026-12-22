extends SceneTree
## Prompt 15.69 gate PARTIAL: look-panel
## consent forms census 4 surfaces x 9
## consent forms x 3 transitions
## (unasked/consented/refusal)
## = 108 rowed + 0 impossible, full 70.86 tuple
## per row; consented subjects only a rowed
## look cursor entry, unit or item entry, tile
## or building panel, description entry or
## detail entry, consenting parties only the
## consenting cursor state, panel category,
## unit or item designation or description
## state, consent trigger, consent scope,
## consent duration, revocation rule and
## refusal consequence named in words, case
## asked, consented, refused, conditional,
## expired, revoked or withdrawn only under
## rowed trigger, scope and duration rules,
## consenting only by rowed rule, refused
## never merely conditional, revoked never
## no-consent, granted consent displayed for
## a refused case while a second case shares
## that consent never occurs, revoked consent
## never returns as no-consent on reload
## where no no-consent state was rowed,
## no-consent never unasked, persistence
## exact. Earlier consent owners report and
## scheduler re-validated preserved; distinct
## file/class, no collision.
## VERIFY-91-01-F21-15-69-consent.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load(
		"res://scripts/look_panel_consent_table_forms.gd")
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
	if rowed != 108 or impossible != 0:
		fails += 1; lines.append("census")
	for v in ["unasked", "asked", "consented", "refused", "conditional", "expired", "revoked", "withdrawn", "no_consent"]:
		if L.consent({v: true})["verdict"] != v:
			fails += 1; lines.append(
				"variant " + v)
	for flag in ["refused_granted_second_case_shares",
			"revoked_no_consent_no_no_consent_reload",
			"consented_unrowed_party",
			"accepted_beyond_unrowed_scope",
			"consent_outcome_invented_contrary_rows",
			"refused_presented_conditional",
			"revoked_presented_no_consent",
			"no_consent_presented_unasked",
			"consent_invented_none_given",
			"consent_display_accident",
			"asked_presented_unasked",
			"consented_presented_asked"]:
		if L.consent({flag: true})[
				"verdict"] != "unrowed":
			fails += 1; lines.append(
				"hazard control " + flag)
	if L.consent(
			{"unknown_consent": true})[
			"unknown_assumed_unasked"] \
			or L.consent({"no_consent": true})[
			"pool"] != "no consent" \
			or L.consent({"asked": true})[
			"asked_unasked_same"] \
			or L.consent({"refused": true})[
			"refused_conditional_presented_same"] \
			or L.consent({"revoked": true})[
			"revoked_no_consent_presented_same"] \
			or L.consent({"no_consent": true})[
			"no_consent_unasked_presented_same"]:
		fails += 1; lines.append(
			"unknown/no-consent/variant distinct")
	if L.consent_event("asking")[
			"verdict"] != "asked" \
			or L.consent_event("consenting")[
			"verdict"] != "consented" \
			or L.consent_event("refusing")[
			"verdict"] != "refused" \
			or L.consent_event("conditioning")[
			"verdict"] != "conditional" \
			or L.consent_event("expiring")[
			"verdict"] != "expired" \
			or L.consent_event("revoking")[
			"verdict"] != "revoked" \
			or L.consent_event("withdrawing")[
			"verdict"] != "withdrawn" \
			or L.consent_event("displaying")[
			"verdict"] != "displayed" \
			or L.consent_event("withholding")[
			"verdict"] != "unasked":
		fails += 1; lines.append("events")
	if L.consent_boundary("revoked",
			"save_load")["revoked_no_consent_by_boundary"] \
			or L.consent_boundary("unknown",
			"transfer")["unknown_assumed_unasked_by_boundary"] \
			or L.consent_boundary("refused",
			"transform")["refused_granted_by_boundary"] \
			or L.consent_boundary("no_consent",
			"transfer")["no_consent_unasked_by_boundary"] \
			or L.consent_boundary("asked",
			"save_load")["consent_unrowed_by_boundary"]:
		fails += 1; lines.append("persistence exact")
	var A = load(
		"res://scripts/look_panel_reciprocity_table_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.68 neighbour")
	var B = load(
		"res://scripts/look_panel_reward_table_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.67 neighbour")
	var C = load(
		"res://scripts/look_panel_sanction_table_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.66 neighbour")
	var D = load(
		"res://scripts/report_consent_forms.gd")
	if int(D.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier report consent owner preserved")
	var E = load(
		"res://scripts/scheduler_consent_forms.gd")
	if int(E.census()["reachable"]) <= 0:
		fails += 1; lines.append("earlier scheduler consent owner preserved")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VERIFY-91-01-F21-15-69-consent") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_69_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
