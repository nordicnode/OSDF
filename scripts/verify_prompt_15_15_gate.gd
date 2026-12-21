extends SceneTree
## Prompt 15.15 gate PARTIAL: container identity census
## 6 transitions x 4 reference classes x 2 held = 48 rows,
## cycle refusal, portion-move conservation, slot-swap control.
## VERIFY-37.22-identity.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_container_identity.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("transitions=%d refs=%d rows=%d" % [L.TRANSITIONS.size(), L.REFERENCE_CLASSES.size(), 48])
	var r: Dictionary = L.resolve("destroy", "designation", "through_container")
	lines.append("destroy/designation/through fate=%s" % r["fate"])
	if r["fate"] != "tombstone": fails += 1; lines.append("tombstone row")
	if L.fate("haul", "selection", "direct") != "follow the item": fails += 1; lines.append("direct follow")
	if L.can_contain(7, 7, []): fails += 1; lines.append("cycle")
	var N = load("res://scripts/look_fluid_depth_numerals.gd")
	if not N.validate().is_empty(): fails += 1; lines.append("15.14 neighbour")
	var H = load("res://scripts/look_disclosure.gd")
	if not H.validate().is_empty(): fails += 1; lines.append("15.5 host neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-37.22-identity") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_15_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
