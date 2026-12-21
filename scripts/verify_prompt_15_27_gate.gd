extends SceneTree
## Prompt 15.27 gate PARTIAL: look-panel equivalence
## forms census 4 surfaces x 6 equivalence forms x 3
## boundaries = 63 rowed + 9 impossible, full 70.44
## tuple per row; exact versus near-equivalent with
## differing fields named, fungible items versus
## individual creatures, summary substitution with
## named distinction loss and flagged members,
## purpose-scoped counts-as, breaking at refresh,
## persistence exact.
## VERIFY-49.21-15-27-equivalence.
func _item(id: String, quality: String = "plain",
		wear: String = "none",
		ownership: String = "none",
		forbidden: bool = false) -> Dictionary:
	return {"id": id, "kind": "mug", "quality": quality,
		"wear": wear, "ownership": ownership,
		"forbidden": forbidden, "contents": "empty"}
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_equivalence_forms.gd")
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
	var exact = L.classify_pair(_item("a"), _item("b"))
	var near = L.classify_pair(_item("a"),
		_item("b", "fine", "worn", "owned", true))
	if exact["verdict"] != "exact_equivalent" \
			or exact["interchangeable_for_hauling"] \
			or near["verdict"] != "near_equivalent" \
			or near["interchangeable"]:
		fails += 1; lines.append("exact vs near")
	var dwarf := _item("d1")
	dwarf["creature"] = true
	var dwarf2 := _item("d2")
	dwarf2["creature"] = true
	if L.classify_pair(dwarf, dwarf2)["fungible"]:
		fails += 1; lines.append("creature individual")
	var missing := _item("a")
	missing.erase("wear")
	var unk = L.classify_pair(missing, _item("b"))
	if unk["verdict"] != "unknown_equivalence" \
			or unk["backfilled"]:
		fails += 1; lines.append("unknown not backfilled")
	var summ = L.stack_summary([_item("a"),
		_item("b", "fine", "worn", "owned", true)],
		"display")
	if summ["equivalence"] != "near_equivalent" \
			or summ["flagged_members"] != ["b"] \
			or summ["hidden_flagged_members"] != 0 \
			or summ["certifies_every_member"]:
		fails += 1; lines.append("summary loss/flags")
	if L.stack_summary([_item("a")], "hauling")[
			"substitution_granted"] \
			or L.counts_as_purpose("use")["granted"]:
		fails += 1; lines.append("purpose scope")
	var members := [_item("a"), _item("b", "fine")]
	if not L.inspect_summary(members, "kind")[
			"counts_as_member_inspection"] \
			or L.inspect_summary(members, "quality")[
				"counts_as_member_inspection"]:
		fails += 1; lines.append("inspect summary")
	var prior := [_item("a"), _item("b")]
	var changed = L.refresh_grouping(prior,
		[_item("a"), _item("b", "plain", "worn")])
	if changed["verdict"] != "broken" \
			or changed["persists_by_inertia"] \
			or L.refresh_grouping(prior,
				[_item("a"), _item("b")])["verdict"] \
				!= "persists":
		fails += 1; lines.append("refresh breaking")
	if L.equivalence_boundary("near_equivalent",
			"transfer")["near_upgraded_to_exact"] \
			or L.equivalence_boundary("broken",
				"save_load")["broken_healed"]:
		fails += 1; lines.append("persistence exact")
	var A = load("res://scripts/look_panel_provenance_forms.gd")
	if not A.validate().is_empty():
		fails += 1; lines.append("15.26 neighbour")
	var B = load("res://scripts/look_panel_failure_forms.gd")
	if not B.validate().is_empty():
		fails += 1; lines.append("15.25 neighbour")
	var C = load("res://scripts/look_panel_aggregation_forms.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("15.24 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-49.21-15-27-equivalence") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_27_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
