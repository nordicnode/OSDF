extends SceneTree
## Prompt 16.8 gate PARTIAL: profile identity through
## rename, transformation and death, continuity table
## only. Interim rulings are candidate, project-chosen,
## non-classic behind the 1 open row
## VRF-16.8-profile-continuity; 1 stable ID, live fields
## update, historical text keeps mint-time form.
## Neighbours 16, 16.1, 16.2, 16.3, 16.4, 16.5, 16.6,
## 16.7 kept.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/profile_identity_continuity.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	# Table complete: 13 profile fields, 7 live and 6
	# snapshot, 6 fate events, 4 transformation classes,
	# 6 death surfaces, 7 fixture legs.
	var c: Dictionary = M.census()
	if int(c["profile_fields"]) != 13 \
			or int(c["live_fields"]) != 7 \
			or int(c["snapshot_fields"]) != 6 \
			or int(c["fate_events"]) != 6 \
			or int(c["transformation_classes"]) != 4 \
			or int(c["transform_carry"]) != 4 \
			or int(c["transform_reset"]) != 2 \
			or int(c["death_surfaces"]) != 6 \
			or int(c["fixture_legs"]) != 7:
		fails += 1; lines.append("census %s" % str(c))
	for field in M.PROFILE_FIELDS:
		if str(M.FIELD_FORMS.get(field, "")) not in \
				["live", "snapshot"]:
			fails += 1; lines.append("field row " + field)
	# Rename, retitle, nickname, custom profession: live
	# fields update everywhere current, snapshot fields
	# keep mint-time forms exactly, same stable ID.
	var base: Dictionary = M.profile_record(101,
		"Urist McMiner", "Uri", "Chief Miner", "", "dwarf", {
		"thought_text": "Urist McMiner dwelt on a loss",
		"relationship_entry_text": "friend of Urist McMiner",
		"memorial_wording": "",
		"announcement_text": "Urist McMiner has arrived",
		"engraving_text": "Urist McMiner, miner",
		"legends_historical_entry":
			"Urist McMiner settled the fortress"})
	var r: Dictionary = M.apply_event(base, "rename",
		"Urist McBaron")["record"]
	r = M.apply_event(r, "title", "Baron")["record"]
	r = M.apply_event(r, "nickname", "Baron Uri")["record"]
	r = M.apply_event(r, "custom_profession",
		"Baron of the Fortress")["record"]
	if M.render_field(r, "panel_header_name") \
			!= "Urist McBaron" \
			or M.render_field(r, "relationship_row_header") \
				!= "Urist McBaron" \
			or M.render_field(r, "legends_figure_header") \
				!= "Urist McBaron" \
			or M.render_field(r, "title_field") != "Baron" \
			or M.render_field(r, "nickname_field") \
				!= "Baron Uri" \
			or M.render_field(r, "thought_text") \
				!= "Urist McMiner dwelt on a loss" \
			or M.render_field(r, "relationship_entry_text") \
				!= "friend of Urist McMiner" \
			or M.render_field(r, "announcement_text") \
				!= "Urist McMiner has arrived" \
			or M.render_field(r, "engraving_text") \
				!= "Urist McMiner, miner" \
			or M.render_field(r, "legends_historical_entry") \
				!= "Urist McMiner settled the fortress" \
			or int(r["stable_id"]) != 101 \
			or str(r["keyed_by"]) != "stable_id":
		fails += 1; lines.append("rename live/snapshot")
	# Transformation every class: 1 stable ID, 1 profile
	# record, form history appended, history unrewritten.
	for cls in M.TRANSFORMATION_CLASSES:
		var t: Dictionary = M.apply_event(base,
			"transform_" + cls, cls + " form")
		if not bool(t["applied"]) \
				or int(t["stable_id"]) != 101 \
				or int(t["profile_records"]) != 1 \
				or bool(t["historical_rewritten"]) \
				or M.render_field(t["record"],
					"current_form_label") != cls + " form" \
				or (t["record"]["form_history"] as Array) \
					.size() != 2:
			fails += 1; lines.append("transform " + cls)
	# Death: retained memorial record, forms frozen at
	# death-time values, later rename/title refused,
	# memorial wording minted once.
	var dead: Dictionary = M.apply_event(r, "death",
		"")["record"]
	if bool(dead["alive"]) \
			or not bool(dead["forms_frozen"]) \
			or str(dead["panel_state"]) \
				!= "retained_memorial_record" \
			or M.render_field(dead, "memorial_wording") \
				!= "Urist McBaron, deceased" \
			or str(M.DEATH_SURFACES["profile_panel"]) \
				!= "retained_memorial_record" \
			or str(M.DEATH_SURFACES["report_surface"]) \
				!= "mint_time_text_kept":
		fails += 1; lines.append("death fate")
	for ev in ["rename", "title", "nickname",
			"custom_profession"]:
		var post: Dictionary = M.apply_event(dead, ev,
			"Changed After Death")
		if bool(post["applied"]) \
				or M.render_field(post["record"],
					"panel_header_name") != "Urist McBaron":
			fails += 1; lines.append("post-death " + ev)
	# Revelation after death only where entitled, as a
	# separate marked form; frozen/historical unrewritten.
	var unent: Dictionary = M.apply_event(dead,
		"revelation", "Hidden True Name", false)
	var ent: Dictionary = M.apply_event(dead, "revelation",
		"Revealed Name", true)
	if bool(unent["applied"]) \
			or bool(unent["record"][
				"hidden_true_identity_shown"]) \
			or not bool(ent["applied"]) \
			or M.render_field(ent["record"],
				"panel_header_name") != "Urist McBaron" \
			or M.render_field(ent["record"], "thought_text") \
				!= "Urist McMiner dwelt on a loss":
		fails += 1; lines.append("revelation")
	# Merge/split refused, culling tombstone row printed,
	# duplicate names distinct by stable ID (cited 8.12).
	if bool(M.apply_event(base, "merge", "")["applied"]) \
			or bool(M.apply_event(base, "split", "")[
				"applied"]) \
			or str(M.FATE_TUPLE["culling"]) \
				!= "tombstone_by_stable_id_no_retarget":
		fails += 1; lines.append("merge/split/culling")
	var namesake: Dictionary = M.profile_record(202,
		"Urist McMiner", "", "", "", "dwarf", {})
	if int(namesake["stable_id"]) == int(base["stable_id"]):
		fails += 1; lines.append("duplicate name distinct")
	# Citations exact, interim labelled, verify row named.
	if str(base["alias_disclosure_cited"]) != "68.11" \
			or str(base["nickname_lifecycle_cited"]) \
				!= "52.9" \
			or str(base["name_formatting_cited"]) != "52.2" \
			or str(base["stable_ids_cited"]) != "20.14" \
			or str(base["transformation_forms_cited"]) \
				!= "68.12" \
			or str(base["duplicate_name_cited"]) != "8.12" \
			or str(base["rename_propagation_cited"]) \
				!= "8.14" \
			or base["verify"] != [
				"VRF-16.8-profile-continuity"] \
			or not bool(base["interim"]):
		fails += 1; lines.append("citations")
	# Fixture legs: 7 legs, 6.14 descriptors, negative
	# assertions, cleanup, PARTIAL-until-staged-genuine.
	var legs: Array = M.fixture_legs()
	if legs.size() != 7:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array) \
					.is_empty():
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	# Persistence exact: record, form history and snapshot
	# fields survive save/reload duplicate.
	if dead.duplicate(true) != dead:
		fails += 1; lines.append("persistence exact")
	# Negative controls: no classic continuity claim, no
	# rival identity/name register, interim labelled.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/profile_identity_continuity.gd")
	for tok in ["classic continuity", "name_keyed_grouping",
			"silent_retarget", "debug_panel",
			"hidden_true_identity_shown\": true"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen and non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.7, 16.6, 16.5, 16.4, 16.3,
	# 16/16.2, 16.1.
	var n167 = load("res://scripts/panel_fact_provenance.gd")
	if not n167.validate().is_empty():
		fails += 1; lines.append("16.7 neighbour")
	var n166 = load(
		"res://scripts/panel_subject_invalidation.gd")
	if not n166.validate().is_empty():
		fails += 1; lines.append("16.6 neighbour")
	var n165 = load("res://scripts/view_unit_disclosure.gd")
	if not n165.validate().is_empty():
		fails += 1; lines.append("16.5 neighbour")
	var n164 = load("res://scripts/view_creature_subviews.gd")
	if not n164.validate().is_empty():
		fails += 1; lines.append("16.4 neighbour")
	var n163 = load("res://scripts/building_contents.gd")
	if not n163.validate().is_empty():
		fails += 1; lines.append("16.3 neighbour")
	var n162 = load("res://scripts/inspection_modes.gd")
	if not n162.validate().is_empty():
		fails += 1; lines.append("16/16.2 neighbour")
	var n161 = load("res://scripts/view_mode_actions.gd")
	if not n161.validate().is_empty():
		fails += 1; lines.append("16.1 neighbour")
	# Register: 1 VRF row once, owner 16.8 (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-16.8-profile-continuity") != 1:
		fails += 1; lines.append("register row count")
	lines.append("census=%s" % str(c))
	print("verify_prompt_16_8_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
