extends SceneTree
## Prompt 14.34 gate PASS PARTIAL VERIFY-200-01-F18-14-34-terminals
const Owner = preload("res://scripts/degradation_terminals.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["terminal_state_evidenced", "terminal_threshold_evidenced", "residue_identity_evidenced", "reference_transfer_evidenced", "slot_reuse_evidenced", "contents_spoilage_evidenced", "liquid_evaporation_rate_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["rots_templates_34_evidenced", "generates_miasma_14_separate_flag_evidenced", "evaporates_tears_spit_sweat_only_evidenced", "wear_presentation_marker_evidenced", "inv_wear_verb_bind_evidenced", "wear_levels_value_destroyed_terminal_evidenced", "rot_three_terminals_evidenced", "liquid_evaporation_conditions_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["chain_census", "terminal_state", "reference_cleanup", "residue_identity", "id_slot_reuse", "interruption_arrest", "observable_surface", "hazard_labelling", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 42 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 12: fails.append("census")
	if Owner.terminal_fate("rots_material") != "converted_to_remains_refuse": fails.append("rot terminal interim")
	if Owner.terminal_fate("generates_miasma_material") != "deleted_after_miasma": fails.append("miasma terminal interim")
	if Owner.terminal_fate("evaporates_material") != "deleted_no_residue": fails.append("evaporation terminal interim")
	if Owner.terminal_fate("clothing_item_wear") != "destroyed_no_residue": fails.append("wear terminal interim")
	if Owner.terminal_fate("contents_spoilage") != "": fails.append("contents spoilage no-evidence refused fate")
	if Owner.terminal_fate("generic_liquid_evaporation") != "": fails.append("generic evaporation no-evidence refused fate")
	if Owner.terminal_fate("retired_chain") != "": fails.append("unknown chain refused fate")
	var fates := {}
	for s in ["rots_material", "generates_miasma_material", "evaporates_material", "clothing_item_wear"]:
		fates[Owner.terminal_fate(s)] = true
		if Owner.references_transfer(s): fails.append("references never transfer interim " + s)
		if Owner.id_reused(s): fails.append("id tombstoned never reused interim " + s)
		if Owner.terminal_reversible(s): fails.append("terminal never reversed interim " + s)
	if fates.size() != 4: fails.append("four distinct terminal fates, wear destroyed not rags")
	if Owner.wear_level(0) != 0 or Owner.wear_level(806399) != 0 or Owner.wear_level(806400) != 1 or Owner.wear_level(3225600) != 4: fails.append("wear level thresholds pinned")
	if Owner.wear_value_percent(0) != 100 or Owner.wear_value_percent(1) != 75 or Owner.wear_value_percent(2) != 50 or Owner.wear_value_percent(3) != 25 or Owner.wear_value_percent(4) != 0: fails.append("wear value pinned")
	if Owner.rot_terminal("corpse") != "skeleton_persistent" or Owner.rot_terminal("vermin_remains") != "vanishes_no_bones_no_miasma" or Owner.rot_terminal("severed_part") != "bone_item" or Owner.rot_terminal("unknown") != "": fails.append("rot three terminals pinned")
	if not Owner.liquid_evaporates(1, false, false) or Owner.liquid_evaporates(2, false, false) or Owner.liquid_evaporates(1, false, true) or not Owner.liquid_evaporates(7, true, false): fails.append("liquid evaporation conditions pinned")
	if not Owner.residue_created("rots_material"): fails.append("rot residue interim")
	for s in ["generates_miasma_material", "evaporates_material", "clothing_item_wear", "contents_spoilage"]:
		if Owner.residue_created(s): fails.append("no residue interim " + s)
	for rc in ["jobs", "claims", "container_contents", "stockpile_membership", "worn_held_slots", "stocks_aggregate", "designations", "ownership", "schedules"]:
		if not Owner.cleanup_before_terminal(rc): fails.append("cleanup before terminal interim " + rc)
	if Owner.cleanup_before_terminal("iteration_order"): fails.append("unknown reference class refused")
	if Owner.row("contents_spoilage", "terminal_state")["reachable"]: fails.append("no-evidence terminal impossible printed")
	if Owner.row("generic_liquid_evaporation", "reference_cleanup")["reachable"]: fails.append("no-evidence cleanup impossible printed")
	if Owner.row("rots_material", "chain_census")["behaviour"] == Owner.row("rots_material", "terminal_state")["behaviour"]: fails.append("census distinct from terminal")
	if Owner.row("retired_chain", "chain_census")["ok"]: fails.append("unknown chain refused")
	if Owner.row("rots_material", "private_terminal")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean terminals")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_34_gate PASS PARTIAL census rows 54 reachable 42 VERIFY-200-01-F18-14-34-terminals"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
