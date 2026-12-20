extends SceneTree
## Prompt 12.77 gate. PASS PARTIAL naming
## VERIFY-56.18-12-77-capacity, 70.51.
const Owner = preload("res://scripts/combat_capacity.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token",
			"megabeast_arrival_token", "berserk_citizen_token",
			"citizen_death_token", "exhaustion_token",
			"pain_ko_token", "martial_trance_token",
			"night_attack_tokens", "undead_attack_token",
			"citizen_tantrum_token", "quota_filled_token",
			"combat_attack_bind", "combat_dodge_bind",
			"combat_chargedef_bind", "attack_bind",
			"charge_attack_bind", "military_bind",
			"create_squad_bind", "disband_squad_bind",
			"create_sub_squad_bind", "cancel_orders_bind",
			"equip_bind", "ammunition_bind", "squads_bind",
			"squads_kill_bind", "container_capacity_raw"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["squad_quota_evidenced",
			"equipment_slot_basis_evidenced",
			"leader_reserve_evidenced",
			"ammunition_reserve_evidenced",
			"reinforcement_reserve_evidenced",
			"engagement_contention_evidenced",
			"overflow_evidenced", "queueing_evidenced",
			"sharing_evidenced", "expansion_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 55 or c["reachable"] != 54 \
			or c["impossible"] != 1 \
			or c["hazards"] != 4:
		fails.append("census 55/54/1/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "engaging_target" \
						or f != "expansion_contraction":
					fails.append("impossible only engage expansion")
				continue
			for fld in ["capacity_holder",
					"capacity_basis", "quota_limit",
					"occupancy", "headroom",
					"allocation_reservation",
					"overflow_full", "queueing_waiting",
					"sharing_contention",
					"expansion_contraction",
					"capacity_recording",
					"computation_audit", "persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.51") < 0:
				fails.append("template cited")
	# Check legs per surface: under, at,
	# over, reserved, waitlisted,
	# expanded, contracted, no-capacity.
	for s in Owner.SURFACES:
		var un: Dictionary = Owner.evaluate(
			{"variant": "under", "surface": s,
			"occupancy": 3, "quota": 10,
			"reserved": 1})
		if un["state"] != "under_capacity" \
				or un["headroom"] != 6 \
				or not un["admitted"]:
			fails.append("under " + s)
		var at: Dictionary = Owner.evaluate(
			{"variant": "at", "surface": s,
			"occupancy": 9, "quota": 10,
			"reserved": 1})
		if at["state"] != "at_capacity" \
				or at["admitted"] \
				or not at["waitlisted"]:
			fails.append("at " + s)
		var ov: Dictionary = Owner.evaluate(
			{"variant": "over", "surface": s,
			"occupancy": 11, "quota": 10})
		if ov["state"] != "over_capacity" \
				or ov["admitted"]:
			fails.append("over " + s)
		var rv: Dictionary = Owner.evaluate(
			{"variant": "reserved", "surface": s,
			"occupancy": 9, "quota": 10,
			"reserved": 1})
		if rv["state"] != "reserved" \
				or rv["admitted"]:
			fails.append("reserved not available " + s)
		var rm: Dictionary = Owner.evaluate(
			{"variant": "reserved", "surface": s,
			"occupancy": 9, "quota": 10,
			"reserved": 1,
			"matches_reserve": true})
		if not rm["admitted"]:
			fails.append("reserved match admitted " + s)
		var wl: Dictionary = Owner.evaluate(
			{"variant": "waitlisted", "surface": s,
			"occupancy": 10, "quota": 10})
		if wl["state"] != "waitlisted" \
				or wl["admitted"]:
			fails.append("waitlisted distinct admitted " + s)
		var wa: Dictionary = Owner.evaluate(
			{"variant": "waitlisted", "surface": s,
			"occupancy": 8, "quota": 10})
		if not wa["admitted"] or wa["waitlisted"]:
			fails.append("waitlist headroom admits " + s)
		var ex: Dictionary = Owner.evaluate(
			{"variant": "expanded", "surface": s,
			"occupancy": 8, "quota": 12})
		if ex["state"] != "expanded" \
				or ex["merely_unfilled"]:
			fails.append("expanded distinct unfilled " + s)
		var ct: Dictionary = Owner.evaluate(
			{"variant": "contracted", "surface": s,
			"occupancy": 8, "quota": 6})
		if ct["state"] != "contracted" \
				or ct["emptied"] \
				or ct["evicted_silently"]:
			fails.append("contracted distinct emptied " + s)
		var nc: Dictionary = Owner.evaluate(
			{"variant": "no_capacity", "surface": s})
		if nc["state"] != "no_capacity" \
				or nc["quota"] != -1 \
				or nc["unlimited"] or nc["admitted"]:
			fails.append("no-capacity distinct zero/unlimited " + s)
		var uk: Dictionary = Owner.evaluate(
			{"variant": "unknown", "surface": s})
		if uk["state"] != "unknown" \
				or uk["unlimited"] or uk["admitted"]:
			fails.append("unknown never unlimited " + s)
	# Hazards as behaviour.
	var adm: Dictionary = Owner.evaluate(
		{"variant": "admit",
		"surface": "reinforcements_loot",
		"occupancy": 9, "quota": 10,
		"reserved": 1})
	if adm["admitted"] or not adm["waitlisted"] \
			or not adm["reserve_stands"]:
		fails.append("reinforcement past quota reserved leader")
	var adm2: Dictionary = Owner.evaluate(
		{"variant": "admit",
		"surface": "squads_formations",
		"occupancy": 8, "quota": 10,
		"reserved": 1})
	if not adm2["admitted"]:
		fails.append("reinforcement headroom admitted")
	var pk: Dictionary = Owner.evaluate(
		{"variant": "pickup",
		"surface": "quiver_ammunition",
		"occupancy": 9, "quota": 10,
		"reserved": 1})
	if pk["admitted"] or pk["displaced_reserved"] \
			or not pk["reserve_stands"]:
		fails.append("reserved ammunition displaced")
	var eg: Dictionary = Owner.evaluate(
		{"variant": "engage",
		"surface": "engaging_target",
		"occupancy": 4, "quota": 4})
	if eg["admitted"] or not eg["waitlisted"] \
			or not eg["queue_recorded"]:
		fails.append("engage queue record")
	var lp: Dictionary = Owner.evaluate(
		{"variant": "loot_pickup",
		"surface": "reinforcements_loot",
		"occupancy": 10, "quota": 10})
	if lp["admitted"] or lp["vanished"] \
			or lp["state"] != "loot_left_in_place":
		fails.append("loot vanishes full container")
	if Owner.evaluate({"variant": "under",
			"surface": "squads_formations",
			"occupancy": -1, "quota": 10})["ok"]:
		fails.append("negative refused")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		for st in ["under_capacity", "at_capacity",
				"over_capacity", "reserved",
				"waitlisted", "expanded",
				"contracted", "no_capacity",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st)
			if not p["preserved"] \
					or p["represented_as"] != st \
					or p["unknown_unlimited"]:
				fails.append("persist " + b + " " + st)
	if Owner.persist_boundary("bogus",
			"under_capacity")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save",
			"bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["reinforcement_past_quota_reserved_leader",
			"reserved_ammunition_displaced",
			"engage_no_queue_record",
			"loot_vanishes_container_full"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "quota_limit")["ok"]:
		fails.append("unknown surface")
	if Owner.row("squads_formations", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_77_gate PASS PARTIAL census 55 VERIFY-56.18-12-77-capacity")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
