extends SceneTree
## Prompt 14.79 gate PASS PARTIAL VERIFY-252-01-F18-14-79-ordering
const Owner = preload("res://scripts/scheduler_ordering_forms.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["ordering_key_evidenced", "comparison_rule_evidenced", "tie_break_rule_evidenced", "insertion_position_evidenced", "reordering_trigger_evidenced", "order_recording_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["joblist_bind_evidenced", "stockpiles_bind_evidenced", "buildjob_now_bind_evidenced", "manager_binds_evidenced", "manager_promote_bind_evidenced", "cancel_suspended_announcements_evidenced", "auction_heap_cap_evidenced", "designation_priority_strict_evidenced", "caravan_seasons_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	for s in Owner.SURFACES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(s, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + form)
			for fld in ["ordering_census", "ordering_tuple", "key_comparison_tie", "insertion_reorder_boundary", "hazard_labelling", "ordering_surface", "persistence", "unknown_surface", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + form + " " + fld)
	if n != 30: fails.append("row census")
	var c: Dictionary = Owner.census()
	if c["combinations"] != 40 or c["reachable"] != 38 or c["impossible"] != 2: fails.append("ordering census")
	if Owner.reachable("seasonal_trigger_entries", "reordering_trigger"): fails.append("scoped impossible 1")
	if Owner.reachable("siege_ambush_checks", "insertion_position_rule"): fails.append("scoped impossible 2")
	if not Owner.reachable("timed_event_rows", "ordering_key") or not Owner.reachable("periodic_update_steps", "tie_break_rule"): fails.append("reachable forms")
	if Owner.reachable("lottery", "ordering_key") or Owner.reachable("timed_event_rows", "sideways"): fails.append("unknown refused reachable")
	if Owner.order(12, "total", "ascending", true) != "ordered_kind_total_direction_ascending_elements_12_stated_never_unordered": fails.append("order asc interim")
	if Owner.order(12, "stable", "descending", true) != "ordered_kind_stable_direction_descending_elements_12_stated_never_unordered": fails.append("order desc interim")
	if Owner.order(0, "total", "ascending", true) != "ordered_empty_subject_stated_never_unordered": fails.append("order empty interim")
	if Owner.order(12, "none", "ascending", true) != "no_order_kind_none_elements_12_stated_never_unordered": fails.append("order none interim")
	if Owner.order(12, "total", "ascending", false) != "order_refused_no_rowed_ordering_key_nothing_ordered_stated": fails.append("order unrowed interim")
	if Owner.order(12, "sideways", "ascending", true) != "order_refused_unrowed_kind_nothing_ordered_stated": fails.append("order unrowed kind interim")
	if Owner.compare(100, 200, true) != "a_before_b_key_100_lt_200_stated": fails.append("compare lt interim")
	if Owner.compare(200, 100, true) != "b_before_a_key_100_lt_200_stated": fails.append("compare gt interim")
	if Owner.compare(100, 100, true) != "tied_key_100_earliest_first_rowed_tie_break_stated_never_unordered": fails.append("compare tied interim")
	if Owner.compare(100, 100, false) != "tied_key_100_held_no_rowed_tie_break_stated_never_unordered": fails.append("compare tied held interim")
	if Owner.insert(3, 10, true) != "inserted_at_position_3_of_10_neighbours_shifted_stated_never_either_end": fails.append("insert interim")
	if Owner.insert(0, 10, true) != "inserted_at_position_0_of_10_neighbours_shifted_stated_never_either_end": fails.append("insert head rowed interim")
	if Owner.insert(10, 10, true) != "inserted_at_position_10_of_10_neighbours_shifted_stated_never_either_end": fails.append("insert tail rowed interim")
	if Owner.insert(3, 10, false) != "insertion_refused_no_rowed_position_rule_stated_neighbours_unchanged": fails.append("insert unrowed interim")
	if Owner.reorder(4, true) != "reordered_elements_moved_4_stated_never_stable": fails.append("reorder interim")
	if Owner.reorder(0, true) != "stable_no_element_moved_stated_never_reordered": fails.append("reorder stable interim")
	if Owner.reorder(4, false) != "reorder_refused_no_rowed_trigger_order_unchanged_stated_never_reordered_silently": fails.append("reorder unrowed interim")
	if Owner.boundary("no_subject") != "no_ordered_subject_absence_stated_never_blank": fails.append("boundary subject interim")
	if Owner.boundary("no_key") != "no_ordering_key_absence_stated_nothing_ordered": fails.append("boundary key interim")
	if Owner.boundary("no_comparison_rule") != "no_comparison_rule_absence_stated_nothing_ordered": fails.append("boundary comparison interim")
	if Owner.boundary("no_tie_break") != "no_tie_break_rule_absence_stated_tied_held": fails.append("boundary tie interim")
	if Owner.boundary("no_insertion_position") != "no_insertion_position_absence_stated_nothing_inserted": fails.append("boundary insertion interim")
	if Owner.boundary("no_order") != "no_order_kind_none_stated_never_unordered": fails.append("boundary none interim")
	if Owner.boundary("sideways") != "refused": fails.append("boundary refused interim")
	if Owner.order(-1, "total", "ascending", true) != "refused" or Owner.order(12, "total", "sideways", true) != "refused": fails.append("order refused")
	if Owner.insert(11, 10, true) != "refused" or Owner.insert(-1, 10, true) != "refused": fails.append("insert refused")
	if Owner.reorder(-1, true) != "refused": fails.append("reorder refused")
	for v in Owner.VARIANTS:
		if Owner.variant_state(v) == "refused" or Owner.variant_state(v) == "": fails.append("variant " + v)
	if Owner.variant_state("unordered") == Owner.variant_state("ordered"): fails.append("variants distinct 0")
	if Owner.variant_state("ordered") == Owner.variant_state("ascending"): fails.append("variants distinct 1")
	if Owner.variant_state("ascending") == Owner.variant_state("descending"): fails.append("variants distinct 2")
	if Owner.variant_state("descending") == Owner.variant_state("tied"): fails.append("variants distinct 3")
	if Owner.variant_state("tied") == Owner.variant_state("reordered"): fails.append("variants distinct 4")
	if Owner.variant_state("reordered") == Owner.variant_state("stable"): fails.append("variants distinct 5")
	if Owner.variant_state("stable") == Owner.variant_state("unstable"): fails.append("variants distinct 6")
	if Owner.variant_state("unstable") == Owner.variant_state("no_order"): fails.append("variants distinct 7")
	if Owner.variant_state("tied") == Owner.variant_state("unordered"): fails.append("variants distinct 8")
	if Owner.variant_state("sideways") != "refused": fails.append("variant refused")
	for s in Owner.SURFACES:
		if Owner.state_after_reload(s) != s: fails.append("reload survival " + s)
	if Owner.state_after_reload("lottery") != "refused": fails.append("unknown reload refused")
	if Owner.row("lottery", "ordering_census")["ok"]: fails.append("unknown surface row refused")
	if Owner.row("timed_event_rows", "ordering")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean ordering")
	for i in 7:
		var arr := [false, false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5], arr[6])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_79_gate PASS PARTIAL census combinations 40 reachable 38 VERIFY-252-01-F18-14-79-ordering"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
