extends SceneTree
## Prompt 13.11 gate PASS PARTIAL VERIFY-108-01-F18-13-11-report-entitlement
const Owner = preload("res://scripts/report_entitlement.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["generation_trigger_evidenced", "witness_definition_evidenced", "naming_form_evidenced", "zoom_entitlement_evidenced", "late_report_evidenced", "revelation_amendment_evidenced", "report_zoom_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["token_count_339", "ucr_header", "ucr_a_header", "combat_ucr_family", "citizen_death_ucr_a", "citizen_missing_ucr_a", "feed_no_ucr", "crime_witness_family", "reports_bind", "announce_zoom_binds"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	if Owner.census()["classes"] != 10: fails.append("class census")
	# On-event classes generate unwitnessed; witnessed-only do not.
	for c in ["fortress_military", "sparring", "hunting"]:
		if not Owner.generate(c, false, false)["report_generated"]: fails.append("on-event " + c)
	for c in ["invader_before_discovery", "werebeast_attack", "alias_agent_violence", "crime_and_brawl"]:
		var un: Dictionary = Owner.generate(c, false, false)
		if un["report_generated"]: fails.append("unwitnessed withheld " + c)
		if un["consumes_retention"] or un["page_count_delta"] != 0 or un["announcement_count_delta"] != 0:
			fails.append("withheld leaks " + c)
		if not Owner.generate(c, true, false)["report_generated"]: fails.append("witnessed generates " + c)
	# Unseen cavern / sealed: nothing until discovery/opening, no count leak.
	for c in ["wildlife_unbreached_cavern", "sealed_area_combat"]:
		var un2: Dictionary = Owner.generate(c, false, false)
		if un2["report_generated"] or un2["page_count_delta"] != 0: fails.append("unseen withheld " + c)
		if not Owner.generate(c, false, true)["report_generated"]: fails.append("discovery generates " + c)
		if Owner.announcement_zoom(c, false, false)["zoom_allowed"]: fails.append("unseen zoom refused " + c)
	# Vampire feeding: announcement only, never a report, witnessed or corpse-only.
	for w in [true, false]:
		var v: Dictionary = Owner.generate("vampire_feeding", w, w)
		if v["report_generated"] or not v["announcement_only"]: fails.append("vampire no report")
	if Owner.late_report("vampire_feeding", "corpse_wounds")["late_report_generated"]: fails.append("vampire late no report")
	if not Owner.late_report("vampire_feeding", "corpse_wounds")["announcement_traces_only"]: fails.append("vampire traces only")
	# Naming: alias assumed name, unestablished true identity never named.
	if String(Owner.naming_form("alias_agent_violence", false)["naming"]).find("assumed") < 0: fails.append("alias assumed name")
	if Owner.naming_form("alias_agent_violence", false)["names_true_identity"]: fails.append("alias true name leak")
	if Owner.naming_form("fortress_military", false)["names_true_identity"]: fails.append("unestablished true name leak")
	if not Owner.naming_form("fortress_military", true)["names_true_identity"]: fails.append("established true name")
	# Zoom: announcement log only per row; reports list never zooms.
	if not Owner.announcement_zoom("fortress_military", false, false)["zoom_allowed"]: fails.append("military announce zoom")
	if Owner.announcement_zoom("alias_agent_violence", false, false)["zoom_allowed"]: fails.append("alias unseen zoom refused")
	for c in Owner.TABLE.keys():
		if Owner.report_zoom(c)["zoom_allowed"]: fails.append("report zoom refused " + c)
	# Late reports and revelation: stale stands, never silently rewritten.
	if not Owner.late_report("wildlife_unbreached_cavern", "corpse_wounds")["late_report_generated"]: fails.append("late corpse report")
	if Owner.late_report("crime_and_brawl", "telepathy")["ok"]: fails.append("unknown evidence refused")
	var rev: Dictionary = Owner.reveal("alias_agent_violence", "assumed_name_quoted_tell interim")
	if rev["silently_rewritten"] or String(rev["naming_kept"]).find("assumed") < 0: fails.append("revelation stands stale")
	# Unknown class refused everywhere.
	if Owner.generate("dragon_hoard", true, true)["ok"]: fails.append("unknown class refused")
	if Owner.row("dragon_hoard")["ok"]: fails.append("unknown row refused")
	if fails.is_empty(): print("verify_prompt_13_11_gate PASS PARTIAL census classes 10 VERIFY-108-01-F18-13-11-report-entitlement"); quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
