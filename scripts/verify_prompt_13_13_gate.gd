extends SceneTree
## Prompt 13.13 gate PASS PARTIAL VERIFY-110-01-F18-13-13-provenance
const Owner = preload("res://scripts/report_provenance.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["provenance_class_evidenced", "detail_ceiling_evidenced", "naming_source_evidenced", "zoom_consequence_evidenced", "unwitnessed_behaviour_evidenced", "report_zoom_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["token_count_339", "ucr_header", "ucr_a_header", "combat_ucr_family", "rumor_spread_announcement_only", "crime_witness_family", "reports_bind", "announce_zoom_binds"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	# Every row prints the full tuple.
	for cfg in Owner.TABLE:
		var r: Dictionary = Owner.row(cfg)
		for f in ["provenance", "detail_ceiling", "naming_source", "announcement_zoom", "source", "channel", "range_occlusion", "perceiver", "delay", "failure_form"]:
			if not r.has(f) or String(r[f]) == "": fails.append("tuple " + cfg + " " + f)
	if Owner.row("telepathic")["ok"]: fails.append("unknown configuration refused")
	# Same-shape combats: participant full, witness capped, unwitnessed none.
	var p: Dictionary = Owner.render("citizen_participant", "full_blow_by_blow", true)
	if not p["report_exists"] or p["detail_granted"] != 3 or p["detail_capped"] or not p["names_attacker"]: fails.append("participant full detail")
	var w: Dictionary = Owner.render("surviving_witness_only", "full_blow_by_blow", true)
	if not w["report_exists"] or w["detail_granted"] != 2 or not w["detail_capped"]: fails.append("witness detail ceiling")
	var cw: Dictionary = Owner.render("crime_witness_path", "full_blow_by_blow", false)
	if cw["detail_granted"] != 2 or cw["names_attacker"]: fails.append("crime witness ceiling/naming")
	var u: Dictionary = Owner.render("wholly_unwitnessed", "full_blow_by_blow", true)
	if u["report_exists"] or u["names_attacker"] or u["detail_granted"] != 0: fails.append("unwitnessed no full report")
	# Corpse reconstruction: outcome only, naming only if evidence identifies.
	for cfg in ["witness_died_no_survivor", "corpse_evidence_only"]:
		var c: Dictionary = Owner.render(cfg, "participants_and_outcome", false)
		if c["detail_granted"] != 1 or c["names_attacker"]: fails.append("corpse ceiling " + cfg)
	# Omniscient narration granted to no row, never classic fact.
	var o: Dictionary = Owner.render("omniscient_narration", "full_blow_by_blow", true)
	if o["report_exists"] or o["names_attacker"]: fails.append("omniscient not granted")
	# Naming never exceeds provenance knowledge.
	if Owner.render("citizen_participant", "participants_and_outcome", false)["names_attacker"]: fails.append("unidentified attacker unnamed")
	if Owner.render("citizen_participant", "blow_by_blow_plus", true)["ok"]: fails.append("unknown detail refused")
	# Zoom: announcement log only, never reports, never undiscovered reveal.
	for cfg in Owner.TABLE:
		if Owner.report_zoom(cfg)["zoom_allowed"]: fails.append("report zoom refused " + cfg)
		if Owner.announcement_zoom(cfg)["reveals_undiscovered"]: fails.append("zoom no undiscovered " + cfg)
	if not Owner.announcement_zoom("citizen_participant")["zoom_allowed"]: fails.append("participant announce zoom")
	if Owner.announcement_zoom("wholly_unwitnessed")["zoom_allowed"]: fails.append("unwitnessed zoom refused")
	# Rumour is announcement-log provenance only, never report provenance.
	var rm: Dictionary = Owner.rumour()
	if rm["report_provenance"] or String(rm["surface"]).find("announcement") < 0: fails.append("rumour announcement only")
	if fails.is_empty(): print("verify_prompt_13_13_gate PASS PARTIAL census configurations 7 VERIFY-110-01-F18-13-13-provenance"); quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
