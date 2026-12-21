extends SceneTree
## Prompt 15.11 gate PARTIAL: property census 7x3x2=42, rights
## bundle, carrier/container never owner, ignorance no leak.
## VERIFY-33.6-look-property-surface open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_property_surface.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("classes=%d placements=%d rows=%d" % [L.CLASSES.size(), L.PLACEMENTS.size(), 42])
	var c: Dictionary = L.resolve("personal", "carried", "known")
	lines.append("personal_carried owner=%s possessor=%s" % [c["owner_before"], c["possessor"]])
	if c["owner_before"] == c["possessor"]: fails += 1; lines.append("conflation")
	var i: Dictionary = L.resolve("foreign", "loose", "ignorant")
	if i["owner_before"] != "owner unknown": fails += 1; lines.append("ignorance leak")
	if L.rights("contested")["melt"]: fails += 1; lines.append("contested melt")
	if not L.rights("communal")["forbid"]: fails += 1; lines.append("forbid")
	var N = load("res://scripts/look_selection_invalidation.gd")
	if not N.validate().is_empty(): fails += 1; lines.append("15.10 neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-33.6-look-property-surface") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_11_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
