extends SceneTree
## Prompt 17.5 gate PARTIAL VRF-17.5-unit-membership open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/unit_list_membership.gd")
	var S = load("res://scripts/unit_list_shell.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("validate")
	var cit := {"id":1,"name":"Urist","species":"dwarf","citizen":true,"x":5,"y":5,"z":0}
	var amb := {"id":2,"name":"Hidden Ambusher","role":"ambusher","hidden":true,"x":9,"y":9,"z":0}
	var cav := {"id":3,"name":"Cavern Beast","role":"cavern_wildlife","cavern":true,"x":3,"y":3,"z":-10}
	var sealed := {"id":4,"name":"Sealed Dwarf","species":"dwarf","citizen":true,"sealed":true,"death_tick":1000,"x":1,"y":1,"z":0}
	var pop: Array = [cit, amb, cav]
	var rev := {1:true, 2:true, 3:true}
	# Undiscovered: not listed/counted/zoomable, order unperturbed.
	if M.is_listed(amb, true): fails += 1; lines.append("ambusher listed")
	if M.is_listed(cav, true): fails += 1; lines.append("cavern listed unbreached")
	if M.zoom_ruling(amb, true) != "refused": fails += 1; lines.append("ambusher zoom")
	var others: Array = S.units_for_tab(pop, [], 2, rev)
	if not others.is_empty(): fails += 1; lines.append("others leak "+str(others))
	if M.counts(pop, rev) != [1,0,0,0]: fails += 1; lines.append("counts leak "+str(M.counts(pop, rev)))
	# Discovery flips exactly pinned rows.
	amb["spotted"] = true
	cav["cavern_breached"] = true
	if not M.is_listed(amb, true) or not M.is_listed(cav, true): fails += 1; lines.append("discovery flip")
	if M.counts(pop, rev) != [1,0,2,0]: fails += 1; lines.append("counts after")
	if S.units_for_tab(pop, [], 2, rev).size() != 2: fails += 1; lines.append("others after")
	# Sealed unwitnessed timeline.
	if M.transition(sealed, 1000)["tab"] != 0: fails += 1; lines.append("at death tab")
	if M.transition(sealed, 1000 + M.MISSING_AFTER_TICKS - 1)["state"] != "unwitnessed_dead_unreported": fails += 1; lines.append("before missing")
	var miss: Dictionary = M.transition(sealed, 1000 + M.MISSING_AFTER_TICKS)
	if miss["state"] != "missing" or miss["status"] != "Missing" or miss["date_known"] or miss["zoom"] != "last_known": fails += 1; lines.append("missing "+str(miss))
	sealed["corpse_discovered"] = true
	var dec: Dictionary = M.transition(sealed, 99999)
	if dec["state"] != "deceased" or dec["status"] != "Deceased" or not dec["date_known"] or dec["zoom"] != "corpse": fails += 1; lines.append("deceased "+str(dec))
	# Witnessed immediate; ghost/memorial/off-map.
	if M.transition({"deceased":true,"witnessed_death":true}, 0)["state"] != "deceased": fails += 1; lines.append("witnessed")
	if M.zoom_ruling({"id":9,"citizen":true,"off_map":true}, true) != "refused": fails += 1; lines.append("offmap zoom")
	if M.CLASSES.size() != 17: fails += 1; lines.append("classes")
	var src: String = FileAccess.get_file_as_string("res://scripts/unit_list_membership.gd")
	for tok in ["hover_card","sort_units","debug_spawn"]:
		if src.contains(tok): fails += 1; lines.append("token "+tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: " + M.VRF) != 1: fails += 1; lines.append("register once")
	print("verify_prompt_17_5_gate %s fails=%d classes=17 VRF-17.5-unit-membership open" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
