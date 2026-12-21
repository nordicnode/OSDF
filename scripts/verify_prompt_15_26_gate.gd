extends SceneTree
## Prompt 15.26 gate PARTIAL: look-panel provenance
## forms census 4 surfaces x 6 provenance forms x 3
## boundaries = 63 rowed + 9 impossible, full 70.43
## tuple per row; original versus copied derivation,
## stack member attribution, stale-copy detection,
## forged/loss/unknown kept distinct, lineage exact.
## VERIFY-48.21-15-26-provenance.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_provenance_forms.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var rowed := 0
	var impossible := 0
	for s in L.SURFACES:
		for f in L.FORMS:
			for b in L.BOUNDARIES:
				var v = L.resolve(s, f, b)["verdict"]
				if v == "rowed":
					rowed += 1
				elif v == "impossible":
					impossible += 1
	lines.append("surfaces=%d forms=%d boundaries=%d rowed=%d impossible=%d" % [L.SURFACES.size(), L.FORMS.size(), L.BOUNDARIES.size(), rowed, impossible])
	if rowed != 63 or impossible != 9:
		fails += 1; lines.append("census")
	var orig = L.derive_entry("item-1", "tile_look",
		"direct_observation")
	var copy = L.derive_entry("item-1", "summary",
		"copied_summary")
	if orig["status"] != "original" \
			or copy["status"] != "copied" \
			or copy["presented_as_observation"]:
		fails += 1; lines.append("original vs copied")
	var unk = L.derive_entry("", "tile_look",
		"direct_observation")
	if unk["verdict"] != "unknown" or unk["backfilled"]:
		fails += 1; lines.append("unknown not backfilled")
	var stack = L.stack_provenance([
		{"id": "a", "qty": 5, "source": "tile_look",
			"copy_generation": 0},
		{"id": "b", "qty": 5, "source": "summary",
			"copy_generation": 1}], "sum_quantity")
	if stack["member_ids"] != ["a", "b"] \
			or stack["total_quantity"] != 10 \
			or not stack["mixed_provenance"] \
			or stack["presented_as_raw"]:
		fails += 1; lines.append("stack provenance")
	if L.inspect_value("dwarf-1", "total", "derived",
			"unit_record", "")["verdict"] != "unknown" \
			or L.inspect_value("dwarf-1", "name",
				"stale", "unit_record",
				"")["presented_as_current"]:
		fails += 1; lines.append("inspect provenance")
	var ref = L.refresh_provenance(7, 8, ["a"],
		[{"id": "b", "copy_generation": 1}])
	if ref["values"][0]["status"] != "original" \
			or ref["values"][1]["status"] != "stale_copy" \
			or ref["values"][1]["copy_generation"] != 2 \
			or ref["silently_carried"] != 0:
		fails += 1; lines.append("refresh stale copy")
	if L.classify_provenance(true, true, "claimed",
			"actual")["verdict"] != "forged_attribution" \
			or L.classify_provenance(true, false, "",
				"")["verdict"] != "provenance_loss" \
			or L.classify_provenance(false, false, "",
				"")["verdict"] != "unknown":
		fails += 1; lines.append("forged/loss/unknown")
	if L.lineage_boundary("provenance_loss",
			"transfer")["status"] != "provenance_loss" \
			or L.lineage_boundary("copied",
				"save_load")["copy_reset_to_original"]:
		fails += 1; lines.append("lineage exact")
	var A = load("res://scripts/look_panel_failure_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.25 neighbour")
	var B = load("res://scripts/look_panel_aggregation_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.24 neighbour")
	var C = load("res://scripts/look_panel_boundary_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.23 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-48.21-15-26-provenance") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_26_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
