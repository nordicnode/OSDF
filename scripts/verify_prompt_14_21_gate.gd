extends SceneTree
## Prompt 14.21 gate PASS PARTIAL VERIFY-187-01-F18-14-21-substream
const Owner = preload("res://scripts/substream_derivation_register.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["per_entity_substream_evidenced", "derivation_key_evidenced", "purpose_catalogue_evidenced", "topology_branch_evidenced", "id_reuse_per_class_evidenced", "generation_component_evidenced", "variable_draw_sites_evidenced", "duplicate_name_retry_evidenced", "placement_retry_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["worldgen_seed_binds_evidenced", "bounded_draw_fixed_count_evidenced", "bounded_draw_zero_when_max_le_1_evidenced", "single_global_stream_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["derivation_key", "purpose_catalogue", "topology_branch", "id_reuse_check", "generation_component", "variable_draw_rows", "draw_count_rule", "isolation_surface", "coupling_recording", "persistence", "unknown_substream", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 45 or reachable != 42 or Owner.census()["rows"] != 45 or Owner.census()["impossible"] != 3: fails.append("census")
	if Owner.row("job_entities", "generation_component")["reachable"]: fails.append("generation impossible job")
	if Owner.row("building_entities", "isolation_surface")["reachable"]: fails.append("isolation impossible building")
	if Owner.row("plant_entities", "variable_draw_rows")["reachable"]: fails.append("variable impossible plant")
	if Owner.row("unit_entities", "derivation_key")["reachable"] != true: fails.append("unit derivation reachable")
	if Owner.derivation_key("creatures", "combat", 7, "mood") == Owner.derivation_key("creatures", "combat", 7, "naming"): fails.append("purpose separates key")
	if Owner.derivation_key("creatures", "combat", 7, "mood") == Owner.derivation_key("creatures", "combat", 8, "mood"): fails.append("entity separates key")
	if Owner.derivation_key("creatures", "combat", 7, "mood") != Owner.derivation_key("creatures", "combat", 7, "mood"): fails.append("key deterministic")
	if Owner.row("unit_entities", "derivation_key")["behaviour"] == Owner.row("unit_entities", "purpose_catalogue")["behaviour"]: fails.append("key distinct from catalogue")
	if Owner.row("unit_entities", "variable_draw_rows")["behaviour"] == Owner.row("unit_entities", "draw_count_rule")["behaviour"]: fails.append("variable distinct from fixed")
	if Owner.row("siege_list", "derivation_key")["ok"]: fails.append("unknown surface refused")
	if Owner.row("unit_entities", "substream")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean substream")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_21_gate PASS PARTIAL census rows 45 reachable 42 VERIFY-187-01-F18-14-21-substream"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
