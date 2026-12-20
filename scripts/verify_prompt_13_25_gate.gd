extends SceneTree
## Prompt 13.25 gate PASS PARTIAL VERIFY-122-01-F18-13-25-attribution-wording
const Owner = preload("res://scripts/report_attribution_wording.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["killer_naming_evidenced", "cause_of_death_naming_evidenced", "responsible_party_naming_evidenced", "blame_evidenced", "witness_basis_evidenced", "hearsay_form_evidenced", "environmental_form_evidenced", "unknown_cause_form_evidenced", "supersession_form_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["ucr_association_evidenced", "ucr_a_no_create_evidenced", "death_announcements_ucr_a_evidenced", "crime_witness_only_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for c in Owner.DEATH_TYPES:
		for s in Owner.ROUTINGS:
			var row: Dictionary = Owner.row(c, s)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + c + " " + s)
			for fld in ["effect_class", "direct_cause", "indirect_causes", "environmental_cause", "intervening_agents_chain_break", "chain_length_cutoff", "counterfactual_multi_cause", "no_cause_unknown_marking", "credit_blame_liability", "attribution_persistence_correction_decay", "save_load_mode_fate"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + c + " " + s + " " + fld)
	if n != 6 or Owner.census()["rows"] != 6: fails.append("census")
	# No causality row is built for an unevidenced claim.
	for s in Owner.REFUSED_CLAIMS:
		if Owner.row(s, "associated_active_report")["ok"]: fails.append("refused claim rowed " + s)
	if Owner.row("siege_death", "associated_active_report")["ok"]: fails.append("unknown death type refused")
	if Owner.row("citizen_death", "pinned")["ok"]: fails.append("unknown routing refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	# Evidenced routing alone is clean; any invented claim or
	# hazard behaviour is flagged.
	if not Owner.assess(["citizen_death", "associated_active_report"], false, false, false, false, false)["flags"].is_empty(): fails.append("evidenced routing clean")
	if Owner.assess(["killer"], false, false, false, false, false)["flags"].is_empty(): fails.append("killer naming flagged")
	if Owner.assess(["witness_basis"], false, false, false, false, false)["flags"].is_empty(): fails.append("witness basis flagged")
	if Owner.assess(["citizen_death"], true, false, false, false, false)["flags"].is_empty(): fails.append("unknown as no-cause flagged")
	if Owner.assess(["citizen_death"], false, true, false, false, false)["flags"].is_empty(): fails.append("silent rewrite flagged")
	if Owner.assess(["citizen_death"], false, false, true, false, false)["flags"].is_empty(): fails.append("hearsay upgraded flagged")
	if Owner.assess(["citizen_death"], false, false, false, true, false)["flags"].is_empty(): fails.append("environmental as deed flagged")
	if Owner.assess(["citizen_death"], false, false, false, false, true)["flags"].is_empty(): fails.append("ucr_a creates flagged")
	if Owner.assess(["pinned"], false, false, false, false, false)["flags"].is_empty(): fails.append("unknown claim flagged")
	if fails.is_empty(): print("verify_prompt_13_25_gate PASS PARTIAL census rows 6 VERIFY-122-01-F18-13-25-attribution-wording"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
