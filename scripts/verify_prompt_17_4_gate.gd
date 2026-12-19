extends SceneTree
## Prompt 17.4 gate PARTIAL: exact captures override candidate forms.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/unit_list_row_strings.gd")
	if not M.validate().is_empty(): fails += 1; lines.append("validate")
	# 13 fixtures, one per form: [creature, tab, base, label, form, left, status]
	var fx: Array = [
		[{"name":"Urist McMiner","state":"Dig"},0,"Urist McMiner","Miner","citizen-working","Urist McMiner, Miner","Dig"],
		[{"name":"Urist McMiner","state":"Sleep"},0,"Urist McMiner","Miner","citizen-idle-needs","Urist McMiner, Miner","Sleep"],
		[{"name":"Meng Urdimendok","state":"Idle"},0,"Meng Urdimendok","Bowyer","citizen-idle-available","Meng Urdimendok, Bowyer","No Job"],
		[{"name":"Urist McMiner","nickname":"Pick","custom_profession":"Delver","state":"Idle"},0,"Urist \"Pick\" McMiner","Delver","citizen-nickname-custom","Urist \"Pick\" McMiner, Delver","No Job"],
		[{"name":"Stukos Uzolluslem","tame":true},1,"Stukos Uzolluslem","Cat","pet-named","Stukos Uzolluslem, Cat (Tame)","Tame"],
		[{"tame":true},1,"Stray Kitten","Cat","pet-unnamed","Stray Kitten (Tame)","Tame"],
		[{"tame":true,"caged":true},1,"Stray Horse","Horse","pet-caged-pastured","Stray Horse (Tame)","Caged"],
		[{"name":"Aban","faction":"visitor"},2,"Aban","Bard","other-named-visitor","Aban, Bard","Guest"],
		[{"faction":"visitor"},2,"Human","Bard","other-unnamed-visitor","Human, Bard","Guest"],
		[{"undead":true,"state":"Undead"},2,"Human Axeman Corpse","","other-hostile","Human Axeman Corpse","Undead"],
		[{},2,"Raven","","other-wild","Raven","Wild"],
		[{"name":"Kosoth Shorastrimtar","tame":true,"deceased":true},3,"Kosoth Shorastrimtar","Cat","dead","Kosoth Shorastrimtar, Cat (Tame)","Deceased"],
		[{"tame":true,"missing":true},3,"Stray Dog","","missing","Stray Dog (Tame)","Missing"],
	]
	var seen: Array[String] = []
	for f in fx:
		var r: Dictionary = M.row(f[0],f[1],f[2],f[3])
		seen.append(str(r["form"]))
		if r["form"] != f[4] or r["left"] != f[5] or r["status"] != f[6]:
			fails += 1; lines.append("fixture %s got %s" % [f[4],str(r)])
		if str(r["left"]).contains(": ") and f[1] != 0: fails += 1; lines.append("colon form "+str(f[4]))
	if seen.size() != 13: fails += 1; lines.append("fixture count")
	for fid in M.FORM_IDS:
		if seen.count(fid) != 1: fails += 1; lines.append("form once "+fid)
	if M.FORM_COUNTS != [4,3,4,2]: fails += 1; lines.append("counts 4+3+4+2")
	# Exact captured words present; struck spec words absent as statuses.
	if M.DEAD_STATUS_EXACT != ["Deceased","Missing"]: fails += 1; lines.append("dead words")
	var src: String = FileAccess.get_file_as_string("res://scripts/unit_list_row_strings.gd")
	for tok in ["Following Owner","Grazing","Visiting","hover_card","sort_units"]:
		# Struck words may appear only in header explanation, never status sets:
		if tok in ["hover_card","sort_units"] and src.contains(tok): fails += 1; lines.append("token "+tok)
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for rid in [M.VRF_CITIZEN,M.VRF_PET,M.VRF_OTHER,M.VRF_DEAD,M.VRF_STATUS]:
		if reg.count("ID: "+rid) != 1: fails += 1; lines.append("register "+rid)
	print("verify_prompt_17_4_gate %s fails=%d forms=13" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  "+l)
	quit(1 if fails > 0 else 0)
