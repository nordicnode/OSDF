extends SceneTree
## Prompt 12.42 gate. PASS PARTIAL naming
## VERIFY-30.2-cascade-residue while open.
const Owner = preload("res://scripts/cascade_residue.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	if g["wood_ignite_point"] != 10508: fails.append("wood ignite")
	if g["wood_melting_point"] != -1: fails.append("wood melt none")
	if g["stone_melting_point"] != 11500: fails.append("stone melt")
	if g["stone_liquid_name"] != "magma": fails.append("stone liquid")
	if g["metal_melting_point"] != 12768: fails.append("metal melt")
	if g["metal_liquid_name"] != "molten metal": fails.append("metal liquid")
	if g["residue_outcome_evidenced"]: fails.append("residue unevidenced")
	var rows: Array = Owner.census()
	if rows.size() != 9: fails.append("census 9 got %d" % rows.size())
	var residues := {}
	for r in rows:
		if not r["ok"]: fails.append("row ok")
		for f in ["input", "transformation", "substitution",
				"retained", "byproduct", "provenance",
				"announcement", "cleanup", "faithful"]:
			if String(r[f]).is_empty():
				fails.append("tuple " + f)
		if r["cleanup"].find("interim") < 0:
			fails.append("cleanup interim labelled")
		residues[r["cascade"] + ":" + r["material"]] = r["transformation"]
	# Material classes whose rows differ never identical.
	if residues["fire:wood"] == residues["fire:stone"]:
		fails.append("fire wood vs stone distinct")
	if residues["fire:stone"] == residues["fire:metal"]:
		fails.append("fire stone vs metal distinct")
	if residues["drowning:corpse"] == residues["drowning:equipped_gear"]:
		fails.append("drowning distinct")
	# Check legs: fire wood/metal/stone, collapse goods,
	# drowning gear.
	for pair in [["fire", "wood"], ["fire", "metal"],
			["fire", "stone"], ["collapse", "stored_goods"],
			["drowning", "equipped_gear"]]:
		var r: Dictionary = Owner.row(pair[0], pair[1])
		if not r["ok"]: fails.append("check leg " + pair[0])
	# Negative: no ash cleanup as production, no molten
	# cleanup job, corpse never production.
	if Owner.row("fire", "wood")["cleanup"].find("not production") < 0:
		fails.append("ash not production")
	if Owner.row("fire", "metal")["cleanup"].find("no cleanup") < 0:
		fails.append("molten no cleanup")
	if Owner.row("drowning", "corpse")["cleanup"].find("never production") < 0:
		fails.append("corpse never production")
	# Refusals.
	if Owner.row("quake", "wood")["ok"]: fails.append("unknown cascade")
	if Owner.row("fire", "plasma")["ok"]: fails.append("unknown material")
	if Owner.row("drowning", "stone")["ok"]: fails.append("unruled combo")
	if fails.is_empty():
		print("verify_prompt_12_42_gate PASS PARTIAL census 9 VERIFY-30.2-cascade-residue")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
