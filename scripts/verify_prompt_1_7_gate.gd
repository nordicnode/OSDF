extends SceneTree

## Prompt 1.7 gate: core absence record. PARTIAL naming
## VERIFY-43.15-1-7-absence and template owner 70.38.

const Owner := preload("res://scripts/core_absence_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 42, "census 6x7=42 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s" % [r["subject_class"], r["absence_form"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["empty_behaviour", "no_target_owner_witness", "missing_reference_form",
				"behaviour", "empty_state_text_count", "negation_wording",
				"default_source", "placeholder", "persistence", "distinction",
				"verify_row", "template_owner", "label"]:
			check(String(r[f]) != "", "blank field %s %s" % [key, f])
	check(impossible > 0 and impossible < 42, "impossible rows printed %d" % impossible)

	# Seven forms distinct: behaviour+render never all collapse.
	var renders := {}
	var behaviours := {}
	for form in Owner.FORMS:
		var cls := "entity"
		match form:
			"present_but_empty": cls = "container_list"
			"zero": cls = "quantity"
			"null_reference": cls = "reference"
			"negated": cls = "condition"
		var rec := Owner.record(cls, form, "init default" if form == "default_substituted" else "")
		check(rec["ok"], "record " + form)
		renders[form] = Owner.render(rec)
		behaviours[form] = rec["behaviour"]
	check(renders["absent"] == "", "absent omitted")
	check(renders["zero"] == "0", "zero explicit numeral")
	check(renders["unknown"] == "Unknown", "unknown not blank/zero/none")
	check(renders["present_but_empty"] == "None", "empty explicit none")
	check(renders["absent"] != renders["present_but_empty"], "absent != empty")
	check(behaviours["unknown"] != behaviours["present_but_empty"], "unknown wait != empty no-op")
	check(behaviours["absent"] != behaviours["null_reference"], "absent refuse != null cancel")
	check("default" in renders["default_substituted"], "default marked")

	# Negative controls.
	check(not Owner.record("quantity", "present_but_empty")["ok"], "impossible refused")
	check(not Owner.record("entity", "bogus")["ok"], "unrowed refused")
	check(not Owner.record("entity", "default_substituted")["ok"], "sourceless default refused")
	check(not Owner.record("entity", "absent", "", true)["ok"], "placeholder misuse refused")
	check(Owner.record("entity", "unknown", "", true)["ok"], "flagged unknown placeholder")

	# Persistence: unknown stays unknown, default stays default.
	for form in ["unknown", "default_substituted", "zero", "absent"]:
		var cls := "quantity" if form == "zero" else "entity"
		var rec := Owner.record(cls, form, "named source" if form == "default_substituted" else "")
		var back := Owner.deserialize(Owner.serialize(rec))
		check(back["ok"] and back["absence_form"] == form, "roundtrip " + form)
		check(back["is_default"] == (form == "default_substituted"), "default marking " + form)
	var forged := Owner.serialize(Owner.record("entity", "unknown"))
	forged["is_default"] = true
	check(not Owner.deserialize(forged)["ok"], "forged default refused")

	# Same shape, same ruling (pure function).
	check(Owner.record("reference", "null_reference") == Owner.record("reference", "null_reference"),
		"identical shapes identical")

	print("verify_prompt_1_7_gate: %s fails=%d census=%d impossible=%d PARTIAL VERIFY-43.15-1-7-absence template 70.38" % [
		"PASS" if fails == 0 else "FAIL", fails, rows.size(), impossible])
	quit(1 if fails else 0)
