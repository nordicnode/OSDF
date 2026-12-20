extends SceneTree
## Prompt 14.48 gate PASS PARTIAL corrected genuine-fields VERIFY-219
const Owner = preload("res://scripts/delayed_effect_provenance.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["general_provenance_chain_exists", "attribution_decay_exists", "shared_credit_exists", "syndrome_source_field_evidenced"]:
		if Owner.GENUINE[k]: fails.append("invention claimed " + k)
	for k in ["cave_collapse_announcement_evidenced", "mandate_announcements_evidenced", "crime_witness_announcements_evidenced", "crime_fields_evidenced", "cold_cases_over_one_year_evidenced", "mandate_half_year_evidenced", "export_hauler_incrimination_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for c in Owner.CLASSES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(c, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + c + " " + form)
			if row["reachable"]: reachable += 1
	if n != 32 or reachable != 32 or Owner.census()["impossible"] != 0: fails.append("census")
	# No chain retained at any length (interim cutoff removed).
	for L in [0, 1, 4, 9, 100]:
		if Owner.retained_chain(L) != 0: fails.append("chain retained " + str(L))
	if Owner.retained_chain(-1) != -1: fails.append("negative refused")
	# No decay: crime cold past a year, never no-cause; others agentless.
	if Owner.attribution("crime_consequence", 0) != "criminal_accused_record": fails.append("crime fresh")
	if Owner.attribution("crime_consequence", 403200) != "criminal_accused_record": fails.append("crime at year not decayed")
	if Owner.attribution("crime_consequence", 403201) != "cold_case": fails.append("crime cold case")
	if Owner.attribution("crime_consequence", 4032000) != "cold_case": fails.append("crime decade cold")
	if Owner.attribution("mandate_consequence", 4032000) != "expiry_sentencing_by_skill": fails.append("mandate expiry")
	if Owner.attribution("delayed_collapse", 0) != "no_agent_named" or Owner.attribution("delayed_collapse", 4032000) != "no_agent_named": fails.append("collapse agentless")
	if Owner.attribution("poison_onset", 33600) != "no_source_field" or Owner.attribution("poison_onset", 4032000) != "no_source_field": fails.append("poison no source")
	if Owner.attribution("lottery", 10) != "refused" or Owner.attribution("poison_onset", -1) != "refused": fails.append("refusals")
	# Witness creates report; others no provenance effect.
	if Owner.intervention("witness_presence") != "creates_witness_report": fails.append("witness report")
	for f in ["repair", "countermand", "treatment", "hazard_removal", "new_order"]:
		if Owner.intervention(f) != "no_provenance_effect": fails.append("no effect " + f)
	if Owner.intervention("gossip") != "refused": fails.append("unknown intervention")
	for a in ["criminal_accused_record", "cold_case", "expiry_sentencing_by_skill", "no_agent_named", "no_source_field", "unknown"]:
		if Owner.provenance_after_pause_speed(a) != a: fails.append("pause survival " + a)
	if Owner.provenance_after_pause_speed("original_chain") != "refused": fails.append("interim label refused")
	# Shared credit refused always.
	for r in [1, 2, 4, 0, -2]:
		if Owner.shared_share(r) != -1.0: fails.append("shared refused " + str(r))
	# Stored fields exact census.
	if Owner.stored_fields("delayed_collapse").size() != 0: fails.append("collapse fields none")
	if Owner.stored_fields("crime_consequence").size() != 12: fails.append("crime fields 12")
	if Owner.stored_fields("poison_onset").size() != 6: fails.append("syndrome fields 6")
	if Owner.stored_fields("mandate_consequence").size() != 3: fails.append("mandate fields 3")
	if Owner.stored_fields("lottery").size() != 0: fails.append("unknown fields")
	if Owner.row("lottery", "chain_retention")["ok"]: fails.append("unknown class row")
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard " + str(i))
	if fails.is_empty(): print("verify_prompt_14_48_gate PASS PARTIAL genuine-fields no-chain no-decay census 32 VERIFY-219-01-F18-14-48-provenance"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
