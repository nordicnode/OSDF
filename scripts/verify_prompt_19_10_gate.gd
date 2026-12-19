extends SceneTree
## Prompt 19.10 gate PARTIAL: precedence table all six z sub-screens,
## four frames vs ref46/47/48 exact + health interim, CHR-LIST cited
## not redefined, nine register rows once each (4 discharged on refs).
const Owner = preload("res://scripts/status_subscreens_chrome.gd")
func _init() -> void:
	var fails := 0
	if not Owner.validate().is_empty():
		fails += 1; print("validate ", Owner.validate())
	# Precedence fixtures: local wins, global inert, single action.
	var expect := {
		"kitchen|Tab": "change category", "stone|Tab": "stone type",
		"stone|Enter": "set restricted", "stone|Left": "browse reactions",
		"animals|Enter": "toggle pet availability",
		"animals|Right": "toggle view", "stocks|Tab": "toggle grouped/single mode",
		"kitchen|Left": "inert", "health|Tab": "inert", "health|Enter": "inert",
		"animals|Tab": "inert", "stocks|Right": "inert", "food|Tab": "global",
		"kitchen|Esc": "leave one level", "health|Esc": "leave one level"}
	for k in expect:
		var parts: PackedStringArray = k.split("|")
		var p: Dictionary = Owner.precedence(parts[0], parts[1])
		if str(p.get("action", "")) != expect[k]:
			fails += 1; print("precedence ", k, " ", p)
		if parts[0] != "food" and not bool(p.get("global_inert", false)):
			fails += 1; print("global not inert ", k)
		if int(p.get("actions_per_press", 9)) > 1 or bool(p.get("queued_for_replay", true)):
			fails += 1; print("double/queued ", k)
	if Owner.PRECEDENCE.size() != 30:
		fails += 1; print("precedence count ", Owner.PRECEDENCE.size())
	# Frames: exact strings present, struck spec mocks absent as classic.
	var all_frames := str(Owner.FRAMES)
	for s in ["Ingredient Type", "Permissions", "Toggle cook.", "Stone Restrictions",
			"Economic Stone", "Other Stone", "Magma-safe", "Creatures",
			"Overall Training", "Uninterested", "Toggle pet availability.",
			"Citizens", "Livestock", "(none)"]:
		if s not in all_frames:
			fails += 1; print("frame missing ", s)
	for bad in ["Animals: Individuals", "\"On\"", "yellow key"]:
		if bad in all_frames:
			fails += 1; print("struck mock shipped ", bad)
	# CHR-LIST cited by ID from 8.7, never redefined in owner.
	var src := FileAccess.get_file_as_string("res://scripts/status_subscreens_chrome.gd")
	for chr_id in Owner.CHR_CITATIONS:
		if chr_id not in src:
			fails += 1; print("chr citation ", chr_id)
	if "CHR-LIST-selector :=" in src or "selector_glyph" in src:
		fails += 1; print("chrome redefined")
	# Main wiring: precedence gate consulted, stone Tab reachable,
	# arrangement cycle guarded inside sub-screens.
	var main_src := FileAccess.get_file_as_string("res://scripts/main.gd")
	for s in ["status_subscreens_chrome.gd", "is_local_action(sub_now, prec_key)",
			'in ["kitchen", "stone"]', 'sid == "status" and not str(ui_state.get("status_subscreen"']:
		if s not in main_src:
			fails += 1; print("main wiring ", s)
	# Renderer empty/section interim present, invented sentences gone.
	var rend := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	for s in ["19.10 interim empty", '"Citizens", "Livestock"']:
		if s not in rend:
			fails += 1; print("renderer ", s)
	for bad in ["No domesticated animals.", "No patients.", '" (livestock)"']:
		if bad in rend:
			fails += 1; print("invented renderer string ", bad)
	# Register: nine rows once each, discharged carry ref evidence.
	var vreg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in Owner.REGISTER_IDS:
		if vreg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ", vreg.count("ID: " + id))
	for id in Owner.DISCHARGED:
		var at: int = vreg.find("ID: " + id)
		if at < 0 or "STATUS: DISCHARGED" not in vreg.substr(at, 400):
			fails += 1; print("discharged status ", id)
	for id in Owner.OPEN_IDS:
		var at2: int = vreg.find("ID: " + id)
		if at2 < 0 or "STATUS: VERIFY" not in vreg.substr(at2, 400):
			fails += 1; print("open status ", id)
	print("verify_prompt_19_10_gate ", "PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " open=", Owner.OPEN_IDS)
	quit(1 if fails else 0)
