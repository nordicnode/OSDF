extends SceneTree
## Prompt 17.8 gate PARTIAL VRF-17.8-unit-identity-keys open.
## Fixture-only staged records (6.14); cleanup drops arrays.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var U = load("res://scripts/unit_list_identity_keys.gd")
	var S = load("res://scripts/unit_list_shell.gd")
	if not U.validate().is_empty(): fails += 1; lines.append("validate")
	# Duplicate full names, supplied reversed: order by stable ID.
	var dup_b := {"id":22,"name":"Urist Namesake","species":"dwarf","citizen":true,"profession":"Miner","nickname":"Pick","alias":"Zqxhiddenalias","alias_entitled":false,"translated_name":"Qwxtranslated","translated_entitled":false}
	var dup_a := {"id":11,"name":"Urist Namesake","species":"dwarf","citizen":true,"profession":"Mason"}
	var other := {"id":33,"name":"Asob Other","species":"dwarf","citizen":true,"profession":"Farmer"}
	var rows: Array = U.order_rows([dup_b, other, dup_a])
	if int(rows[0].id) != 11 or int(rows[2].id) != 22: fails += 1; lines.append("duplicate order "+str(rows.map(func(r): return r.id)))
	if not U.has_visible_collision(rows): fails += 1; lines.append("collision flag")
	# Search: entitled forms match, unentitled alias/translated never.
	if U.search_matches(rows, "Namesake").size() != 2: fails += 1; lines.append("search name")
	if U.search_matches(rows, "Pick").size() != 1: fails += 1; lines.append("search nickname")
	if U.search_matches(rows, "Miner").size() != 1: fails += 1; lines.append("search profession")
	if U.search_matches(rows, "Zqxhiddenalias").size() != 0: fails += 1; lines.append("alias leak")
	if U.search_matches(rows, "Qwxtranslated").size() != 0: fails += 1; lines.append("translated leak")
	if U.matched_fields(dup_b, "Pick") != ["nickname"]: fails += 1; lines.append("matched fields")
	dup_b["alias_entitled"] = true
	if U.search_matches(rows, "Zqxhiddenalias").size() != 1: fails += 1; lines.append("entitled alias")
	dup_b["alias_entitled"] = false
	# Dead namesake tombstoned; migrant namesake distinct ID.
	var dead := {"id":44,"name":"Urist Namesake","species":"dwarf","citizen":true,"deceased":true}
	var tombs: Dictionary = U.register_tombstone({}, dead)
	if U.tombstone_state(dead) != "dead_tombstoned": fails += 1; lines.append("tombstone state")
	if U.id_reuse_allowed(44, tombs): fails += 1; lines.append("id reuse")
	var migrant := {"id":55,"name":"Urist Namesake","species":"dwarf","citizen":true}
	if int(migrant.id) == int(dead.id): fails += 1; lines.append("namesake inherits")
	if U.reference_render(44, [migrant], tombs) != "Urist Namesake": fails += 1; lines.append("historical render")
	if U.reference_render(55, [migrant], tombs) != "Urist Namesake": fails += 1; lines.append("live render")
	# Missing returns: same ID resumes, no lookalike minted.
	var miss := {"id":66,"name":"Lost Namesake","missing":true}
	var resumed: Dictionary = U.resume_missing(miss, U.register_tombstone({}, miss))
	if int(resumed.id) != 66 or resumed.unit.has("missing"): fails += 1; lines.append("resume missing")
	# Rename selected row so it re-sorts: selector follows ID.
	var sel_id := 22
	dup_b["name"] = "Zzz Renamed"
	var rerows: Array = U.order_rows([dup_a, other, dup_b])
	var idx: int = U.resolve_selector(rerows, sel_id, 0)
	if idx < 0 or int(rerows[idx].id) != sel_id: fails += 1; lines.append("selector rename")
	if U.search_matches(rerows, "Renamed").size() != 1: fails += 1; lines.append("search renamed")
	# Shell integration: duplicates ordered in tab rows.
	dup_b["name"] = "Urist Namesake"
	var tab_rows: Array = S.units_for_tab([dup_b, dup_a], [], 0, {}, 0)
	if tab_rows.size() != 2 or int(tab_rows[0].id) != 11: fails += 1; lines.append("shell duplicate order")
	var src: String = FileAccess.get_file_as_string("res://scripts/unit_list_identity_keys.gd")
	for tok in ["true_identity", "hover_card", "sort_by_name", "debug_spawn"]:
		if src.contains(tok): fails += 1; lines.append("token "+tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: " + U.VRF) != 1: fails += 1; lines.append("register once")
	print("verify_prompt_17_8_gate %s fails=%d VRF-17.8-unit-identity-keys open" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
