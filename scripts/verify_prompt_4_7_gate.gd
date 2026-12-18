extends SceneTree
func _init() -> void:
	var fails: Array[String] = []
	if SpeciesRegistry.LEAD_ABOVE + SpeciesRegistry.LEAD_CAVERN != 488: fails.append("lead sum")
	if SpeciesRegistry.denominator_text().contains("488 species"): fails.append("exact total asserted")
	var rows := SpeciesRegistry.rows()
	if rows.size() != CreatureTable.SPAWNABLE_SPECIES_IDS.size(): fails.append("row count")
	for r in rows:
		if int(r["glyph"]) < 0 or int(r["fg"]) < 0: fails.append("missing tile/colour " + str(r["species"]))
	for id in SpeciesRegistry.SPOT:
		var sp: Dictionary = CreatureTable.SPECIES_TABLE.get(id, {})
		if sp.is_empty(): fails.append("spot missing " + id)
	if SpeciesRegistry.spawn_gate("cat") != "": fails.append("cat gate")
	if not SpeciesRegistry.spawn_gate("no_such_species").contains("no_such_species"): fails.append("missing row unnamed")
	if SpeciesRegistry.anim_shares_sum() != 30: fails.append("anim shares")
	if SpeciesRegistry.anim_row_count() != 30: fails.append("anim rows != 30")
	for r in AnimatedGlyphs.CATALOGUE:
		if str(r[4]) == "": fails.append("anim row no VRF " + str(r[0]))
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-4.7-species-remainder","VRF-4.7-species-overlap","VRF-4.7-species-denominator","VRF-4.7-caste-total","VRF-4.7-reconciliation-overlap","VRF-4.7-animation-entry-count"]:
		if reg.count(id) < 1: fails.append("register missing " + id)
	if fails.is_empty(): print("PROMPT_4_7_GATE PASS PARTIAL carried=418 discharged=8 rows=", rows.size())
	else: print("PROMPT_4_7_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
