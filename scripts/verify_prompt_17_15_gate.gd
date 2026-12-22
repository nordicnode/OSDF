extends SceneTree
## Prompt 17.15 gate PARTIAL: migrant, visitor and caravan
## arrival identity against pre-existing historical figures.
## 5 arrival classes x 5 record states = 25 rows (23 possible,
## 2 impossible printed; 10 promote, 9 possible-match link,
## 4 mint fresh), promotion only on identity carried by the
## travelling record, name plus kin or alias alone earns an
## uncertain link with no inheritance, name alone refused,
## culled and dead never promoted, merge unions relationships,
## possessions and grudges and takes maximum skill without
## discarding fortress-era fields, promotion once and never
## re-merged, duplicates refused and repaired by tombstone.
## Interim behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/arrival_identity.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["arrival_classes"]) != 5 \
			or int(c["record_states"]) != 5 \
			or int(c["rows"]) != 25 \
			or int(c["possible_rows"]) != 23 \
			or int(c["impossible_rows"]) != 2 \
			or int(c["promote_rows"]) != 10 \
			or int(c["link_rows"]) != 9 \
			or int(c["fresh_rows"]) != 4 \
			or int(c["hazards"]) != 3 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6:
		fails += 1; lines.append("census %s" % str(c))
	for a in M.ARRIVAL_CLASSES:
		for s in M.RECORD_STATES:
			var r: Dictionary = M.row(a, s)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-37.24-identity"] \
					or str(r["template_cited"]) != "70.29" \
					or str(r["host_cited"]) != "17.5" \
					or bool(r["name_only_matching_allowed"]):
				fails += 1; lines.append("row " + a + "|" + s)
	if not M.row("nope", "no_record").is_empty() \
			or bool(M.row("returning_citizen",
				"no_record")["possible"]) \
			or bool(M.row("returning_citizen",
				"culled_record")["possible"]) \
			or str(M.row("visitor",
				"live_historical_figure")["verdict"]) \
				!= "promote_existing_identity" \
			or str(M.row("caravan", "dead_figure")["verdict"]) \
				!= "mint_with_possible_match_link" \
			or str(M.row("refugee", "no_record")["verdict"]) \
				!= "mint_fresh":
		fails += 1; lines.append("verdict/impossible rows")
	# Returning citizen: carried identity promotes the former
	# member, fortress-era fields retained, fields merged by
	# union and maximum, never duplicated or discarded.
	var owner = M.new()
	var former: int = owner.seed_record({
		"name": "Urist", "kin": ["mom"],
		"state": "former_fortress_member",
		"relationships": ["friend"], "skills": {"mining": 5},
		"possessions": ["pick"], "grudges": ["goblin"],
		"fortress_fields": {"bedroom": "old", "squad": "axes"}})
	var r1: Dictionary = owner.arrive({
		"arrival_class": "returning_citizen", "token": "a1",
		"name": "Urist", "carried_identity_id": former,
		"relationships": ["friend", "spouse"],
		"skills": {"mining": 3, "masonry": 2},
		"possessions": ["pick", "helm"],
		"grudges": ["goblin", "elf"],
		"fortress_fields": {"squad": "spears"}})
	if str(r1["standing"]) != "promoted" \
			or int(r1["identity_id"]) != former \
			or str(r1["presentation"]) != "returning_citizen":
		fails += 1; lines.append("returning promote %s" % str(r1))
	var rec: Dictionary = owner.records[former]
	if (rec["relationships"] as Array) != ["friend", "spouse"] \
			or int(rec["skills"]["mining"]) != 5 \
			or int(rec["skills"]["masonry"]) != 2 \
			or (rec["possessions"] as Array) != ["pick", "helm"] \
			or (rec["grudges"] as Array) != ["goblin", "elf"] \
			or str(rec["fortress_fields"]["bedroom"]) != "old" \
			or str(rec["fortress_fields"]["squad"]) != "spears":
		fails += 1; lines.append("merge %s" % str(rec))
	# Promotion once: same token re-presented never re-merges;
	# a second live copy of the same identity is refused.
	var r1b: Dictionary = owner.arrive({
		"arrival_class": "migrant_wave", "token": "a1",
		"name": "Urist", "carried_identity_id": former,
		"grudges": ["new"]})
	if str(r1b["standing"]) != "already_resolved_no_remerge" \
			or "new" in (owner.records[former]["grudges"] as Array):
		fails += 1; lines.append("re-merge %s" % str(r1b))
	var r1c: Dictionary = owner.arrive({
		"arrival_class": "visitor", "token": "a2",
		"name": "Urist", "carried_identity_id": former})
	if str(r1c["standing"]) != "duplicate_refused" \
			or owner.listed_identity_ids() != [former]:
		fails += 1; lines.append("duplicate live %s" % str(r1c))
	# Departure and return are symmetric: record kept, return
	# by caravan promotes the same identity.
	if str(owner.depart(former)["standing"]) \
			!= "departed_record_kept":
		fails += 1; lines.append("depart")
	var r1d: Dictionary = owner.arrive({
		"arrival_class": "caravan", "token": "a3",
		"name": "Urist", "carried_identity_id": former})
	if str(r1d["standing"]) != "promoted" \
			or int(r1d["identity_id"]) != former:
		fails += 1; lines.append("caravan return %s" % str(r1d))
	# Same-name stranger: name alone never promotes and never
	# inherits relationships or grudges.
	var r2: Dictionary = owner.arrive({
		"arrival_class": "migrant_wave", "token": "b1",
		"name": "Urist"})
	if str(r2["standing"]) != "minted_fresh" \
			or bool(r2["inherited"]) \
			or int(r2["identity_id"]) == former \
			or not (owner.records[int(r2["identity_id"])]
				["grudges"] as Array).is_empty() \
			or not (owner.records[int(r2["identity_id"])]
				["relationships"] as Array).is_empty():
		fails += 1; lines.append("same-name stranger %s" % str(r2))
	# Name plus kin without carried identity: uncertain link
	# only, no inheritance, never established identity.
	var r3: Dictionary = owner.arrive({
		"arrival_class": "refugee", "token": "b2",
		"name": "Urist", "kin": ["mom"]})
	if str(r3["standing"]) \
			!= "minted_with_possible_match_link" \
			or int(r3["possible_match_of"]) != former \
			or str(r3["presentation"]) \
				!= "possible_match_uncertain" \
			or bool(r3["inherited"]):
		fails += 1; lines.append("name+kin link %s" % str(r3))
	# Culled and dead records are never promoted, even with a
	# carried identity claiming them; link only, no inherit.
	var culled: int = owner.seed_record({
		"name": "Culled", "state": "culled_record",
		"grudges": ["old"]})
	var r4: Dictionary = owner.arrive({
		"arrival_class": "visitor", "token": "c1",
		"name": "Culled", "carried_identity_id": culled})
	if str(r4["standing"]) \
			!= "minted_with_possible_match_link" \
			or bool(r4["inherited"]) \
			or not (owner.records[int(r4["identity_id"])]
				["grudges"] as Array).is_empty():
		fails += 1; lines.append("culled %s" % str(r4))
	var dead: int = owner.seed_record({
		"name": "Dead", "state": "dead_figure",
		"relationships": ["widow"]})
	var r5: Dictionary = owner.arrive({
		"arrival_class": "migrant_wave", "token": "c2",
		"name": "Dead", "carried_identity_id": dead})
	if str(r5["standing"]) \
			!= "minted_with_possible_match_link" \
			or bool(owner.records[dead]["live_on_map"]) \
			or bool(r5["inherited"]):
		fails += 1; lines.append("dead %s" % str(r5))
	# Alias returner: alias plus carried identity promotes;
	# alias alone only links.
	var aliased: int = owner.seed_record({
		"name": "Real", "aliases": ["Shadow"],
		"state": "former_fortress_member"})
	var r6: Dictionary = owner.arrive({
		"arrival_class": "visitor", "token": "d1",
		"name": "Shadow", "aliases": ["Shadow"]})
	if str(r6["standing"]) \
			!= "minted_with_possible_match_link" \
			or int(r6["possible_match_of"]) != aliased:
		fails += 1; lines.append("alias alone %s" % str(r6))
	var r6b: Dictionary = owner.arrive({
		"arrival_class": "visitor", "token": "d2",
		"name": "Shadow", "aliases": ["Shadow"],
		"carried_identity_id": aliased})
	if str(r6b["standing"]) != "promoted" \
			or int(r6b["identity_id"]) != aliased:
		fails += 1; lines.append("alias carried %s" % str(r6b))
	# No record at all mints fresh; unknown class and missing
	# token are refused, never silently resolved.
	var r7: Dictionary = owner.arrive({
		"arrival_class": "caravan", "token": "e1",
		"name": "Newcomer"})
	if str(r7["standing"]) != "minted_fresh" \
			or str(r7["presentation"]) != "stranger":
		fails += 1; lines.append("fresh %s" % str(r7))
	if str(owner.arrive({"arrival_class": "nope",
			"token": "e2"}).get("standing", "")) \
			!= "rejected_unknown_arrival_class" \
			or str(owner.arrive({"arrival_class": "visitor"})
				.get("standing", "")) \
				!= "rejected_no_arrival_token":
		fails += 1; lines.append("refusals")
	# Duplicate repair: proven match merges minted into the
	# original and tombstones the minted id, listed once.
	var minted_id := int(r3["identity_id"])
	var listed_before: int = owner.listed_identity_ids().size()
	var r8: Dictionary = owner.repair_duplicate(former, minted_id)
	if str(r8["standing"]) != "duplicate_merged_tombstoned" \
			or not bool(owner.records[minted_id]["tombstoned"]) \
			or owner.listed_identity_ids().size() \
				!= listed_before - 1 \
			or minted_id in owner.listed_identity_ids():
		fails += 1; lines.append("repair %s" % str(r8))
	# Save/reload preserves records, tokens and id counter.
	var restored = M.new()
	restored.load_state(owner.save_state())
	if restored.next_id != owner.next_id \
			or restored.listed_identity_ids() \
				!= owner.listed_identity_ids() \
			or str(restored.arrive({
				"arrival_class": "visitor", "token": "a1",
				"name": "Urist"}).get("standing", "")) \
				!= "already_resolved_no_remerge":
		fails += 1; lines.append("save/reload")
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 6:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/arrival_identity.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("void dwarves") \
			or not src.contains("hist_figure_id"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.14 owner still validates.
	var neighbour = load(
		"res://scripts/unit_list_indicator_suppression.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.14 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-37.24-identity") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-37.24-identity"))
	if fails == 0:
		print("Prompt 17.15 gate PASS PARTIAL fails=0 rows=25 possible=23 impossible=2 promote=10 link=9 fresh=4")
	else:
		print("Prompt 17.15 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
