extends SceneTree
## Prompt 12.105 gate. PASS PARTIAL naming
## VERIFY-84-01-F18-12-105-attestation, 70.79.
const Owner = preload("res://scripts/combat_attestation.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "migrant_arrival_named_token", "ambush_family_token", "megabeast_arrival_token", "berserk_citizen_token", "citizen_death_token", "exhaustion_token", "pain_ko_token", "martial_trance_token", "night_attack_tokens", "undead_attack_token", "citizen_tantrum_token", "resolve_shared_items_token", "construction_suspended_token", "linkage_suspended_token", "quota_filled_token", "crime_witness_tokens", "combat_attack_bind", "combat_dodge_bind", "combat_chargedef_bind", "status_wrestle_bind", "customize_unit_nickname_bind", "customize_unit_profname_bind", "attack_bind", "charge_attack_bind", "draw_weapon_bind", "combat_bind", "reports_bind", "military_bind", "military_alerts_bind", "alerts_set_retain_bind", "military_equip_bind", "military_ammunition_bind", "military_name_squad_bind", "squads_kill_bind", "squads_alert_bind", "orders_exceptions_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["attested_subject_evidenced", "attestor_evidenced", "attestation_kind_evidenced", "evidence_basis_evidenced", "verification_method_evidenced", "expiry_revocation_trigger_evidenced", "dispute_handling_evidenced", "display_rule_evidenced", "recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 54 or c["reachable"] != 54 \
			or c["impossible"] != 0 \
			or c["hazards"] != 4:
		fails.append("census 54/54/0/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				fails.append("none impossible " + s + " " + f)
				continue
			for fld in ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "expiry_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording", "computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.79") < 0:
				fails.append("template cited")
	var og: Dictionary = Owner.evaluate({"variant": "unattested", "surface": "combat_report_totals"})
	if og["attested"] or og["no_attestation"]: fails.append("unattested")
	var el: Dictionary = Owner.evaluate({"variant": "attesting", "surface": "combatant_squad_lists"})
	if not el["attestor_rowed"] or el["attested"] or el["verified"]: fails.append("attesting")
	var sg: Dictionary = Owner.evaluate({"variant": "attested", "surface": "attack_defence_totals"})
	if sg["verified"] or not sg["evidence_rowed"]: fails.append("attested")
	var sd: Dictionary = Owner.evaluate({"variant": "verified", "surface": "wound_death_entries"})
	if not sd["attested"] or not sd["method_rowed"]: fails.append("verified")
	var rf: Dictionary = Owner.evaluate({"variant": "disputed", "surface": "combat_report_totals"})
	if rf["verified"] or rf["revoked"] or not rf["rule_rowed"]: fails.append("disputed")
	var dg: Dictionary = Owner.evaluate({"variant": "revoking", "surface": "sparring_lists"})
	if dg["revoked"] or dg["verified"] or not dg["trigger_named"]: fails.append("revoking")
	var rd: Dictionary = Owner.evaluate({"variant": "revoked", "surface": "attack_defence_totals"})
	if rd["no_attestation"] or not rd["trigger_rowed"]: fails.append("revoked")
	var ex: Dictionary = Owner.evaluate({"variant": "expired", "surface": "siege_entries"})
	if ex["attested"] or ex["revoked"] or not ex["trigger_rowed"]: fails.append("expired")
	var ns: Dictionary = Owner.evaluate({"variant": "no_attestation", "surface": "combat_report_totals"})
	if ns["unattested"] or not ns["row_printed_explicitly"]: fails.append("no_attestation")
	var uk: Dictionary = Owner.evaluate({"variant": "unknown", "surface": "combat_report_totals"})
	if uk["state"] != "unknown" or uk["assumed_attested"]: fails.append("unknown")
	var rh: Dictionary = Owner.evaluate({"variant": "verified_presented_revoked_hazard", "surface": "combatant_squad_lists"})
	if not rh["revoked"] or rh["verified"] or rh["second_case_silent"]: fails.append("verified_presented_revoked_hazard")
	var oh: Dictionary = Owner.evaluate({"variant": "revoked_returns_no_attestation_hazard", "surface": "attack_defence_totals"})
	if not oh["revoked"] or oh["no_attestation"]: fails.append("revoked_returns_no_attestation_hazard")
	var uh: Dictionary = Owner.evaluate({"variant": "unrowed_attestor_evidence_hazard", "surface": "sparring_lists"})
	if not uh["attestor_rowed"] or not uh["evidence_rowed"] or uh["attested"]: fails.append("unrowed_attestor_evidence_hazard")
	var ih: Dictionary = Owner.evaluate({"variant": "invented_dispute_hazard", "surface": "wound_death_entries"})
	if ih["dispute_invented"] or not ih["state_preserved"]: fails.append("invented_dispute_hazard")
	var da: Dictionary = Owner.evaluate({"variant": "display_accident", "surface": "combat_report_totals"})
	if da["decided_by_display_accident"] or not da["rule_named"]: fails.append("display_accident")
	for b in ["save", "load", "retire",
			"transform", "transfer", "mode_transfer"]:
		for st2 in ["unattested", "attesting", "attested", "verified", "disputed", "revoking", "revoked", "expired", "no_attestation", "unknown"]:
			var pp: Dictionary = \
				Owner.persist_boundary(b, st2)
			if not pp["preserved"] \
					or pp["represented_as"] != st2 \
					or pp["unknown_assumed_attested"]:
				fails.append("persist " + b + " " + st2)
	if Owner.persist_boundary("bogus", "unattested")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save", "bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["verified_presented_revoked", "revoked_returns_no_attestation", "unrowed_attestor_evidence", "invented_dispute"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "attested_subject")["ok"]:
		fails.append("unknown surface")
	if Owner.row("combat_report_totals", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.evaluate({"variant": "bogus",
			"surface": "combat_report_totals"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_105_gate PASS PARTIAL census 54 VERIFY-84-01-F18-12-105-attestation")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
