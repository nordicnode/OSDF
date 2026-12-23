extends SceneTree
## Prompt 20.22 gate PARTIAL: ownership persistence
## record. 6 entity classes, 7 fields, 42 cells, 6
## stored, 1 derived, 0 dropped fields, full history
## 2, last transfer 4, 0 communal migration defaults,
## 4 hazards repaired, orphan repair observable,
## released claims never revive, dispute survives the
## save boundary, no private owner fields. Cited
## owners never re-owned. Interim rows behind the 1
## open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load(
		"res://scripts/ownership_persistence_record.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["rows"]) != 6 or int(c["fields"]) != 7 \
			or int(c["cells"]) != 42 \
			or int(c["stored"]) != 6 \
			or int(c["derived"]) != 1 \
			or int(c["dropped"]) != 0 \
			or int(c["full_history"]) != 2 \
			or int(c["last_transfer"]) != 4 \
			or int(c["communal_defaults"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["hazards_repaired"]) != 4 \
			or int(c["hazards_faithful"]) != 0 \
			or int(c["vrf_rows"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var classes := ["item", "animal", "person",
		"building_contents", "site_territory",
		"artifact_written_work"]
	for entity_class in classes:
		var r: Dictionary = M.row(entity_class)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != [
					"VRF-20.22-ownership-persistence-record"] \
				or (r["fields"] as Array).size() != 7 \
				or str(r["owner_kinds"]).is_empty() \
				or str(r["rights_granted"]).is_empty() \
				or str(r["rights_refused"]).is_empty() \
				or str(r["migration_default"]).is_empty() \
				or str(r["orphan_repair"]).is_empty() \
				or str(r["surface"]).is_empty():
			fails += 1; lines.append("row " + entity_class)
	if not M.row("shadow_property").is_empty():
		fails += 1; lines.append("shadow row exists")
	# Fixture: marked property in every class, title,
	# custody and dispute states apart.
	var o = M.new()
	var fixture := [
		["item", 1, "person", 7, "wearer:7", "cabinet:7",
			[], "none"],
		["item", 2, "foreign_entity", 3, "depot", "caravan",
			["entity:3"], "confiscated"],
		["animal", 1, "person", 7, "roaming", "pasture",
			[], "none"],
		["person", 9, "foreign_entity", 3, "cage",
			"prison", ["entity:3"], "contested"],
		["building_contents", 1, "person", 8,
			"workshop", "workshop", [], "none"],
		["site_territory", 1, "entity", 2, "garrison",
			"steward", ["entity:3"], "contested"],
		["artifact_written_work", 1, "family", 5,
			"display", "keeper", ["entity:2", "person:7"],
			"contested"],
	]
	for f in fixture:
		var out: Dictionary = o.register_record(
			str(f[0]), int(f[1]), {
				"owner_kind": f[2], "owner_id": f[3],
				"possessor": f[4], "custodian": f[5],
				"claimants": f[6], "dispute": f[7],
				"history": [{"from": "ownerless:0",
					"to": "%s:%d" % [f[2], int(f[3])],
					"trigger": "fixture", "moment": 1},
					{"from": "x", "to": "y",
					"trigger": "older", "moment": 0}]})
		if str(out["standing"]) != "registered":
			fails += 1; lines.append("register %s" % str(f))
	# Private fields, unknown class, duplicate refused.
	if str(o.register_record("item", 3,
			{"owner_kind": "person", "my_owner": 1})[
			"standing"]) != "rejected_private_field" \
			or str(o.register_record("shadow", 1,
				{"owner_kind": "person"})["standing"]) \
				!= "rejected_unknown_class" \
			or str(o.register_record("item", 1,
				{"owner_kind": "person"})["standing"]) \
				!= "rejected_duplicate_asset" \
			or str(o.private_owner_field("item")[
				"standing"]) \
				!= "rejected_private_owner_field":
		fails += 1; lines.append("private field refusals")
	# Custody moves, title does not.
	var custody: Dictionary = o.set_custody("item", 1,
		"hauler:8", "bin:2")
	if str(custody["standing"]) \
			!= "custody_moved_title_kept" \
			or str(custody["owner_kind"]) != "person" \
			or int(custody["owner_id"]) != 7:
		fails += 1; lines.append("custody title")
	# Derived rights: contested or confiscated grants
	# no sell or melt; communal uncontested may melt.
	var contested_rights: Dictionary = M.derive_rights(
		"fortress", "contested")
	var communal_rights: Dictionary = M.derive_rights(
		"fortress", "none")
	if bool(contested_rights["sell"]) \
			or bool(contested_rights["melt"]) \
			or not bool(communal_rights["melt"]) \
			or bool(communal_rights["destroy"]):
		fails += 1; lines.append("derived rights")
	# Transfer appends history, claimants survive.
	o.transfer("artifact_written_work", 1, "entity", 2,
		"gift", 10)
	var artifact: Dictionary = o.record(
		"artifact_written_work", 1)
	if str(artifact["owner_kind"]) != "entity" \
			or (artifact["claimants"] as Array).size() != 2 \
			or str(artifact["dispute"]) != "contested":
		fails += 1; lines.append("transfer claimants")
	# Released claim stored, load cannot revive it, a
	# new lawful claim event can claim again.
	o.release_claim("site_territory", 1, "entity:3")
	if str(o.add_claimant("site_territory", 1,
			"entity:3", true)["standing"]) \
			!= "rejected_released_revival":
		fails += 1; lines.append("released revival")
	# Save and load: confiscated foreign item does not
	# revert, dispute does not clear, released claim
	# stays released, history retention per class.
	var snapshot: Dictionary = o.save_snapshot()
	if (snapshot["item|1"]["history"] as Array).size() != 1 \
			or (snapshot["artifact_written_work|1"][
				"history"] as Array).size() != 3:
		fails += 1; lines.append("history retention")
	# Corrupt 1 stored rights bundle and duplicate a
	# claimant; load repair must notice both.
	snapshot["item|2"]["rights_bundle"] = {"sell": true}
	snapshot["artifact_written_work|1"]["claimants"] = [
		"entity:2", "entity:2", "person:7"]
	var loaded: Dictionary = o.load_snapshot(
		snapshot, [], ["prison"])
	var foreign_item: Dictionary = o.record("item", 2)
	var prisoner: Dictionary = o.record("person", 9)
	var site: Dictionary = o.record("site_territory", 1)
	if str(loaded["standing"]) != "loaded" \
			or str(foreign_item["owner_kind"]) \
				!= "foreign_entity" \
			or str(foreign_item["dispute"]) \
				!= "confiscated" \
			or bool(foreign_item["rights_bundle"]["sell"]) \
			or str(prisoner["custodian"]) != "none" \
			or str(prisoner["owner_kind"]) \
				!= "foreign_entity" \
			or "entity:3" in site["claimants"] \
			or "entity:3" not in site["released_claimants"] \
			or (loaded["notices"] as Array).size() < 3:
		fails += 1; lines.append("load repair %s" % str(loaded))
	# Orphan owner: tombstone kept, contested, never
	# communal; dead pet owner makes the animal stray.
	var snapshot2: Dictionary = o.save_snapshot()
	var o2 = M.new()
	o2.load_snapshot(snapshot2, [7, 5], [])
	var orphan_item: Dictionary = o2.record("item", 1)
	var stray: Dictionary = o2.record("animal", 1)
	if str(orphan_item["owner_kind"]) != "person" \
			or int(orphan_item["owner_id"]) != 7 \
			or str(orphan_item["dispute"]) \
				!= "contested_orphan" \
			or str(stray["owner_kind"]) != "ownerless":
		fails += 1; lines.append("orphan repair")
	# Migration defaults: absent owner never communal.
	var o3 = M.new()
	for entity_class in classes:
		var migrated: Dictionary = o3.migrate_older(
			entity_class, 99, {})
		var rec: Dictionary = o3.record(entity_class, 99)
		if bool(migrated["communal"]) \
				or str(rec["owner_kind"]) == "fortress":
			fails += 1
			lines.append("migration default " + entity_class)
	# Interrupted transfer: uncommitted keeps title,
	# committed moves it, never both.
	var uncommitted: Dictionary = o.interrupted_transfer(
		"item", 1, "fortress", 1, false, 20)
	var committed: Dictionary = o.interrupted_transfer(
		"item", 1, "fortress", 1, true, 21)
	if str(uncommitted["owner_kind"]) != "person" \
			or str(committed["standing"]) != "transferred" \
			or str(o.record("item", 1)["owner_kind"]) \
				!= "fortress":
		fails += 1; lines.append("interrupted transfer")
	# Clone carries records, source untouched by copy.
	var cloned: Dictionary = o.clone_records()
	cloned["copy"].transfer("item", 1, "person", 7,
		"copy_only", 30)
	if str(cloned["standing"]) != "cloned_records_carried" \
			or str(o.record("item", 1)["owner_kind"]) \
				!= "fortress":
		fails += 1; lines.append("clone records")
	# Later class row: full tuple accepted, incomplete
	# and communal-default rows refused.
	var tuple := {}
	for field in M.TUPLE_FIELDS:
		tuple[field] = "printed, never communal"
	tuple["history_retention"] = "last_transfer_only"
	var communal: Dictionary = tuple.duplicate(true)
	communal["migration_default"] = "communal"
	if str(o.add_class_row("later_class", tuple).get(
			"standing", "")) != "row_added" \
			or str(o.add_class_row("later_class",
				tuple).get("standing", "")) \
				!= "rejected_duplicate_class" \
			or str(o.add_class_row("thin_class", {}).get(
				"standing", "")) \
				!= "rejected_incomplete_tuple" \
			or str(o.add_class_row("communal_class",
				communal).get("standing", "")) \
				!= "rejected_communal_default":
		fails += 1; lines.append("later class rows")
	# Neighbour preserved: cross-mode identity 20.18.
	if not load(
			"res://scripts/cross_mode_identity_equivalence.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 20.18 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count(
			"ID: VRF-20.22-ownership-persistence-record") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count(
				"ID: VRF-20.22-ownership-persistence-record"))
	if reg.count("ID: VRF-20.18-cross-mode-identity") != 1:
		fails += 1; lines.append("neighbour register row count %d"
			% reg.count("ID: VRF-20.18-cross-mode-identity"))
	if fails == 0:
		print("Prompt 20.22 gate PASS PARTIAL fails=0 rows=6 fields=7 cells=42 stored=6 derived=1 communal_defaults=0 hazards_repaired=4 released_revived=none dispute_cleared=none")
	else:
		print("Prompt 20.22 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
