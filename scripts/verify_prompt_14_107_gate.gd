extends SceneTree
## Prompt 14.107 gate PASS PARTIAL VERIFY-280-01-F18-14-107-summons
const Owner = preload("res://scripts/scheduler_reciprocity_summons_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["summoned_subject_evidenced", "summoner_evidenced", "summoned_party_evidenced", "summons_beneficiary_evidenced", "summons_trigger_evidenced", "summons_scope_evidenced", "summons_deadline_evidenced", "excuse_rule_evidenced", "summons_display_rule_evidenced", "summons_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["necromancer_summons_worldgen_evidenced", "election_results_announcement_evidenced", "manager_order_binds_evidenced", "mandate_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "manager_precedence_binds_evidenced", "job_list_x_removes_worker_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["summons_census", "summons_tuple", "summons_rule", "refusal_expiry_boundary", "hazard_labelling", "summons_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 50 or c["reachable"] != 48 or c["impossible"] != 2: fails.append("summons census")
	if Owner.reachable("seasonal_and_repeat_entries", "excuse_rule"): fails.append("impossible 1")
	if Owner.reachable("hauling_and_labour_lists", "summoned_party"): fails.append("impossible 2")
	if not Owner.reachable("manager_order_queues", "summons_scope"): fails.append("reachable")
	if Owner.reachable("lottery", "summons_scope") or Owner.reachable("manager_order_queues", "sideways"): fails.append("unknown reachable")
	if Owner.summon_case(true, true, true, true, true, true) != "summoned_rowed_summoner_party_beneficiary_trigger_scope_stated_never_issued_or_unsummoned": fails.append("summon")
	if Owner.summon_case(false, true, true, true, true, true) != "summons_refused_no_rowed_summoner_nothing_summoned_stated": fails.append("unrowed summoner")
	if Owner.summon_case(true, false, true, true, true, true) != "summons_refused_no_rowed_summoned_party_nothing_summoned_stated": fails.append("unrowed party")
	if Owner.summon_case(true, true, false, true, true, true) != "summons_refused_no_rowed_beneficiary_nothing_summoned_stated": fails.append("unrowed beneficiary")
	if Owner.summon_case(true, true, true, false, true, true) != "summons_refused_no_rowed_trigger_nothing_summoned_stated": fails.append("unrowed trigger")
	if Owner.summon_case(true, true, true, true, false, true) != "summons_refused_no_rowed_scope_nothing_summoned_stated": fails.append("unrowed scope")
	if Owner.summon_case(true, true, true, true, true, false) != "refused_beyond_rowed_scope_stated_never_summoned_or_no_summons": fails.append("refused beyond")
	if Owner.present("issued", true, "summoned") != "summoned_rowed_deadline_stated_never_merely_issued": fails.append("summoned")
	if Owner.present("issued", true, "conditional") != "conditional_rowed_deadline_stated_never_summoned_or_void": fails.append("conditional")
	if Owner.present("issued", true, "acknowledged") != "acknowledged_rowed_deadline_stated_never_refused_or_summoned": fails.append("acknowledged")
	if Owner.present("issued", true, "refused") != "refused_rowed_deadline_stated_never_expired_or_no_summons": fails.append("refused outcome")
	if Owner.present("issued", true, "expired") != "expired_rowed_deadline_stated_never_excused_or_no_summons": fails.append("expired")
	if Owner.present("issued", true, "excused") != "excused_rowed_deadline_stated_never_void_or_no_summons": fails.append("excused")
	if Owner.present("issued", true, "void") != "void_rowed_deadline_stated_never_conditional_or_no_summons": fails.append("void")
	if Owner.present("issued", true, "") != "issued_rowed_deadline_stated_never_summoned_or_unsummoned": fails.append("issued")
	if Owner.present("issued", false, "summoned") != "presentation_refused_no_rowed_deadline_case_held_issued_stated_never_summoned": fails.append("present unrowed")
	if Owner.present("unsummoned", true, "summoned") != "presentation_refused_state_unsummoned_stated_never_summoned": fails.append("present unsummoned")
	if Owner.present("sideways", true, "summoned") != "refused": fails.append("present refused")
	if Owner.refuse("issued", true) != "refused_rowed_rule_stated_never_expired_void_or_no_summons": fails.append("refuse")
	if Owner.refuse("issued", false) != "refusal_refused_no_rowed_rule_case_held_stated_never_refused": fails.append("refuse unrowed")
	if Owner.refuse("acknowledged", true) != "refusal_refused_state_acknowledged_stated_never_refused": fails.append("refuse acknowledged")
	if Owner.expire("acknowledged", true, true) != "expired_rowed_deadline_elapsed_stated_never_excused_or_no_summons": fails.append("expire")
	if Owner.expire("acknowledged", true, false) != "standing_rowed_deadline_unelapsed_stated_never_expired": fails.append("standing")
	if Owner.expire("acknowledged", false, true) != "expiry_refused_no_rowed_deadline_case_held_stated_never_expired": fails.append("expire unrowed")
	if Owner.expire("refused", true, true) != "expiry_refused_state_refused_stated_never_expired": fails.append("expire refused")
	if Owner.excuse("acknowledged", true) != "excused_rowed_rule_stated_never_void_expired_or_no_summons": fails.append("excuse")
	if Owner.excuse("acknowledged", false) != "excuse_refused_no_rowed_rule_case_held_stated_never_excused": fails.append("excuse unrowed")
	if Owner.excuse("expired", true) != "excuse_refused_state_expired_stated_never_excused": fails.append("excuse expired")
	if Owner.void_case("acknowledged", true) != "void_rowed_rule_stated_never_conditional_excused_or_no_summons": fails.append("void case")
	if Owner.void_case("acknowledged", false) != "void_refused_no_rowed_rule_case_held_stated_never_void": fails.append("void unrowed")
	if Owner.void_case("excused", true) != "void_refused_state_excused_stated_never_void": fails.append("void excused")
	for ev in ["no_subject", "no_summoner", "no_party", "no_beneficiary", "no_trigger", "no_scope", "no_deadline", "no_excuse_rule", "no_display_rule", "no_summons"]:
		if Owner.boundary(ev) == "refused" or Owner.boundary(ev) == "": fails.append("boundary " + ev)
	if Owner.boundary("sideways") != "refused": fails.append("b refused")
	var vs := ["unsummoned", "issued", "summoned", "conditional", "acknowledged", "refused", "expired", "excused", "void", "no_summons"]
	for v in vs:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	for i in 9:
		if Owner.variant_state(vs[i]) == Owner.variant_state(vs[i + 1]): fails.append("distinct " + str(i))
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload")
	if Owner.row("lottery", "summons_census")["ok"]: fails.append("unknown surface")
	if Owner.row("manager_order_queues", "summons")["ok"]: fails.append("unknown form")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard " + h)
	if not Owner.assess(false, false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean")
	for i in 8:
		var arr := [false, false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6], arr[7])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_107_gate PASS PARTIAL census combinations 50 reachable 48 VERIFY-280-01-F18-14-107-summons"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
