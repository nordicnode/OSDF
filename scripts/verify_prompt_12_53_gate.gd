extends SceneTree
## Prompt 12.53 gate. PASS PARTIAL naming
## VERIFY-33.3-death-estate-succession.
const Owner = preload("res://scripts/death_estate.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["citizen_death_announcement",
			"pet_death_announcement",
			"ghost_attack_announcement",
			"citizen_missing_announcement",
			"pet_missing_announcement",
			"ghost_topple_announcement",
			"forbid_your_other_corpse_items_orders",
			"autoforbid_order", "slab_binds",
			"coffin_assign_free_burial_civ_pet_binds",
			"designate_claim_unclaim_binds",
			"engrave_bind",
			"position_succession_by_heir_position"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["possession_inheritance_surface_evidenced",
			"burial_goods_class_evidenced",
			"room_contents_estate_class_evidenced",
			"stored_personal_goods_estate_class_evidenced",
			"laid_to_rest_announcement_evidenced",
			"title_custody_dispute_surface_evidenced",
			"title_behaviour_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 35 or c["hazards"] != 3:
		fails.append("census 35/3")
	if c["impossible"] != 15:
		fails.append("impossible 15")
	var befores := {}
	for asset_class in Owner.CLASSES:
		for event in Owner.EVENTS:
			var r: Dictionary = Owner.row(
				asset_class, event)
			if not r["ok"]:
				fails.append("row ok " + asset_class
					+ " " + event)
				continue
			for f in ["owner_before", "owner_after",
					"possessor", "custodian",
					"claimants", "rights_bundle",
					"transfer_trigger",
					"dispute_state", "observable"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			befores[r["owner_before"]] = true
			for right in ["eat", "wear", "haul",
					"forbid", "sell", "destroy",
					"bury"]:
				if r["rights_bundle"].find(right) < 0:
					fails.append("right " + right
						+ " " + r["key"])
			if r["template"].find("20.22") < 0:
				fails.append("template cited")
			if r["impossible"] and \
					r["owner_after"].find(
					"absent estate class") < 0:
				fails.append("absent printed "
					+ r["key"])
			var res: Dictionary = Owner.resolve(
				asset_class, event)
			if res["successor_present"] \
					or res["custody_is_title"] \
					or res["claim_is_title"]:
				fails.append("successor/custody title")
			if res["instant_communal_confiscation"] \
					or res["estate_frozen_forever"] \
					or res["corpse_looting_lawful"]:
				fails.append("hazard fired " + r["key"])
			if res["two_owners_after_commit"]:
				fails.append("two owners")
	if befores.size() != 7:
		fails.append("no inherited owner rule")
	# Check legs: deaths corpse present,
	# missing and buried, worn, room and
	# pet assets, marked property.
	var worn: Dictionary = Owner.row(
		"worn_items", "death_corpse_present")
	if worn["owner_after"].find(
			"successor absent") < 0:
		fails.append("worn successor absent")
	if worn["owner_after"].find(
			"never instant communal confiscation") < 0:
		fails.append("worn no confiscation")
	if worn["transfer_trigger"].find(
			"claim/forbid state set at time of death") < 0:
		fails.append("claim forbid at death")
	var missing: Dictionary = Owner.row(
		"carried_items", "missing_presumed_dead")
	if missing["owner_after"].find(
			"missing is not death") < 0:
		fails.append("missing not death")
	var buried: Dictionary = Owner.row(
		"worn_items", "burial")
	if buried["owner_after"].find(
			"never title to possessions") < 0:
		fails.append("burial no title")
	var room: Dictionary = Owner.row(
		"room_contents", "death_corpse_present")
	if not room["impossible"]:
		fails.append("room absent class")
	var pet: Dictionary = Owner.row(
		"pets", "death_corpse_present")
	if pet["owner_after"].find(
			"does not pass to spouse") < 0:
		fails.append("pet no succession")
	if pet["possessor"].find(
			"living unit") < 0:
		fails.append("pet living unit")
	var equip: Dictionary = Owner.row(
		"assigned_equipment",
		"death_corpse_present")
	if equip["owner_after"].find(
			"reverts to the pool") < 0:
		fails.append("equipment reverts")
	var ghost: Dictionary = Owner.row(
		"worn_items", "ghost_laying")
	if ghost["owner_after"].find(
			"moves no title") < 0:
		fails.append("ghost laying no title")
	for h in ["instant_communal_confiscation_at_death",
			"estate_frozen_forever",
			"corpse_looting_as_lawful_hauling"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "burial")["ok"]:
		fails.append("unknown class")
	if Owner.row("worn_items", "bogus")["ok"]:
		fails.append("unknown event")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_53_gate PASS PARTIAL census 35 VERIFY-33.3-death-estate-succession")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
