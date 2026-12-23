extends SceneTree
## Prompt 20.18 gate PARTIAL: cross-mode identity
## equivalence. 6 entity classes, 6 one-ID, 0 mapped,
## 5 modes, distinct tombstones with no placeholder
## collapse, round trips resume identity, same-name
## successor is a new ID, clone forks branch identity,
## migration and failed load re-mint nothing, no
## private equivalence. Cited owners never re-owned.
## Interim rows behind the 1 open verification row;
## PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/cross_mode_identity_equivalence.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 6 \
			or int(c["one_id"]) != 6 \
			or int(c["mapped_id"]) != 0 \
			or int(c["modes"]) != 5 \
			or int(c["citation_kinds"]) != 5 \
			or int(c["round_trips"]) != 4 \
			or bool(c["name_keyed"]) \
			or bool(c["placeholder_collapse"]) \
			or bool(c["cross_branch"]) \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var classes := ["figure", "site", "item",
		"civilisation", "position", "geographic_feature"]
	for entity_class in classes:
		var r: Dictionary = M.row(entity_class)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.18-cross-mode-identity"] \
				or str(r["equivalence"]) != "one_id" \
				or str(r["mapping_owner"]) \
					!= "none_one_id" \
				or (r["modes"] as Array).size() != 5 \
				or str(r["culling"]).is_empty() \
				or str(r["rename"]).is_empty() \
				or str(r["merge"]).is_empty() \
				or str(r["split"]).is_empty() \
				or str(r["transform"]).is_empty() \
				or str(r["death_destruction"]).is_empty() \
				or str(r["guard"]).is_empty():
			fails += 1; lines.append("row " + entity_class)
	if not M.row("mode_local_copy").is_empty():
		fails += 1; lines.append("lookalike row exists")
	# Fixture through the printed rows: 1 figure, site
	# and item carried through mode transitions, plus a
	# civilisation, position and feature.
	var o = M.new()
	if str(o.register("region1", "figure", 7,
			"Fixture Figure")["standing"]) != "registered" \
			or str(o.register("region1", "site", 3,
				"Fixture Fort")["standing"]) \
				!= "registered" \
			or str(o.register("region1", "item", 11,
				"Fixture Blade")["standing"]) \
				!= "registered" \
			or str(o.register("region1", "civilisation", 2,
				"Fixture Civ")["standing"]) \
				!= "registered" \
			or str(o.register("region1", "position", 5,
				"Fixture Baron")["standing"]) \
				!= "registered" \
			or str(o.register("region1",
				"geographic_feature", 9,
				"Fixture River")["standing"]) \
				!= "registered":
		fails += 1; lines.append("register fixture")
	# Duplicate ID refused, unknown class refused.
	if str(o.register("region1", "figure", 7,
			"Lookalike")["standing"]) \
			!= "rejected_duplicate_id" \
			or str(o.register("region1", "shadow", 1,
				"Shadow")["standing"]) \
				!= "rejected_unknown_class":
		fails += 1; lines.append("duplicate or unknown")
	# Same ID in all 5 modes for figure, site and item.
	for mode in ["fortress", "legends", "adventure",
			"reclaim", "world_activation"]:
		for pair in [["figure", 7], ["site", 3],
				["item", 11]]:
			var v: Dictionary = o.view("region1", mode,
				str(pair[0]), int(pair[1]))
			if str(v["standing"]) != "resolved" \
					or int(v["id"]) != int(pair[1]) \
					or str(v["equivalence"]) != "one_id":
				fails += 1
				lines.append("view %s %s" % [mode, pair[0]])
	if str(o.view("region1", "arena", "figure", 7)[
			"standing"]) != "rejected_unknown_mode":
		fails += 1; lines.append("unknown mode")
	# Rename: ID unchanged, legends keeps mint-time
	# name, live views read the new name.
	if str(o.rename("region1", "figure", 7,
			"Renamed Figure")["standing"]) != "renamed" \
			or str(o.view("region1", "legends",
				"figure", 7)["name"]) \
				!= "Fixture Figure" \
			or str(o.view("region1", "legends",
				"figure", 7)["name_form"]) \
				!= "mint_time" \
			or str(o.view("region1", "fortress",
				"figure", 7)["name"]) \
				!= "Renamed Figure":
		fails += 1; lines.append("rename name forms")
	# Round trips resume identity: fortress to legends
	# to adventure to reclaim, survivor same ID.
	var trip: Dictionary = o.round_trip("region1",
		"site", 3, ["fortress", "legends", "adventure",
			"reclaim"], "survived")
	if str(trip["standing"]) != "round_tripped" \
			or int(trip["id"]) != 3 \
			or (trip["views"] as Array).size() != 4 \
			or bool(trip["lookalike_rebound"]):
		fails += 1; lines.append("round trip %s" % str(trip))
	for v in trip["views"]:
		if int(v["id"]) != 3:
			fails += 1; lines.append("round trip id drift")
	# Culling: 2 culled figures keep distinct
	# tombstones, citations resolve to each by ID,
	# never 1 placeholder. Promotion reuses the ID.
	o.register("region1", "figure", 8, "Culled One")
	o.register("region1", "figure", 9, "Culled Two")
	o.cull("region1", "figure", 8)
	o.cull("region1", "figure", 9)
	var cite8: Dictionary = o.resolve_reference(
		"region1", "event", "figure", 8)
	var cite9: Dictionary = o.resolve_reference(
		"region1", "family_link", "figure", 9)
	if str(cite8["standing"]) != "resolved_tombstone" \
			or str(cite9["standing"]) \
				!= "resolved_tombstone" \
			or str(cite8["tombstone_key"]) \
				== str(cite9["tombstone_key"]) \
			or bool(cite8["placeholder"]) \
			or bool(cite8["retargeted"]):
		fails += 1; lines.append("culled tombstones")
	if str(o.promote("region1", "figure", 8)[
			"standing"]) != "promoted_same_id" \
			or int(o.view("region1", "adventure",
				"figure", 8)["id"]) != 8 \
			or str(o.promote("region1", "figure", 8)[
				"standing"]) != "rejected_not_culled":
		fails += 1; lines.append("promote same id")
	# Interval death tombstones; same-name successor
	# mints a new ID and old references never rebind.
	var dead_trip: Dictionary = o.round_trip("region1",
		"figure", 9, ["legends"], "died_or_destroyed")
	var successor: Dictionary = o.mint("region1",
		"figure", "Culled Two")
	if str(dead_trip["state"]) != "tombstone" \
			or int(successor["minted_id"]) == 9 \
			or o.is_same_entity("region1", "figure", 9,
				int(successor["minted_id"])) \
			or int(o.resolve_reference("region1",
				"event", "figure", 9)["id"]) != 9:
		fails += 1; lines.append("successor new id")
	# Name-keyed resolution refused; lookalike with the
	# original name is not the original.
	var lookalike: Dictionary = o.mint("region1",
		"item", "Fixture Blade")
	if str(o.resolve_by_name("region1", "item",
			"Fixture Blade")["standing"]) \
			!= "rejected_name_keyed" \
			or o.is_same_entity("region1", "item", 11,
				int(lookalike["minted_id"])) \
			or not o.is_same_entity("region1", "item",
				11, 11):
		fails += 1; lines.append("name keyed lookalike")
	# Merge, split and transform fates.
	o.register("region1", "civilisation", 4, "Merged Civ")
	var merged: Dictionary = o.merge("region1",
		"civilisation", 2, 4)
	var split_out: Dictionary = o.split("region1",
		"geographic_feature", 9, "Fixture Tributary")
	var kept: Dictionary = o.transform("region1",
		"position", 5, "Fixture Count", true)
	var replaced: Dictionary = o.transform("region1",
		"position", 5, "Fixture Duke", false)
	if str(merged["state"]) != "tombstone" \
			or bool(merged["retargeted"]) \
			or int(split_out["minted_id"]) == 9 \
			or int(split_out["original_id"]) != 9 \
			or str(kept["standing"]) \
				!= "transformed_same_id" \
			or int(kept["id"]) != 5 \
			or str(replaced["standing"]) \
				!= "transformed_new_id" \
			or int(replaced["old_id"]) != 5 \
			or bool(replaced["rebound"]):
		fails += 1; lines.append("merge split transform")
	# Clone forks branch identity: IDs carry inside the
	# copy, source untouched, copy resolves only its
	# own branch and minting there never touches source.
	var before: Array = o.save_reload("region1")["ids"]
	var cloned: Dictionary = o.clone_branch("region1",
		"region1-copy")
	if str(cloned["standing"]) \
			!= "cloned_branch_forked" \
			or bool(cloned["cross_branch"]) \
			or int(o.view("region1-copy", "legends",
				"figure", 7)["id"]) != 7 \
			or str(o.view("region1-copy", "legends",
				"figure", 7)["branch"]) \
				!= "region1-copy":
		fails += 1; lines.append("clone branch")
	o.mint("region1-copy", "figure", "Copy Only")
	if o.save_reload("region1")["ids"] != before:
		fails += 1; lines.append("clone touched source")
	# Migration, save or reload and failed load carry
	# IDs exactly and re-mint nothing.
	var migrated: Dictionary = o.migrate("region1")
	var reloaded: Dictionary = o.save_reload("region1")
	var failed: Dictionary = o.failed_load("region1")
	if bool(migrated["remapped"]) \
			or bool(reloaded["reminted"]) \
			or bool(failed["reminted"]) \
			or migrated["ids"] != reloaded["ids"] \
			or failed["ids"] != reloaded["ids"]:
		fails += 1; lines.append("migration reload ids")
	# No private schemes: incomplete tuple, unknown
	# equivalence, unowned mapping and private
	# equivalence refused; owned mapping row accepted.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = "printed"
	tuple["equivalence"] = "mapped_id"
	tuple["mapping_owner"] = "20.18"
	var unowned: Dictionary = tuple.duplicate(true)
	unowned["mapping_owner"] = "none_one_id"
	var bad_equiv: Dictionary = tuple.duplicate(true)
	bad_equiv["equivalence"] = "sometimes"
	if str(o.add_class_row("later_class", tuple).get(
			"standing", "")) != "row_added" \
			or str(o.add_class_row("later_class",
				tuple).get("standing", "")) \
				!= "rejected_duplicate_class" \
			or str(o.add_class_row("thin_class", {}).get(
				"standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(o.add_class_row("odd_class",
				bad_equiv).get("standing", "")) \
				!= "rejected_unknown_equivalence" \
			or str(o.add_class_row("unowned_class",
				unowned).get("standing", "")) \
				!= "rejected_unowned_mapping" \
			or str(o.private_equivalence("figure").get(
				"standing", "")) \
				!= "rejected_private_equivalence":
		fails += 1; lines.append("private scheme refusals")
	# Neighbour preserved: knowledge-aid save fate
	# 20.17 validates.
	if not load(
			"res://scripts/knowledge_aid_save_fate.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.17 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-20.18-cross-mode-identity") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count(
				"ID: VRF-20.18-cross-mode-identity"))
	if reg.count("ID: VRF-20.17-knowledge-aid-persistence") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.17-knowledge-aid-persistence"))
	if fails == 0:
		print("Prompt 20.18 gate PASS PARTIAL fails=0 rows=6 one_id=6 mapped=0 modes=5 tombstones=distinct successor=new_id clone=forked_branch reminted=none")
	else:
		print("Prompt 20.18 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
