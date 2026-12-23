extends SceneTree
## Prompt 20.17 gate PARTIAL: knowledge-aid save fate.
## 7 aid rows, 4 saved, 2 reset on load, 1 derived on load
## from stored last-seen ticks, faithful older-save restore
## printed as faithful not defect, per-save keying with no
## cross-save leak, copy as separate branch, no private
## fate rules. Cited owners never re-owned. Interim rows
## behind the 1 open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/knowledge_aid_save_fate.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 7 \
			or int(c["saved"]) != 4 \
			or int(c["reset_on_load"]) != 2 \
			or int(c["derived_on_load"]) != 1 \
			or str(c["older_save_ruling"]) \
				!= "faithful_restore" \
			or str(c["quirk_verdict"]) \
				!= "faithful_not_defect" \
			or str(c["keying"]) \
				!= "per_save_world_and_fortress" \
			or bool(c["cross_save_leak"]) \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var expected := {
		"notes": "saved", "hotkeys_points": "saved",
		"routes": "saved", "search_strings": "reset_on_load",
		"list_selections": "reset_on_load",
		"recently_seen_ordering": "derived_on_load",
		"unread_read_flags": "saved",
	}
	for aid in expected.keys():
		var r: Dictionary = M.row(aid)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.17-knowledge-aid-persistence"] \
				or str(r["fate"]) != str(expected[aid]) \
				or str(r["surface"]).is_empty() \
				or str(r["guard"]).is_empty() \
				or str(r["older_save"]).is_empty():
			fails += 1; lines.append("row " + aid)
	if not M.row("guarded_resurrection").is_empty():
		fails += 1; lines.append("guarded row exists")
	# Cited owners pinned, never re-owned.
	if str(M.row("notes")["cited_owner"]) != "7.1" \
			or str(M.row("routes")["cited_owner"]) != "7.1" \
			or str(M.row("hotkeys_points")["cited_owner"]) \
				!= "7.2" \
			or str(M.row("unread_read_flags")["cited_owner"]) \
				!= "12.31":
		fails += 1; lines.append("cited owners")
	# Fixture saves through the printed rows: older save
	# with an unread report and undiscovered state, newer
	# save where the report was read and a note added, and
	# a different world whose aids must never surface.
	var o = M.new()
	var older_aids := {
		"notes": [{"id": 1, "name": "Fixture note",
			"text": "lever", "tile": [4, 5, 1]}],
		"hotkeys_points": [{"slot": 1, "name": "Gate",
			"mode": "zoom"}],
		"routes": [{"id": 1, "name": "Patrol",
			"waypoints": [1]}],
		"unread_read_flags": {"report_7": "unread",
			"announcement_3": "unread"},
		"last_seen_ticks": {"dwarf_a": 900, "dwarf_b": 500},
	}
	var newer_aids := {
		"notes": [{"id": 1, "name": "Fixture note",
			"text": "lever", "tile": [4, 5, 1]},
			{"id": 2, "name": "Later note",
			"text": "cavern", "tile": [9, 9, 0]}],
		"hotkeys_points": [{"slot": 1, "name": "Gate",
			"mode": "zoom"}],
		"routes": [{"id": 1, "name": "Patrol",
			"waypoints": [1]}],
		"unread_read_flags": {"report_7": "read",
			"announcement_3": "read"},
		"last_seen_ticks": {"dwarf_a": 900, "dwarf_b": 500,
			"beast_c": 1500},
	}
	var other_aids := {
		"notes": [{"id": 1, "name": "Other world note",
			"text": "elsewhere", "tile": [1, 1, 1]}],
		"hotkeys_points": [],
		"routes": [],
		"unread_read_flags": {"report_1": "unread"},
		"last_seen_ticks": {"stranger_z": 100},
	}
	if str(o.store_save("region1", "world_a", "fort_a", 1000,
			older_aids)["standing"]) != "stored" \
			or str(o.store_save("region1-newer", "world_a",
				"fort_a", 2000, newer_aids)["standing"]) \
				!= "stored" \
			or str(o.store_save("region2", "world_b",
				"fort_b", 1000, other_aids)["standing"]) \
				!= "stored":
		fails += 1; lines.append("store saves")
	# Session aids never enter a save.
	var bad: Dictionary = older_aids.duplicate(true)
	bad["search_strings"] = "fixture search"
	if str(o.store_save("bad", "world_a", "fort_a", 1000,
			bad)["standing"]) \
			!= "rejected_session_aid_in_save":
		fails += 1; lines.append("session aid in save")
	# Load the newer save with session aids set: saved aids
	# install, search and selection reset, ordering derives
	# from stored ticks only.
	o.session_search = "fixture search"
	o.session_selection = "hidden_row"
	var newer: Dictionary = o.load_save("region1-newer")
	if str(newer["standing"]) != "loaded" \
			or (newer["notes"] as Array).size() != 2 \
			or str(newer["unread_read_flags"]["report_7"]) \
				!= "read" \
			or newer["recently_seen_ordering"] != [
				"beast_c", "dwarf_a", "dwarf_b"] \
			or str(newer["search_strings"]) != "" \
			or str(newer["list_selections"]) != "" \
			or bool(newer["merged_from_previous"]):
		fails += 1; lines.append("newer load %s" % str(newer))
	# Load the older save: faithful restore. The unread
	# flag resurrects, the later note and the later seen
	# entity are gone, nothing merges from the newer save.
	o.session_search = "fixture search"
	var older: Dictionary = o.load_save("region1")
	if (older["notes"] as Array).size() != 1 \
			or str(older["notes"][0]["name"]) \
				!= "Fixture note" \
			or str(older["unread_read_flags"]["report_7"]) \
				!= "unread" \
			or older["recently_seen_ordering"] != [
				"dwarf_a", "dwarf_b"] \
			or str(older["search_strings"]) != "" \
			or bool(older["merged_from_previous"]):
		fails += 1; lines.append("older load %s" % str(older))
	# Reload the newer save: its own state returns exactly,
	# so resurrection runs both ways by the printed ruling.
	var newer2: Dictionary = o.load_save("region1-newer")
	if (newer2["notes"] as Array).size() != 2 \
			or str(newer2["unread_read_flags"]["report_7"]) \
				!= "read":
		fails += 1; lines.append("newer reload")
	# Cross-save: the other world installs only its own
	# aids; no fixture note or flag leaks either way.
	var other: Dictionary = o.load_save("region2")
	if (other["notes"] as Array).size() != 1 \
			or str(other["notes"][0]["name"]) \
				!= "Other world note" \
			or (other["unread_read_flags"] as Dictionary) \
				.has("report_7") \
			or other["recently_seen_ordering"] != [
				"stranger_z"]:
		fails += 1; lines.append("cross-save %s" % str(other))
	var back: Dictionary = o.load_save("region1")
	if str(back["notes"][0]["name"]) != "Fixture note" \
			or (back["unread_read_flags"] as Dictionary) \
				.has("report_1"):
		fails += 1; lines.append("cross-save return")
	if str(o.load_save("nowhere")["standing"]) \
			!= "rejected_unknown_save":
		fails += 1; lines.append("unknown save")
	# Derived ordering manufactures nothing: unseen entities
	# are unranked, empty seen state ranks nobody.
	if o.derive_recently_seen({}) != [] \
			or o.derive_recently_seen({"seen": 10}) != ["seen"]:
		fails += 1; lines.append("derived guard")
	# Reset selection lands on a visible row or none, never
	# on a row the knowledge state hides.
	if o.reset_selection(["visible_a", "visible_b"]) \
			!= "visible_a" \
			or o.reset_selection([]) != "":
		fails += 1; lines.append("selection reset")
	# Copy or rename outside the game: separate branch with
	# its aids, source untouched, duplicates refused.
	if str(o.copy_save("region1", "region1-copy")["standing"]) \
			!= "copied" \
			or str(o.copy_save("region1", "region1-copy")[
				"standing"]) != "rejected_duplicate_save":
		fails += 1; lines.append("copy save")
	var copy_load: Dictionary = o.load_save("region1-copy")
	if (copy_load["notes"] as Array).size() != 1 \
			or str(copy_load["unread_read_flags"]["report_7"]) \
				!= "unread":
		fails += 1; lines.append("copy load")
	# No private rules: incomplete tuple, unknown fate,
	# unkeyed saved aid and private fate rules refused.
	var tuple := {
		"cited_owner": "20.13", "fate": "saved",
		"stored_form": "per save", "surface": "list",
		"keying": "per_save_world_and_fortress",
		"older_save": "restored", "guard": "none hidden",
	}
	var unkeyed: Dictionary = tuple.duplicate(true)
	unkeyed["keying"] = "global_install"
	var badfate: Dictionary = tuple.duplicate(true)
	badfate["fate"] = "sometimes"
	if str(o.add_aid_row("later_aid", tuple).get(
			"standing", "")) != "row_added" \
			or str(o.add_aid_row("later_aid", tuple)
				.get("standing", "")) \
				!= "rejected_duplicate_aid" \
			or str(o.add_aid_row("thin_aid", {}).get(
				"standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(o.add_aid_row("odd_aid", badfate)
				.get("standing", "")) \
				!= "rejected_unknown_fate" \
			or str(o.add_aid_row("leaky_aid", unkeyed)
				.get("standing", "")) \
				!= "rejected_unkeyed_saved_aid" \
			or str(o.private_fate_rule("notes")
				.get("standing", "")) \
				!= "rejected_private_fate_rule":
		fails += 1; lines.append("private rule refusals")
	# Neighbour preserved: trigger phase 20.16 validates.
	if not load(
			"res://scripts/seasonal_autosave_trigger_phase.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.16 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-20.17-knowledge-aid-persistence") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count(
				"ID: VRF-20.17-knowledge-aid-persistence"))
	if reg.count("ID: VRF-20.16-autosave-trigger-phase") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.16-autosave-trigger-phase"))
	if fails == 0:
		print("Prompt 20.17 gate PASS PARTIAL fails=0 rows=7 saved=4 reset=2 derived=1 older_save=faithful_restore quirk=faithful_not_defect keying=per_save cross_save_leak=none copy=separate_branch")
	else:
		print("Prompt 20.17 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
