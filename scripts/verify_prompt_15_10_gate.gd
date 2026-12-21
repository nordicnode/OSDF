extends SceneTree
## Prompt 15.10 gate PARTIAL: invalidation census 6x8, corpse/
## residue retarget rows, slot-reuse guard, cleanup never claims.
## VERIFY-32.7-look-invalidation open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_selection_invalidation.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("classes=%d triggers=%d rows=%d" % [L.CLASSES.size(), L.TRIGGERS.size(), L.CLASSES.size() * L.TRIGGERS.size()])
	var d: Dictionary = L.resolve("creature", "died", 7, 1, 7, 1)
	lines.append("creature_died=%s" % d["fate"])
	if d["fate"] != "retarget_corpse": fails += 1; lines.append("corpse")
	var r: Dictionary = L.resolve("item", "destroyed", 7, 1, 7, 2)
	lines.append("slot_reuse=%s" % r["fate"])
	if r["fate"] != "close": fails += 1; lines.append("reuse")
	if L.fate("building", "deconstructed") != "close": fails += 1; lines.append("deconstruct")
	if not L.fate("fluid", "died").begins_with("impossible"): fails += 1; lines.append("impossible")
	var I = load("res://scripts/look_identity.gd")
	if not I.validate().is_empty(): fails += 1; lines.append("15.7 neighbour")
	var M = load("res://scripts/look_material_precision.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("15.9 neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-32.7-look-invalidation") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_10_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
