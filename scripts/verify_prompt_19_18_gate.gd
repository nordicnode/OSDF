extends SceneTree
## Prompt 19.18 gate PARTIAL: VRF-19.18-stock-uncertainty open.
## Fixture counts staged in-memory only (6.14): never written to
## data/save/, gamelog, legends or records; negative assertion:
## the hidden fixture count 9999 must not appear in any form.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_uncertainty_form.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Every tier, same true count: rounded+? until highest exact.
	var want := {1: "100000?", 2: "120000?", 3: "123000?",
		4: "123500?", 5: "123456"}
	for level in range(1, 6):
		var f: Dictionary = O.form_for(123456, level)
		if f["display"] != want[level]:
			fails += 1; print("tier ", level, " ", f)
		if level < 5 and (f["form"] != "rounded_question" \
				or bool(f["exact_claim"])):
			fails += 1; print("imprecise reads exact ", f)
		if level == 5 and not bool(f["exact_claim"]):
			fails += 1; print("highest not exact ", f)
		if str(f["interval"]) != "" or str(f["age_annotation"]) != "":
			fails += 1; print("invented annotation ", f)
	# Below threshold exact at every tier; zero is None.
	if O.form_for(9, 1)["display"] != "9" \
			or not bool(O.form_for(9, 1)["exact_claim"]) \
			or O.form_for(0, 1)["display"] != "None" \
			or O.form_for(0, 5)["form"] != "none":
		fails += 1; print("below threshold / zero")
	# Age changes nothing; precision is the only axis (19.16).
	if O.aged_form(123456, 1, 0) != O.aged_form(123456, 1, 403200) \
			or O.aged_form(9, 5, 403200)["display"] != "9":
		fails += 1; print("age axis leaked")
	# Refresh: records work raises precision, ? form transitions.
	if O.refresh_form(123456, 4, 5)["display"] != "123456" \
			or O.refresh_form(123456, 1, 5)["display"] != "120000?":
		fails += 1; print("refresh transition")
	# Derived total: true sum then precision once, never sum of
	# rounded points (14+14 at L1 is 30?, not 10?+10?=20).
	var tot: Dictionary = O.derived_total([14, 14], 1)
	if tot["display"] != "30?" or int(tot["true_count"]) != 28 \
			or bool(tot["exact_claim"]):
		fails += 1; print("derived total ", tot)
	if O.derived_total([14, 14], 5)["display"] != "28":
		fails += 1; print("derived exact")
	# Warnings: manager reads displayed figure, kitchen/trade
	# read true stock (19.16); rounding alone flips manager only.
	if not O.warning_fires("manager_conditions", 28, 1, 25) \
			or O.warning_fires("manager_conditions", 24, 1, 25) \
			or not O.warning_fires("kitchen_permissions", 24, 1, 24) \
			or O.warning_fires("trade_offers", 24, 1, 25):
		fails += 1; print("warning reads")
	# Entitlement: hidden stock moves neither figure nor form.
	var items := [{"id": 1, "kind": "bar", "count": 14},
		{"id": 2, "kind": "bar", "count": 9999, "revealed": false}]
	var ef: Dictionary = O.entitled_form(items, 1)
	if ef["display"] != "10?" or int(ef["true_count"]) != 14 \
			or "9999" in str(ef):
		fails += 1; print("entitlement side-channel ", ef)
	# No interval/band glyphs anywhere in rendered forms.
	for n in [0, 9, 14, 123456, 999999]:
		for level in range(1, 6):
			var d := str(O.form_for(n, level)["display"])
			if "±" in d or "-" in d or "~" in d:
				fails += 1; print("interval glyph ", d)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in O.REGISTER_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ", reg.count("ID: " + id))
	if O.consumer_status()["status"] != "PARTIAL":
		fails += 1; print("consumer status")
	print("verify_prompt_19_18_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
