extends SceneTree
## Prompt 17.9 gate PARTIAL VERIFY-29.15-identification open.
## Fixture-only staged records (6.14); cleanup drops arrays.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var I = load("res://scripts/identification_channels.gd")
	if not I.validate().is_empty(): fails += 1; lines.append("validate "+str(I.validate()))
	# Unintroduced visitor: assumed name believed, true hidden.
	var visitor := {"id":1,"class":"visitor","name":"Assumed Visitor","alias":"Assumed Visitor","true_name":"Zqxhidden True","profession":"Poet","affiliation":"Declared Civ"}
	if I.display_name(visitor) != "Assumed Visitor": fails += 1; lines.append("visitor display")
	if I.search_matches([visitor], "Zqxhidden").size() != 0: fails += 1; lines.append("true name leak")
	if I.search_matches([visitor], "Assumed").size() != 1: fails += 1; lines.append("believed search")
	visitor["alias_exposed"] = true
	if I.display_name(visitor) != "Zqxhidden True": fails += 1; lines.append("exposure display")
	if I.search_matches([visitor], "Zqxhidden").size() != 1: fails += 1; lines.append("exposure search")
	# Invader corpse generic exact to 05-others, name never.
	var inv := {"id":2,"class":"invader","name":"Hidden Goblinname","species_label":"Human","profession":"Axeman","corpse":true}
	if I.display_name(inv) != "Human Axeman Corpse": fails += 1; lines.append("invader generic "+I.display_name(inv))
	if I.search_matches([inv], "Hidden").size() != 0: fails += 1; lines.append("invader leak")
	if I.channel_row("invader","name")[0] != "none": fails += 1; lines.append("invader channel")
	# Wild generic, tame named (06-deadmissing).
	var wild := {"id":3,"class":"wild_creature","species_label":"Kea","name":""}
	if I.display_name(wild) != "Kea": fails += 1; lines.append("wild generic")
	var cat := {"id":4,"class":"wild_creature","species_label":"Cat","name":"Kosoth Shorastrimtar, Cat (Tame)","tame":true}
	if not I.display_name(cat).begins_with("Kosoth"): fails += 1; lines.append("tame named")
	# Group identification does not propagate by default.
	var grp: Array = I.identify_group([{"id":5},{"id":6}], false)
	if bool(grp[0].get("identified", false)): fails += 1; lines.append("group leak")
	var grp2: Array = I.identify_group([{"id":5},{"id":6}], true)
	if not bool(grp2[1].get("identified", false)): fails += 1; lines.append("group covered")
	# Dead/missing flips need reporter; omniscient refused.
	for ev in ["witnessed_death","corpse_discovery","unwitnessed_no_corpse","missing_return","ghost_manifestation"]:
		if not I.status_flip_allowed(ev): fails += 1; lines.append("reporter "+ev)
		if I.reporter_for(ev).size() != 6: fails += 1; lines.append("tuple "+ev)
	if I.status_flip_allowed("omniscient_update"): fails += 1; lines.append("omniscient allowed")
	# Duplicate unidentified rows distinct by stable ID.
	var dups := [{"id":7,"class":"invader","species_label":"Human","profession":"Axeman","corpse":true},
		{"id":8,"class":"invader","species_label":"Human","profession":"Axeman","corpse":true}]
	if I.display_name(dups[0]) != I.display_name(dups[1]) or int(dups[0].id) == int(dups[1].id):
		fails += 1; lines.append("duplicate distinct")
	var src: String = FileAccess.get_file_as_string("res://scripts/identification_channels.gd")
	for tok in ["true_identity_revealed", "hover_card", "omniscient_label"]:
		if src.contains(tok): fails += 1; lines.append("token "+tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: " + I.VRF) != 1: fails += 1; lines.append("register once")
	print("verify_prompt_17_9_gate %s fails=%d VERIFY-29.15-identification open" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
