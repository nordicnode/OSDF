extends SceneTree
## Prompt 14.28 gate PASS PARTIAL VERIFY-194-01-F18-14-28-exempt
const Owner = preload("res://scripts/exempt_tier_material_state.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["exempt_tier_token_evidenced", "frozen_regime_evidenced", "sealed_regime_evidenced", "off_map_regime_evidenced", "catch_up_regime_evidenced", "full_decay_regime_evidenced", "discovery_state_evidenced", "exploit_trap_shape_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["mischief_cage_announcement_evidenced", "mischief_chain_announcement_evidenced", "cage_chain_building_justice_binds_evidenced", "rots_templates_34_evidenced", "generates_miasma_14_separate_flag_evidenced", "evaporates_tears_spit_sweat_only_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["regime_table", "catch_up_cap", "period_citation", "discovery_consequence", "exploit_ruling", "trap_ruling", "assertable_surface", "tuple_fields", "unevidenced_labelling", "persistence", "unknown_tier", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 41 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 4: fails.append("census")
	for s in ["sealed_tier", "caged_tier", "chained_tier", "unrevealed_tier"]:
		if Owner.row(s, "catch_up_cap")["reachable"]: fails.append("cap impossible " + s)
	if Owner.row("off_map_tier", "catch_up_cap")["reachable"] != true: fails.append("off-map cap reachable")
	if Owner.regime("sealed_tier") != "frozen": fails.append("sealed frozen interim")
	if Owner.regime("unrevealed_tier") != "frozen": fails.append("unrevealed frozen interim")
	if Owner.regime("caged_tier") != "full_decay": fails.append("caged full decay interim")
	if Owner.regime("chained_tier") != "full_decay": fails.append("chained full decay interim")
	if Owner.regime("off_map_tier") != "catch_up": fails.append("off-map catch-up interim")
	if Owner.regime("retired_tier") != "": fails.append("unknown tier refused regime")
	if Owner.catch_up_cap("off_map_tier") != 10: fails.append("catch-up cap interim")
	if Owner.catch_up_cap("sealed_tier") != -1: fails.append("frozen refused cap")
	if Owner.catch_up_cap("caged_tier") != -1: fails.append("full decay refused cap")
	if Owner.material_flag("food") != "rots": fails.append("food rots flag")
	if Owner.material_flag("sweat") != "evaporates": fails.append("sweat evaporates flag")
	if Owner.material_flag("liquid") != "": fails.append("generic liquid no flag")
	if Owner.material_flag("worn_gear") != "": fails.append("worn gear no flag")
	if not Owner.generates_miasma("corpse"): fails.append("corpse miasma flag")
	if Owner.generates_miasma("food"): fails.append("food no miasma interim")
	if Owner.periods_applied("sealed_tier", "food", 100) != 0: fails.append("sealed food frozen interim")
	if Owner.periods_applied("unrevealed_tier", "corpse", 100) != 0: fails.append("unrevealed corpse frozen interim")
	if Owner.periods_applied("caged_tier", "corpse", 100) != 100: fails.append("caged corpse full decay interim")
	if Owner.periods_applied("chained_tier", "refuse", 7) != 7: fails.append("chained refuse full decay interim")
	if Owner.periods_applied("off_map_tier", "liquid", 100) != 0: fails.append("off-map generic liquid never evaporates")
	if Owner.periods_applied("off_map_tier", "sweat", 100) != 10: fails.append("off-map catch-up capped")
	if Owner.periods_applied("off_map_tier", "food", 3) != 3: fails.append("off-map catch-up under cap")
	if Owner.periods_applied("caged_tier", "worn_gear", 100) != 0: fails.append("flagless gear never rots")
	if Owner.periods_applied("retired_tier", "food", 100) != 0: fails.append("unknown tier no periods")
	if Owner.row("sealed_tier", "regime_table")["behaviour"] == Owner.row("sealed_tier", "discovery_consequence")["behaviour"]: fails.append("regime distinct from discovery")
	if Owner.row("retired_tier", "regime_table")["ok"]: fails.append("unknown tier refused")
	if Owner.row("sealed_tier", "decay_clock")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean exempt tier")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_28_gate PASS PARTIAL census rows 45 reachable 41 VERIFY-194-01-F18-14-28-exempt"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
