extends SceneTree
## Prompt 12.52 gate. PASS PARTIAL naming
## VERIFY-33.2-mood-property-title.
const Owner = preload("res://scripts/mood_property.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["strange_mood_pause_recenter",
			"made_named_artifact_box",
			"mood_building_claimed_pause_recenter",
			"artifact_begun_pause_recenter",
			"berserk_citizen_pause_recenter",
			"artifacts_toggle_yes",
			"item_forbid_melt_dump_hide_binds",
			"display_furniture_binds",
			"civ_artifacts_bind",
			"trade_seize_bind",
			"designate_claim_unclaim_binds"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["mood_failure_announcement_class_evidenced",
			"leftover_return_surface_evidenced",
			"artifact_owner_surface_evidenced",
			"artifact_sell_wear_display_destroy_right_evidenced",
			"title_custody_dispute_surface_evidenced",
			"title_behaviour_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 35 or c["hazards"] != 3:
		fails.append("census 35/3")
	if c["impossible"] != 17:
		fails.append("impossible 17")
	if c["refused"] != 8:
		fails.append("refused 8")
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
			for right in ["wear", "haul",
					"display", "forbid", "sell",
					"destroy", "retain"]:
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
			if r["refused"] and \
					r["owner_after"].find(
					"refused before gathering") < 0:
				fails.append("refused printed "
					+ r["key"])
			var res: Dictionary = Owner.resolve(
				asset_class, event)
			if res["custody_is_title"] \
					or res["claim_is_title"]:
				fails.append("custody/claim title")
			if res["personal_foreign_consumed"] \
					or res["leftover_retained_by_mood_dwarf"] \
					or res["artifact_saleable_without_row"]:
				fails.append("hazard fired " + r["key"])
			if not res["artifact_rights_unpinned"]:
				fails.append("artifact rights pinned")
			if res["two_owners_after_commit"]:
				fails.append("two owners")
	if befores.size() != 7:
		fails.append("no inherited owner rule")
	# Check legs: marked communal, personal
	# and foreign inputs, prior owner differs
	# from possessor; success, failure and
	# interruption share the leftover row.
	var gathered: Dictionary = Owner.row(
		"communal_input", "gathered_to_workshop")
	if gathered["owner_after"].find(
			"never title") < 0:
		fails.append("gathering custody only")
	if gathered["custodian"].find(
			"claimed workshop") < 0:
		fails.append("gathering custody workshop")
	var consumed: Dictionary = Owner.row(
		"communal_input", "consumed_in_artifact")
	if consumed["owner_after"].find(
			"never passes to the mood dwarf") < 0:
		fails.append("consumed no dwarf title")
	for asset_class in ["personal_input",
			"foreign_input", "forbidden_input",
			"artifact_input"]:
		var ref: Dictionary = Owner.row(
			asset_class, "gathered_to_workshop")
		if not ref["refused"]:
			fails.append("refused gather "
				+ asset_class)
		if ref["possessor"].find(
				"never the mood dwarf") < 0:
			fails.append("refused possessor "
				+ asset_class)
		var refc: Dictionary = Owner.row(
			asset_class, "consumed_in_artifact")
		if not refc["refused"]:
			fails.append("refused consume "
				+ asset_class)
	var leftover: Dictionary = Owner.row(
		"gathered_leftover", "leftover_returned")
	if leftover["owner_after"].find(
			"prior owner") < 0:
		fails.append("leftover prior owner")
	if leftover["owner_after"].find(
			"never to the mood dwarf") < 0:
		fails.append("leftover not retained")
	if leftover["transfer_trigger"].find(
			"success, failure or interruption") < 0:
		fails.append("leftover all exits")
	var created: Dictionary = Owner.row(
		"resulting_artifact", "artifact_created")
	if created["owner_after"].find(
			"fortress pool") < 0:
		fails.append("artifact fortress owner")
	if created["owner_after"].find(
			"no personal title") < 0:
		fails.append("artifact creator claimant only")
	var disp: Dictionary = Owner.row(
		"resulting_artifact", "artifact_disposition")
	for right in ["wear unpinned",
			"display unpinned", "sell unpinned",
			"destroy unpinned"]:
		if disp["rights_bundle"].find(right) < 0:
			fails.append("unpinned " + right)
	if disp["rights_bundle"].find(
			"neither granted nor refused") < 0:
		fails.append("unpinned neither")
	if disp["observable"].find(
			"display-furniture") < 0:
		fails.append("display surface")
	for h in ["mood_silently_consuming_personal_foreign_inputs",
			"leftovers_retained_by_mood_dwarf",
			"freely_saleable_artifact_no_ownership_row"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "gathered_to_workshop")["ok"]:
		fails.append("unknown class")
	if Owner.row("communal_input", "bogus")["ok"]:
		fails.append("unknown event")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_52_gate PASS PARTIAL census 35 VERIFY-33.2-mood-property-title")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
