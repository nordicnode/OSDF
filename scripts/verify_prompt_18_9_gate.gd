extends SceneTree
## Prompt 18.9 gate PARTIAL naming
## VERIFY-29.16-cancellation-specificity. Fixture-only staged
## dictionaries (6.14 contract cited): job blocked by a hidden
## feature and an unseen item, ignorant and knowledgeable
## reporters in turn; cleanup asserted. No play world, save,
## gamelog, legends or records touched.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/cancellation_specificity.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Hidden cavern feature: ignorant reporter vague, no zoom,
	# no feature name/count/location in text.
	var ctx := {"reporter": "Urist", "name": "Adamantine vein",
		"count": 3, "location": [40, 41, -2],
		"item": "adamantine wafer", "creature": "Forgotten Beast"}
	var ign: Dictionary = O.report("NO_PATH",
		"undiscovered_feature", "unknown", ctx)
	if ign["text"] != O.VAGUE_FORM or ign["specificity"] != "vague" \
			or not (ign["zoom"] as Dictionary).is_empty() \
			or ign["zoom_form"] != O.ZOOM_REFUSAL:
		fails += 1; print("ignorant feature ", ign)
	for leak in ["Adamantine", "adamantine", "Forgotten", "40", "3"]:
		if str(ign["text"]).contains(leak):
			fails += 1; print("leak ", leak)
	# Unseen item, same ignorant reporter: identical vague form,
	# so wording cannot distinguish hidden causes.
	var item: Dictionary = O.report("ITEM_LOST", "unseen_item",
		"unknown", ctx)
	if item["text"] != ign["text"] \
			or not (item["zoom"] as Dictionary).is_empty():
		fails += 1; print("vague differs by cause ", item)
	# Repeated vague cancellations: identical text and refusal,
	# no triangulation through specificity differences.
	for cls in O.CLASSES:
		var r: Dictionary = O.report("NO_PATH", cls, "unknown", ctx)
		if r["text"] != O.VAGUE_FORM or r["zoom_form"] != O.ZOOM_REFUSAL:
			fails += 1; print("triangulation ", cls, r)
	# Knowledgeable reporter: named text and precise zoom lawful.
	var know: Dictionary = O.report("INTERRUPTED_BY_CREATURE",
		"hidden_creature", "seen",
		{"reporter": "Urist", "creature": "Goblin",
		"location": [40, 41, -2]})
	if know["text"] != "Interrupted by Goblin" \
			or know["specificity"] != "named" \
			or int((know["zoom"] as Dictionary).get("x", -1)) != 40:
		fails += 1; print("knowledgeable ", know)
	# Heard: class only, last-known zoom, never precise blocker.
	var heard: Dictionary = O.report("INTERRUPTED_BY_CREATURE",
		"hidden_creature", "heard",
		{"creature": "Goblin", "location": [40, 41, -2],
		"last_known": [10, 11, 0]})
	if heard["text"] != "Interrupted" \
			or (heard["zoom"] as Dictionary).get("kind", "") != "last_known":
		fails += 1; print("heard ", heard)
	# Shared learning: record counts only when sharing row met;
	# otherwise personal knowledge limits the reporter.
	var unshared: Dictionary = O.report("NO_PATH",
		"undiscovered_feature", "unknown",
		{"record_state": "seen", "shared_record": false,
		"location": [40, 41, -2]})
	if unshared["text"] != O.VAGUE_FORM:
		fails += 1; print("silent spread ", unshared)
	var shared: Dictionary = O.report("NO_PATH",
		"undiscovered_feature", "unknown",
		{"record_state": "seen", "shared_record": true,
		"location": [40, 41, -2]})
	if shared["specificity"] != "named" \
			or (shared["zoom"] as Dictionary).is_empty():
		fails += 1; print("shared record ", shared)
	# Historical mint-time specificity never upgrades.
	var hist: Dictionary = O.historical(ign)
	if hist["text"] != O.VAGUE_FORM or hist["mint_state"] != "unknown":
		fails += 1; print("historical upgrade ", hist)
	# Tuple printed in full.
	for k in ["speaker", "channel", "range_occlusion", "audience",
			"delay", "failure_form"]:
		if str((ign["tuple"] as Dictionary).get(k, "")) == "":
			fails += 1; print("tuple missing ", k)
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-29.16-cancellation-specificity") != 1:
		fails += 1; print("register count")
	# Cleanup: fixture dictionaries only.
	ctx.clear(); ign.clear(); item.clear(); know.clear()
	heard.clear(); unshared.clear(); shared.clear(); hist.clear()
	if not ctx.is_empty() or not ign.is_empty():
		fails += 1; print("cleanup")
	print("verify_prompt_18_9_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(0 if fails == 0 else 1)
