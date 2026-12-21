extends SceneTree
## Prompt 14.48 gate PASS PARTIAL corrected genuine-fields VERIFY-219
const Owner = preload("res://scripts/delayed_effect_provenance.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["general_provenance_chain_exists", "attribution_decay_exists", "shared_credit_exists", "syndrome_source_field_evidenced"]:
		if Owner.GENUINE[k]: fails.append("invention claimed " + k)
	for k in ["cave_collapse_announcement_evidenced", "mandate_announcements_evidenced", "crime_witness_announcements_evidenced", "crime_fields_evidenced", "cold_cases_over_one_year_evidenced", "export_hauler_incrimination_evidenced"]:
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
	if Owner.attribution("mandate_consequence", 4032000) != "expiry_justice_gated_sentencing": fails.append("mandate expiry")
	if Owner.attribution("delayed_collapse", 0) != "no_agent_named" or Owner.attribution("delayed_collapse", 4032000) != "no_agent_named": fails.append("collapse agentless")
	if Owner.attribution("poison_onset", 33600) != "no_source_field" or Owner.attribution("poison_onset", 4032000) != "no_source_field": fails.append("poison no source")
	if Owner.attribution("lottery", 10) != "refused" or Owner.attribution("poison_onset", -1) != "refused": fails.append("refusals")
	# Witness creates report; others no provenance effect.
	if Owner.intervention("witness_presence") != "creates_witness_report": fails.append("witness report")
	for f in ["repair", "countermand", "treatment", "hazard_removal", "new_order"]:
		if Owner.intervention(f) != "no_provenance_effect": fails.append("no effect " + f)
	if Owner.intervention("gossip") != "refused": fails.append("unknown intervention")
	for a in ["criminal_accused_record", "cold_case", "expiry_justice_gated_sentencing", "no_agent_named", "no_source_field", "unknown"]:
		if Owner.provenance_after_pause_speed(a) != a: fails.append("pause survival " + a)
	if Owner.provenance_after_pause_speed("original_chain") != "refused": fails.append("interim label refused")
	# Shared credit refused always.
	for r in [1, 2, 4, 0, -2]:
		if Owner.shared_share(r) != -1.0: fails.append("shared refused " + str(r))
	# Stored fields exact census.
	if Owner.stored_fields("delayed_collapse").size() != 0: fails.append("collapse fields none")
	if Owner.stored_fields("crime_consequence").size() != 12: fails.append("crime fields 12")
	if Owner.stored_fields("poison_onset").size() != 6: fails.append("syndrome fields 6")
	if Owner.stored_fields("mandate_consequence").size() != 12: fails.append("mandate fields 12")
	if Owner.stored_fields("lottery").size() != 0: fails.append("unknown fields")
	if Owner.row("lottery", "chain_retention")["ok"]: fails.append("unknown class row")
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard " + str(i))

	# Live wiring (2026-12-20): simulation consumers use genuine fields.
	var sim := Simulation.new(1448, {"embark_blocks_x": 1, "embark_blocks_y": 1, "sky_levels": 2, "soil_levels": 1, "stone_levels": 1, "cavern_levels": 0, "magma_levels": 0, "underworld_levels": 0})
	if sim.creatures.is_empty(): fails.append("live creatures")
	else:
		var cid: int = int(sim.creatures[0]["id"])
		var syn: Dictionary = sim.apply_syndrome(cid, "test_poison", 7, ["dizziness"])
		if syn.has("source") or syn.has("source_id") or syn.has("attacker"): fails.append("syndrome source stored")
		if syn.get("syndrome_type") != "test_poison" or int(syn.get("wound_id", -9)) != 7: fails.append("syndrome fields")
		var ann: Dictionary = sim.trigger_crime_witnessed_event(cid, "stolen", "gem")
		if not ann.has("crime_id") or sim.crimes.is_empty(): fails.append("crime record live")
		else:
			var rec: Dictionary = sim.crimes[sim.crimes.size() - 1]
			if (rec["witnesses"] as Array).size() != 1: fails.append("witness report live")
			sim.tick += 403201
			if sim.crime_status(rec) != "cold_case": fails.append("cold case live")
			sim.tick -= 403201
		var m_ann: Dictionary = sim.trigger_mandate_event("gem", 1, "production")
		if m_ann.is_empty() or sim.mandates.is_empty(): fails.append("mandate live")
		else:
			var m: Dictionary = sim.mandates[sim.mandates.size() - 1]
			if int(m["mode"]) != 1: fails.append("production mode 1 live")
			if int(m["timeout_limit"]) < 10080 or int(m["timeout_limit"]) > 20160: fails.append("timeout_limit quarter-half year live")
			if Owner.MANDATE_LIMIT_SAMPLES.size() != 51: fails.append("51 timeout samples")
			for sample in Owner.MANDATE_LIMIT_SAMPLES:
				if int(sample) < 10080 or int(sample) > 20160: fails.append("sample outside bounds " + str(sample))
			if int(m["due_tick"]) - int(m["issued_tick"]) != int(m["timeout_limit"]) * 10: fails.append("counter 1 per 10 ticks live")
			if int((m["punishment"] as Dictionary)["give_beating"]) != 1 or int(m["punish_multiple"]) != 0: fails.append("punishment staged live")
			var crimes_before: int = sim.crimes.size()
			sim.tick = int(m["due_tick"])
			sim._step_mandates_and_petitions()
			if bool(m.get("fulfilled", true)): fails.append("mandate expiry not satisfied")
			if not (m.get("sentenced_ids", [1]) as Array).is_empty(): fails.append("justice inactive expiry sentenced none")
			if sim.crimes.size() != crimes_before: fails.append("justice inactive expiry no crime live")
			# Justice active: production expiry = 1 sentenced mode 0 crime.
			sim.justice_active = true
			var m2_ann: Dictionary = sim.trigger_mandate_event("gem", 3, "production")
			var m2: Dictionary = sim.mandates[sim.mandates.size() - 1]
			crimes_before = sim.crimes.size()
			sim.tick = int(m2["due_tick"])
			sim._step_mandates_and_petitions()
			if sim.crimes.size() != crimes_before + 1: fails.append("justice active expiry one crime")
			else:
				var ec: Dictionary = sim.crimes[sim.crimes.size() - 1]
				if int(ec.get("mode_id", -9)) != 0 or not bool(ec.get("sentenced", false)) or not bool(ec.get("discovered", false)) or bool(ec.get("needs_trial", true)): fails.append("expiry crime fields")
				if int(ec.get("item_id", 0)) != -1 or not (ec.get("witnesses", [1]) as Array).is_empty(): fails.append("expiry crime item/witnesses")
				if int(ec.get("victim", -9)) != int(m2.get("noble_id", -8)): fails.append("expiry crime victim noble")
			# punish_multiple = 10 crimes.
			var m3_ann: Dictionary = sim.trigger_mandate_event("gem", 3, "production")
			var m3: Dictionary = sim.mandates[sim.mandates.size() - 1]
			m3["punish_multiple"] = 1
			crimes_before = sim.crimes.size()
			sim.tick = int(m3["due_tick"])
			sim._step_mandates_and_petitions()
			if sim.crimes.size() != crimes_before + 10: fails.append("punish_multiple ten crimes")
		var ban: Dictionary = sim.trigger_mandate_event("gem", 1, "export_ban")
		if not sim.mandates.is_empty() and int(sim.mandates[sim.mandates.size() - 1]["mode"]) != 0: fails.append("export mode 0 live")
		if ban.is_empty(): fails.append("export ban live")
		elif sim.record_export_hauler_off_map(cid, "gem").is_empty(): fails.append("export incrimination live")
		else:
			var xc: Dictionary = sim.crimes[sim.crimes.size() - 1]
			if int(xc.get("mode_id", -9)) != 1 or int(xc.get("criminal", -9)) != cid or not bool(xc.get("sentenced", false)) or not bool(xc.get("discovered", false)): fails.append("export crime readback fields")
			if int(xc.get("item_id", 0)) != -1 or not (xc.get("witnesses", [1]) as Array).is_empty(): fails.append("export crime item/witnesses")
		if not sim.record_export_hauler_off_map(cid, "sock").is_empty(): fails.append("export non-banned refused")
	if fails.is_empty(): print("verify_prompt_14_48_gate PASS PARTIAL genuine-fields live-wired no-chain no-decay census 32 VERIFY-219-01-F18-14-48-provenance"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
