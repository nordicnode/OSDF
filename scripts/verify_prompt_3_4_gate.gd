extends SceneTree
## Prompt 3.4 gate: embark title census/rights/triggers/hazards.
## PASS PARTIAL while VERIFY-33.15-embark-territory-title open.
const ET = preload("res://scripts/embark_title.gd")
var failures := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		failures += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := ET.census()
	check(rows.size() == 11, "11 stratum/feature rows")
	var seen := {}
	for row in rows:
		seen[row["asset_class"]] = true
		for field in ["asset_class", "owner_before", "owner_after",
				"possessor", "custodian", "claimants", "rights",
				"claim_trigger", "claim_moment", "dispute_state",
				"resolution_trigger", "observable"]:
			check(row.has(field), "row field " + field)
		check(row["rights"].size() == 8, "8 rights ruled")
		for r in ET.RIGHTS:
			check(row["rights"][r] in ["granted", "refused"], "right verdict " + r)
		check(row["label"] == ET.INTERIM, "interim labelled")
		check(row["verify"] == "VERIFY-33.15-embark-territory-title", "verify named")
	for cls in ET.CLASSES:
		check(seen.has(cls), "class present " + cls)
	# No inheritance: cavern row independent of surface row.
	check(ET.row_for("cavern_layer")["owner_after"] == "fortress", "cavern own row")
	check(ET.row_for("ruin")["owner_after"] == "contested", "ruin contested")
	# Designation refusals before irreversible work; loot != dig.
	check(not ET.designation_verdict("ruin", "loot")["allowed"], "ruin loot refused")
	check(not ET.designation_verdict("lair", "dig")["allowed"], "lair dig refused")
	check(ET.designation_verdict("surface_land", "dig")["allowed"], "surface dig granted")
	check(ET.designation_verdict("river_stream_water", "dam_or_divert")["allowed"], "river dam ruled granted interim")
	check(not ET.designation_verdict("aquifer_water", "loot")["allowed"], "aquifer loot refused")
	check(ET.designation_verdict("ruin", "grant_passage")["allowed"], "passage granted")
	check(not ET.designation_verdict("bogus", "dig")["allowed"], "unknown class refused")
	check(not ET.designation_verdict("ruin", "bogus")["allowed"], "unknown right refused")
	# Discovery reveals only.
	var trig := ET.triggers()
	check(trig.size() == 6, "6 triggers")
	for t in trig:
		check(t["label"] == ET.INTERIM, "trigger interim")
	check("reveals" in trig[1]["effect"], "discovery reveals")
	# Hazards ruled, none silent.
	var hz := ET.hazards()
	check(hz.size() == 4, "4 hazards")
	for h in hz:
		check(h["ruling"] != "", "hazard ruling printed")
		check(h["label"] == ET.INTERIM, "hazard interim")
	if failures == 0:
		print("verify_prompt_3_4_gate PASS PARTIAL (VERIFY-33.15-embark-territory-title open)")
	else:
		print("verify_prompt_3_4_gate FAIL ", failures)
	quit(0 if failures == 0 else 1)
