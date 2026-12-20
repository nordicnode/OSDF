extends SceneTree
## Prompt 12.49 gate. PASS PARTIAL naming
## VERIFY-32.3-ghost-terminals while open.
const Owner = preload("res://scripts/ghost_state_machine.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["ghost_attack_ucr",
			"building_toppled_by_ghost_display",
			"no_appearance_token",
			"no_laid_to_rest_token",
			"slab_binds", "coffin_binds",
			"coffin_free_bind",
			"required_tomb_noble_room"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["memorial_list_evidenced",
			"exhume_action_evidenced",
			"creation_trigger_evidenced",
			"terminal_remedy_evidenced",
			"resurrection_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["creation"] != 8 or c["remedies"] != 3 \
			or c["destruction"] != 5:
		fails.append("census 8/3/5")
	var verdicts := {}
	for k in Owner.CREATION.keys():
		var r: Dictionary = Owner.creation_row(k)
		if not r["ok"]: fails.append("creation ok " + k)
		for f in ["entity_state", "trigger",
				"ghost_state", "evaluator",
				"observable"]:
			if String(r[f]).is_empty():
				fails.append("tuple " + f)
		verdicts[r["ghost_state"]] = true
	if verdicts.size() < 6:
		fails.append("no inherited creation rule")
	for k in Owner.REMEDIES.keys():
		var r: Dictionary = Owner.remedy_row(k)
		for f in ["terminal_fate", "cleanup",
				"cleanup_owner", "observable"]:
			if String(r[f]).is_empty():
				fails.append("remedy tuple " + f)
	if Owner.remedy_row("burial")["cleanup"].find(
			"no memorial list evidenced") < 0:
		fails.append("no memorial list cleanup")
	if Owner.remedy_row("slab_engraving")[
			"terminal_fate"].find("not terminal") < 0:
		fails.append("engraving not terminal")
	for k in Owner.DESTRUCTION.keys():
		var r: Dictionary = Owner.destruction_row(k)
		for f in ["verdict", "id_verdict",
				"observable"]:
			if String(r[f]).is_empty():
				fails.append("destruction tuple " + f)
		if r["id_verdict"].find("20.21") < 0:
			fails.append("id verdict cited " + k)
	if Owner.destruction_row("tomb_deconstructed")[
			"verdict"].find("nothing happens") < 0:
		fails.append("tomb no remedy")
	# Check legs: seeded deaths per corpse
	# and slab state, remedies applied, then
	# each remedy destroyed in turn; count
	# never exceeds one, identity same.
	var legs := [
		["no_ghost", "death_unburied", "active"],
		["no_ghost", "death_buried", "laid_to_rest"],
		["no_ghost", "death_corpse_destroyed", "active"],
		["no_ghost", "death_corpse_missing", "active"],
		["active", "slab_engraved", "active"],
		["active", "slab_placed", "laid_to_rest"],
		["active", "burial", "laid_to_rest"],
		["laid_to_rest", "slab_destroyed", "active"],
		["laid_to_rest", "coffin_deconstructed", "active"],
		["laid_to_rest", "coffin_freed", "active"],
		["laid_to_rest", "corpse_butchered", "active"],
		["laid_to_rest", "tomb_deconstructed", "laid_to_rest"],
		["active", "corpse_butchered", "active"],
		["active", "tomb_deconstructed", "active"],
	]
	for leg in legs:
		var t: Dictionary = Owner.transition(
			leg[0], leg[1])
		if not t["ok"] or t["to"] != leg[2]:
			fails.append("leg " + leg[0] + " " + leg[1])
		if t["ghost_count"] > 1:
			fails.append("count at most one")
		if not t["same_identity"]:
			fails.append("same identity")
	# Repeated remedy destruction never
	# grows ghost count beyond one.
	var state := "active"
	for i in 5:
		state = Owner.transition(state,
			"slab_placed")["to"]
		var t: Dictionary = Owner.transition(state,
			"slab_destroyed")
		state = t["to"]
		if t["ghost_count"] != 1:
			fails.append("resurrection count one")
	if state != "active":
		fails.append("resurrected active")
	for h in ["remedy_destruction_resurrects",
			"multiple_ghosts_one_dead",
			"ghost_no_possible_remedy"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.creation_row("bogus")["ok"]:
		fails.append("unknown creation")
	if Owner.remedy_row("bogus")["ok"]:
		fails.append("unknown remedy")
	if Owner.destruction_row("bogus")["ok"]:
		fails.append("unknown destruction")
	if Owner.transition("bogus", "burial")["ok"]:
		fails.append("unknown state")
	if Owner.transition("active", "bogus")["ok"]:
		fails.append("unknown act")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_49_gate PASS PARTIAL census 16 VERIFY-32.3-ghost-terminals")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
