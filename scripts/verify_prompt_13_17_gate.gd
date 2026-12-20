extends SceneTree
## Prompt 13.17 gate PASS PARTIAL VERIFY-114-01-F18-13-17-property-crime
const Owner = preload("res://scripts/report_property_crime.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["report_accusation_right_evidenced", "owner_naming_ceiling_evidenced", "property_zoom_entitlement_evidenced", "ownership_tuple_evidenced", "receiving_stolen_goods_class_evidenced", "unlawful_use_class_evidenced", "unlawful_destruction_class_evidenced", "lawful_seizure_class_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["token_count_339", "four_crime_witness_types_box_p_r", "owner_pets_only", "theft_vandalism_trespassing_ethics_only", "justice_screen_convict_interrogate", "reports_bind"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	# Census: 4 classic types x 5 events, full row, title never moves.
	var n := 0
	for t in Owner.CLASSIC_TYPES:
		for e in Owner.EVENTS:
			var r: Dictionary = Owner.row(t, e)
			n += 1
			if not r["ok"] or not r["classic"]: fails.append("row " + t + " " + e)
			for f in ["owner_before", "owner_after", "transfer_trigger", "dispute", "resolution", "form", "zoom"]:
				if not r.has(f) or String(r[f]) == "": fails.append("tuple " + t + " " + e + " " + f)
			if r["title_moves"]: fails.append("title moves " + t + " " + e)
	if n != 20 or Owner.census()["rows"] != 20 or Owner.census()["actors"] != 7: fails.append("census")
	# Non-classic classes refused as classic; unknown refused.
	for t in Owner.NON_CLASSIC:
		if Owner.row(t, "discovery")["ok"] or Owner.assess({"type": t})["ok"]: fails.append("non-classic refused " + t)
	if Owner.row("CRIME_WITNESS_STOLEN", "sentencing")["ok"]: fails.append("unknown event refused")
	if Owner.row("THEFT_REPORT", "discovery")["ok"]: fails.append("unknown type refused")
	# Rights bundle: each right separate, none granted in reports,
	# conviction never in reports for any actor.
	for a in Owner.RIGHTS:
		var r: Dictionary = Owner.rights(a)
		for f in ["accuse", "zoom", "name_owner", "name_possessor", "act"]:
			if not r.has(f) or r[f]: fails.append("right refused " + a + " " + f)
		if r["convict_in_reports"]: fails.append("no report conviction " + a)
	if Owner.rights("judge")["ok"]: fails.append("unknown actor refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	# Hazards: lawful transfer never accused, custody never theft,
	# unlearned owner never named, contested never fortress property.
	var base := {"type": "CRIME_WITNESS_STOLEN", "owner_learned": true, "owner_name": "Urist", "possessor_name": "Hauler"}
	var a1: Dictionary = Owner.assess(base)
	if not a1["accusation_allowed"] or String(a1["owner_shown"]) != "Urist": fails.append("witnessed stolen assess")
	var c2: Dictionary = base.duplicate(); c2["lawful_transfer"] = true
	if Owner.assess(c2)["accusation_allowed"]: fails.append("lawful transfer not accused")
	var c3: Dictionary = base.duplicate(); c3["custody_only"] = true
	if Owner.assess(c3)["accusation_allowed"]: fails.append("custody not theft")
	var c4: Dictionary = base.duplicate(); c4["owner_learned"] = false
	if String(Owner.assess(c4)["owner_shown"]) == "Urist": fails.append("unlearned owner not named")
	var c5: Dictionary = base.duplicate(); c5["contested"] = true
	if String(Owner.assess(c5)["property_form"]) != "contested property interim": fails.append("contested form")
	if a1["title_moves"] or a1["convict_in_reports"]: fails.append("no title move / report conviction")
	if fails.is_empty(): print("verify_prompt_13_17_gate PASS PARTIAL census rows 20 actors 7 VERIFY-114-01-F18-13-17-property-crime"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
