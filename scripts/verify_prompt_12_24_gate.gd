extends SceneTree
## Prompt 12.24 gate PASS PARTIAL.
const Owner := preload("res://scripts/threat_lifecycle.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 30: fails.append("census")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or str(r["announce"]) == "" \
				or not str(r["hazards"]).contains("repaired-interim") \
				or not str(r["verify"]).contains("VRF-12.24"):
			fails.append("row " + str(r.get("family", "?")))
	if not Owner.GENUINE["megabeast_arrival_box_pause"] \
			or not Owner.GENUINE["ambush_family_rows_pause"] \
			or not Owner.GENUINE["titan_werebeast_separate_triggers"] \
			or Owner.GENUINE["titan_werebeast_arrival_token"] \
			or Owner.GENUINE["reinforcement_flight_lifted_departed_evidenced"]:
		fails.append("genuine pin")
	# no invented all-clear anywhere
	for f in Owner.FAMILIES:
		if not str(Owner.ANNOUNCE[f]["lifted"]).contains("silent"):
			fails.append("all-clear invented " + f)
	# discovery predicate
	if not Owner.discovery("thief_snatcher", "merchant")["reveals"]:
		fails.append("merchant reveals thief row")
	if Owner.discovery("ambush", "ambusher_death")["reveals"]:
		fails.append("death without announcement row")
	if Owner.discovery("siege", "bogus")["ok"]:
		fails.append("unknown observer")
	# predicate transitions: arrival true, reinforcement extends,
	# flight/departure/death clear, caged stuck true, ambush excluded
	var siege := [{"family": "siege", "exit": ""}]
	if not Owner.siege_active(siege)["active"]: fails.append("arrival")
	siege.append({"family": "siege", "exit": ""})
	if Owner.siege_active(siege)["count"] != 2:
		fails.append("reinforcement extends")
	siege[0]["exit"] = "fled_off_map"
	if not Owner.siege_active(siege)["active"]:
		fails.append("one fled, one remains")
	siege[1]["exit"] = "departed"
	if Owner.siege_active(siege)["active"]: fails.append("departed clears")
	if not Owner.siege_active([{"family": "siege", "exit": "caged"}])["active"]:
		fails.append("caged stuck ruling")
	if Owner.siege_active([{"family": "ambush", "exit": ""},
			{"family": "megabeast", "exit": ""}])["active"]:
		fails.append("ambush/megabeast exclusion ruling")
	if Owner.siege_active([{"family": "siege", "exit": "bogus"}])["ok"]:
		fails.append("unknown exit")
	if Owner.table_row("bogus", "arrival")["ok"]:
		fails.append("unknown family")
	if fails.is_empty():
		print("verify_prompt_12_24_gate PASS PARTIAL census 30")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
