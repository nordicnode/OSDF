extends SceneTree
## Prompt 12.51 gate. PASS PARTIAL naming
## VERIFY-33.1-threat-property-title.
const Owner = preload("res://scripts/threat_property.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["ambush_family_pause_recenter",
			"ambush_hero_box",
			"megabeast_arrival_box",
			"creature_steals_object_display",
			"undead_attack_box",
			"item_forbid_melt_dump_hide_binds",
			"orders_forbid_your_other_corpse_items",
			"cage_chain_assign_free_justice_binds",
			"trade_seize_bind",
			"designate_claim_unclaim_binds"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["siege_announcement_class_evidenced",
			"surrender_surface_evidenced",
			"capture_prisoner_surface_evidenced",
			"confiscation_surface_evidenced",
			"title_custody_dispute_surface_evidenced",
			"title_behaviour_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 42 or c["hazards"] != 3:
		fails.append("census 42/3")
	if c["impossible"] != 13:
		fails.append("impossible 13")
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
			for right in ["haul", "forbid", "equip",
					"melt", "sell", "destroy",
					"release"]:
				if r["rights_bundle"].find(right) < 0:
					fails.append("right " + right
						+ " " + r["key"])
			if r["template"].find("20.22") < 0:
				fails.append("template cited")
			if r["impossible"] and \
					r["owner_after"].find(
					"impossible") < 0:
				fails.append("impossible printed "
					+ r["key"])
			var res: Dictionary = Owner.resolve(
				asset_class, event)
			if res["title_moved"]:
				fails.append("title moved " + r["key"])
			if res["custody_is_title"] \
					or res["claim_is_title"]:
				fails.append("custody/claim title")
			if res["confiscation_on_sight"] \
					or res["prisoner_stripping"] \
					or res["laundered_by_edge"]:
				fails.append("hazard fired " + r["key"])
			if res["two_owners_after_commit"]:
				fails.append("two owners")
	if befores.size() != 6:
		fails.append("no inherited owner rule")
	# Check legs: marked property, prior
	# owner differs from possessor.
	var loot: Dictionary = Owner.row(
		"carried_loot", "departure_off_map")
	if loot["owner_before"].find(
			"original owner") < 0:
		fails.append("loot owner original")
	if loot["owner_after"].find(
			"never launders") < 0:
		fails.append("loot not laundered")
	var drop: Dictionary = Owner.row(
		"wielded_weapons", "drop_in_combat")
	if drop["owner_after"].find("unchanged") < 0:
		fails.append("drop no confiscation")
	var cap: Dictionary = Owner.row(
		"worn_equipment", "capture")
	if cap["transfer_trigger"].find(
			"stripping a prisoner is refused") < 0:
		fails.append("no prisoner stripping")
	if cap["custodian"].find("fortress") < 0:
		fails.append("capture custody fortress")
	var occ: Dictionary = Owner.row(
		"caged_chained_occupant", "capture")
	if occ["owner_after"].find(
			"no title over the person") < 0:
		fails.append("occupant no title")
	var rel: Dictionary = Owner.row(
		"caged_chained_occupant", "release")
	if rel["custodian"].find("none") < 0:
		fails.append("release ends custody")
	for asset_class in Owner.CLASSES:
		var s: Dictionary = Owner.row(
			asset_class, "surrender")
		if not s["impossible"]:
			fails.append("surrender impossible "
				+ asset_class)
	var death: Dictionary = Owner.row(
		"corpse_effects", "death_on_map")
	if death["impossible"]:
		fails.append("corpse death lawful")
	if death["observable"].find(
			"at-death your/other") < 0:
		fails.append("at-death orders surface")
	for h in ["confiscation_on_sight",
			"prisoner_stripping_without_transfer",
			"stolen_goods_laundered_by_map_edge"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "capture")["ok"]:
		fails.append("unknown class")
	if Owner.row("carried_loot", "bogus")["ok"]:
		fails.append("unknown event")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_51_gate PASS PARTIAL census 42 VERIFY-33.1-threat-property-title")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
