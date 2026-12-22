extends SceneTree
## Prompt 17.28 gate PARTIAL: citizen topology forms.
## 3 surfaces x 7 topology forms = 21 rows (21
## possible, 0 impossible), 8 variants, 4 barrier
## kinds, 4 merge triggers, 5 boundaries, burrow
## tile-set versus reachability, alert confinement,
## enclosed needs, component-wise orders, split/merge
## and persistence across save/load. Interim behind
## the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_topology.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 3 \
			or int(c["topology_forms"]) != 7 \
			or int(c["variants"]) != 8 \
			or int(c["barrier_kinds"]) != 4 \
			or int(c["barrier_states"]) != 3 \
			or int(c["merge_triggers"]) != 4 \
			or int(c["boundaries"]) != 5 \
			or int(c["rows"]) != 21 \
			or int(c["possible_rows"]) != 21 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.TOPOLOGY_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-51.23-17-28-topology"] \
					or str(r["template_cited"]) != "70.46" \
					or str(r["host_cited"]) != "17.26":
				fails += 1; lines.append("row " + surface)
	if not M.row("nope", "split_merge_events").is_empty():
		fails += 1; lines.append("bad row accepted")
	# Fort: hall -door- vault, hall-yard exterior,
	# sealed cell alone, singleton pit.
	var o = M.new()
	o.add_tile("hall", true)
	o.add_tile("vault", true)
	o.add_tile("yard", false)
	o.add_tile("cell", true)
	o.add_tile("cell2", true)
	o.add_tile("pit", true)
	o.add_barrier("vault_door", "door", "open")
	o.add_edge("hall", "vault", "vault_door")
	o.add_edge("hall", "yard")
	o.add_edge("cell", "cell2")
	o.add_citizen("miner", "hall")
	o.add_citizen("sealed", "cell")
	o.add_citizen("alone", "pit")
	o.add_citizen("lost", "", false)
	if str(o.citizen_variant("miner", "hall")["variant"]) \
			!= "connected" \
			or str(o.citizen_variant("sealed", "hall")["variant"]) \
				!= "enclosed_no_portal" \
			or str(o.citizen_variant("alone", "hall")["variant"]) \
				!= "isolated_singleton":
		fails += 1; lines.append("variants connected/enclosed/singleton")
	var lost: Dictionary = o.citizen_variant("lost", "hall")
	if str(lost["variant"]) != "unknown" \
			or bool(lost["reachable"]) \
			or bool(lost["silently_reachable"]):
		fails += 1; lines.append("unknown never reachable")
	# Burrow tile set distinct from reachability: job
	# in burrow set but sealed component cancels named;
	# job outside set refused; item outside refused.
	o.add_burrow("safe", ["hall", "vault"])
	o.assign_burrow("miner", "safe")
	o.assign_burrow("sealed", "safe")
	if str(o.burrow_job("miner", "vault", "hall")["standing"]) \
			!= "accepted_in_burrow_reachable":
		fails += 1; lines.append("burrow job accepted")
	var sealed_job: Dictionary = o.burrow_job("sealed", "hall")
	if str(sealed_job["standing"]) \
			!= "cancelled_could_not_find_path" \
			or not bool(sealed_job["job_in_burrow"]) \
			or bool(sealed_job["reachable"]):
		fails += 1; lines.append("tile set is not reachability %s" % str(sealed_job))
	if str(o.burrow_job("miner", "yard")["standing"]) \
			!= "refused_outside_burrow" \
			or str(o.burrow_job("miner", "vault", "yard")["standing"]) \
				!= "refused_outside_burrow":
		fails += 1; lines.append("outside burrow job/item refused")
	# Idle movement unrestricted by burrow, blocked by
	# disconnection.
	if not bool(o.idle_move("miner", "yard")["moved"]) \
			or bool(o.idle_move("sealed", "hall")["moved"]):
		fails += 1; lines.append("idle move rules")
	o.idle_move("miner", "hall")
	# Enclosed needs: supplies outside component unmet
	# and surfaced; interior thought basis named.
	var needs: Dictionary = o.evaluate_needs("sealed",
		{"food": "hall", "drink": "hall", "bed": "cell"})
	if (needs["unmet"] as Array).size() != 2 \
			or not bool(needs["met"]["bed"]) \
			or str(needs["thought_basis"]) != "interior" \
			or int(needs["unmet_count"]) != 1:
		fails += 1; lines.append("enclosed needs %s" % str(needs))
	var yard_needs: Dictionary = o.evaluate_needs("miner",
		{"food": "hall", "drink": "hall", "bed": "hall"})
	if str(yard_needs["enclosure"]) != "interior":
		fails += 1; lines.append("interior enclosure")
	# Component-wise order: sealed and unknown cancel,
	# never silently obey.
	var order: Dictionary = o.component_order("dig",
		"vault", ["miner", "sealed", "lost"])
	if (order["obeying"] as Array) != ["miner"] \
			or (order["cancelled_unreachable"] as Array).size() != 2 \
			or bool(order["silently_obeying"]):
		fails += 1; lines.append("component order %s" % str(order))
	# Split: locking the vault door strands a citizen
	# inside the vault; merge by door_opened re-admits.
	o.add_citizen("keeper", "vault")
	var split: Dictionary = o.set_barrier_state(
		"vault_door", "locked", "", "hall")
	if str(split["standing"]) != "split_event" \
			or not (split["stranded"] as Array).has("keeper") \
			or str(o.citizen_variant("keeper", "hall")["variant"]) \
				!= "disconnected":
		fails += 1; lines.append("split strands %s" % str(split))
	var blocked: Dictionary = o.component_order("haul",
		"hall", ["keeper"])
	if (blocked["obeying"] as Array).size() != 0:
		fails += 1; lines.append("sealed obeys unreachable order")
	var merge: Dictionary = o.set_barrier_state(
		"vault_door", "open", "door_opened", "hall")
	if str(merge["standing"]) != "merge_event" \
			or not (merge["readmitted"] as Array).has("keeper") \
			or str(o.citizen_variant("keeper", "hall")["variant"]) \
				!= "connected" \
			or o.events.size() != 2:
		fails += 1; lines.append("merge readmits %s" % str(merge))
	# Civilian alert: outside citizen retreats and task
	# cancels, sealed citizen stranded named, no leaving
	# for food or drink.
	o.add_citizen("farmer", "yard")
	o.citizens["farmer"]["task"] = "plant"
	var alert: Dictionary = o.set_civilian_alert("safe")
	if not (alert["retreated"] as Array).has("farmer") \
			or not (alert["stranded"] as Array).has("sealed") \
			or not (alert["tasks_cancelled"] as Array).has("farmer") \
			or bool(alert["leaves_for_food_or_drink"]):
		fails += 1; lines.append("alert %s" % str(alert))
	var alert_needs: Dictionary = o.evaluate_needs("miner",
		{"food": "yard", "drink": "hall", "bed": "hall"})
	if bool(alert_needs["met"]["food"]):
		fails += 1; lines.append("alert food outside fetched")
	o.set_civilian_alert("")
	# Directed one-way edge: down reachable, up not.
	var d = M.new()
	d.add_tile("top", true)
	d.add_tile("bottom", true)
	d.add_edge("top", "bottom", "", true)
	if not d.reachable_tiles("top", "bottom") \
			or d.reachable_tiles("bottom", "top"):
		fails += 1; lines.append("directed edge")
	# Boundaries preserve variant; bad boundary refused.
	for boundary in M.BOUNDARIES:
		var crossed: Dictionary = o.cross_boundary(
			"sealed", boundary, "hall")
		if str(crossed["standing"]) \
				!= "topology_preserved" \
				or str(crossed["variant"]) \
					!= "enclosed_no_portal" \
				or bool(crossed["ungranted_outcomes_invented"]):
			fails += 1; lines.append("boundary " + boundary)
	if str(o.cross_boundary("sealed", "nowhere")["standing"]) \
			!= "refused_boundary":
		fails += 1; lines.append("bad boundary accepted")
	# Save/load preserves citizens, barriers, events.
	var restored = M.new()
	restored.load_state(o.save_state())
	if str(restored.citizen_variant("sealed", "hall")["variant"]) \
			!= "enclosed_no_portal" \
			or restored.events.size() != o.events.size() \
			or restored.surfaced.size() != o.surfaced.size() \
			or str(restored.barriers["vault_door"]["state"]) != "open":
		fails += 1; lines.append("save/load topology")
	var legs: Array = M.fixture_legs()
	if legs.size() != 8:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) \
					!= "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 6:
			fails += 1
			lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/citizen_topology.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("do not restrict citizen movements") \
			or not src.contains("will not leave the burrow"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.27 owner validates.
	var neighbour = load("res://scripts/citizen_selection.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.27 validate")
	# Register: exactly 1 open row (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-51.23-17-28-topology") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-51.23-17-28-topology"))
	if fails == 0:
		print("Prompt 17.28 gate PASS PARTIAL fails=0 rows=21 possible=21 impossible=0 tile_set_vs_reachability=1 alert_retreat_stranded=1 enclosed_needs=1 component_orders=1 split_merge_readmit=1 unknown_never_reachable=1")
	else:
		print("Prompt 17.28 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
