extends SceneTree
## Prompt 14.27 gate PASS PARTIAL VERIFY-193-01-F18-14-27-degradation
const Owner = preload("res://scripts/degradation_cadences.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["rot_period_evidenced", "rot_offset_evidenced", "eligible_states_evidenced", "same_tick_precedence_evidenced", "refuse_wear_rate_evidenced", "miasma_emission_rate_evidenced", "damage_decay_evidenced", "contaminant_drying_evidenced", "barrel_liquid_evaporation_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["rots_templates_34_evidenced", "generates_miasma_14_separate_flag_evidenced", "evaporates_tears_spit_sweat_only_evidenced", "material_templates_70_evidenced", "inv_wear_verb_bind_evidenced", "flag_derived_outcomes_evidenced", "wear_points_per_level_806400_evidenced", "worn_clothing_2yr_per_level_evidenced", "stored_organic_100yr_per_level_bug6003_evidenced", "burning_10_points_per_tick_evidenced", "refuse_stockpile_wears_clothing_armour_evidenced", "food_rot_categories_protected_places_evidenced", "miasma_dark_subterranean_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["class_rows", "period_offset", "eligible_states", "same_tick_precedence", "boundary_save", "assertable_surface", "divergence_labelling", "tuple_fields", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 54 or reachable != 52 or Owner.census()["rows"] != 54 or Owner.census()["impossible"] != 2: fails.append("census")
	if not Owner.row("clothing_item_wear", "period_offset")["reachable"]: fails.append("wear period pinned reachable")
	if Owner.row("damage_decay", "period_offset")["reachable"]: fails.append("damage period impossible")
	if Owner.row("contaminant_drying", "period_offset")["reachable"]: fails.append("drying period impossible")
	if Owner.row("rots_material", "period_offset")["reachable"] != true: fails.append("rot period reachable")
	if Owner.interim_period("rots_material") != 33600: fails.append("rot interim period")
	if Owner.interim_period("evaporates_material") != 600: fails.append("evaporation interim period")
	if Owner.interim_period("clothing_item_wear") != 806400: fails.append("worn clothing 2yr per level pinned")
	if Owner.WEAR_POINTS_PER_LEVEL != 806400 or Owner.STORED_ORGANIC_TICKS_PER_LEVEL != 40320000: fails.append("wear constants pinned")
	if Owner.BURNING_POINTS_PER_TICK != 10 or Owner.BURNING_PRISTINE_CONSUMED_TICKS != 322560: fails.append("burning pinned")
	if Owner.food_rots("meat", "stockpile") != 0 or Owner.food_rots("meat", "barrel_corridor") != 1: fails.append("barrel alone no protection")
	if Owner.food_rots("raw_fish", "stockpile") != 1 or Owner.food_rots("fat", "floor") != 0 or Owner.food_rots("egg", "nest_box") != 0: fails.append("food rot categories pinned")
	if Owner.food_rots("unknown_cat", "floor") != -1: fails.append("unknown food refused")
	if not Owner.miasma_generates(true, true) or Owner.miasma_generates(false, true) or Owner.miasma_generates(true, false): fails.append("miasma dark subterranean only")
	if Owner.interim_period("barrel_liquid") != -1: fails.append("barrel liquid no evaporation period")
	if not Owner.is_evidenced_class("generates_miasma_material"): fails.append("miasma evidenced class")
	if Owner.is_evidenced_class("damage_decay"): fails.append("damage decay unevidenced")
	if not Owner.eligible("rots_material", "stockpiled"): fails.append("rot stockpiled eligible")
	if not Owner.eligible("rots_material", "contained"): fails.append("rot contained eligible")
	if not Owner.eligible("rots_material", "on_corpse"): fails.append("rot on corpse eligible")
	if Owner.eligible("rots_material", "worn"): fails.append("rot worn holds interim")
	if not Owner.eligible("clothing_item_wear", "worn") or not Owner.eligible("clothing_item_wear", "refuse_stockpile"): fails.append("wear eligible worn and refuse")
	if Owner.eligible("evaporates_material", "in_barrel"): fails.append("barrel liquid never evaporates")
	if not Owner.consumer_wins_same_tick("consumption"): fails.append("eater wins same tick interim")
	if not Owner.consumer_wins_same_tick("butchery"): fails.append("butcher wins same tick interim")
	if not Owner.consumer_wins_same_tick("hauling"): fails.append("hauler wins same tick interim")
	if Owner.consumer_wins_same_tick("degradation"): fails.append("degradation itself no consumer win")
	if Owner.fires_across_save_load(false, true) != 1: fails.append("straddle fires once")
	if Owner.fires_across_save_load(true, true) != 0: fails.append("straddle never doubles")
	if Owner.fires_across_save_load(false, false) != 0: fails.append("not due never fires")
	if Owner.row("rots_material", "class_rows")["behaviour"] == Owner.row("rots_material", "period_offset")["behaviour"]: fails.append("class distinct from period")
	if Owner.row("food_spoilage", "class_rows")["ok"]: fails.append("uniform spoilage refused")
	if Owner.row("rots_material", "cadence")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean degradation")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_27_gate PASS PARTIAL census rows 54 reachable 52 VERIFY-193-01-F18-14-27-degradation"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
