extends SceneTree

## Prompt 1.8 gate: core symmetry record. PARTIAL naming
## VERIFY-44.15-1-8-symmetry and template owner 70.39.

const Owner := preload("res://scripts/core_symmetry_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 35, "census 5x7=35 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s" % [r["subject_surface"], r["direction_form"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["parties", "forward_rule", "reverse_rule", "back_reference",
				"reciprocal_obligation", "rendering_per_side", "inverse_kind",
				"transform", "sign_convention", "persistence", "distinction",
				"verify_row", "template_owner", "label"]:
			check(String(r[f]) != "", "blank field %s %s" % [key, f])
	check(impossible > 0 and impossible < 35, "impossible rows printed %d" % impossible)

	# Reciprocal vs one-way never collapse.
	var rec := Owner.record("relation", "reciprocal")
	check(rec["ok"] and rec["back_reference"] and rec["reciprocal_obligation"], "reciprocal both sides")
	var one := Owner.record("relation", "one_way")
	check(one["ok"] and not one["back_reference"] and not one["reciprocal_obligation"], "one-way neither")
	check(Owner.render(one, "reverse") == "no reverse relation", "one-way reverse refused in render")
	check(Owner.render(rec, "reverse") != Owner.render(one, "reverse"), "reciprocal != one-way reverse")
	check(not Owner.record("relation", "reciprocal", {"back_reference": false})["ok"], "reciprocal without backref refused")
	check(not Owner.record("relation", "one_way", {"back_reference": true})["ok"], "one-way with backref refused")

	# Asymmetric: dimension detail required, inverse != exact undo.
	for form in ["asymmetric_cost", "asymmetric_visibility", "asymmetric_access"]:
		check(not Owner.record("path_access", form)["ok"], form + " without detail refused")
		var a := Owner.record("path_access", form, {"dimension_detail": "forward 1, reverse 5",
			"inverse_kind": "asymmetric_inverse"})
		check(a["ok"], form + " recorded")
		check("not an exact undo" in a["reverse_rule"] or form != "asymmetric_cost", "inverse distinguished")
	check(not Owner.record("path_access", "asymmetric_cost",
		{"dimension_detail": "f1 r5", "inverse_kind": "exact_undo"})["ok"], "unproven exact undo refused")
	check(Owner.record("path_access", "asymmetric_cost",
		{"dimension_detail": "f1 r5", "inverse_kind": "exact_undo", "exact_undo_proof": true})["ok"],
		"proven exact undo allowed")

	# Mirrored/sign never assumed.
	check(not Owner.record("glyph", "mirrored_rotated")["ok"], "unnamed transform refused")
	check(Owner.record("glyph", "mirrored_rotated", {"transform": "mirror-x flips facing"})["ok"], "named transform")
	check(not Owner.record("signed_quantity", "sign_orientation")["ok"], "unnamed convention refused")
	check(Owner.record("signed_quantity", "sign_orientation",
		{"sign_convention": "east positive, north left"})["ok"], "named convention")
	check(not Owner.record("glyph", "reciprocal")["ok"], "impossible refused")
	check(not Owner.record("relation", "bogus")["ok"], "unrowed refused")

	# Persistence: one-way never symmetrised, forged refused.
	var back := Owner.deserialize(Owner.serialize(one))
	check(back["ok"] and back["direction_form"] == "one_way" and not back["back_reference"], "one-way roundtrip")
	var forged := Owner.serialize(one)
	forged["back_reference"] = true
	check(not Owner.deserialize(forged)["ok"], "forged symmetrisation refused")
	var aback := Owner.deserialize(Owner.serialize(Owner.record("ledger", "asymmetric_cost",
		{"dimension_detail": "debit 10 credit 9", "inverse_kind": "asymmetric_inverse"})))
	check(aback["ok"] and aback["inverse_kind"] == "asymmetric_inverse", "asymmetric roundtrip")

	# Same shape, same ruling.
	check(Owner.record("relation", "one_way") == Owner.record("relation", "one_way"), "identical shapes identical")

	print("verify_prompt_1_8_gate: %s fails=%d census=%d impossible=%d PARTIAL VERIFY-44.15-1-8-symmetry template 70.39" % [
		"PASS" if fails == 0 else "FAIL", fails, rows.size(), impossible])
	quit(1 if fails else 0)
