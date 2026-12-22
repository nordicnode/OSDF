extends SceneTree
## Prompt 17.29 gate PARTIAL: citizen authority
## forms. 3 surfaces x 7 authority forms = 21 rows
## (21 possible, 0 impossible), 8 variants, 5
## sources, 6 scopes, 3 transfer triggers, 5
## boundaries, grant/delegation/revocation/expiry,
## contested control, refusal and need override,
## forbidden toggles, manager office validation,
## squad transfer, commander-death transfer and
## persistence across save/load. Interim behind the
## 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_authority.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 3 \
			or int(c["authority_forms"]) != 7 \
			or int(c["variants"]) != 8 \
			or int(c["sources"]) != 5 \
			or int(c["holder_kinds"]) != 4 \
			or int(c["scopes"]) != 6 \
			or int(c["transfer_triggers"]) != 3 \
			or int(c["boundaries"]) != 5 \
			or int(c["rows"]) != 21 \
			or int(c["possible_rows"]) != 21 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.AUTHORITY_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-52.23-17-29-authority"] \
					or str(r["template_cited"]) != "70.47" \
					or str(r["host_cited"]) != "17.28":
				fails += 1; lines.append("row " + surface)
	if not M.row("nope", "contested_control").is_empty():
		fails += 1; lines.append("bad row accepted")
	var o = M.new()
	o.add_citizen("miner", ["mining"])
	o.add_citizen("farmer", ["farming"])
	o.add_citizen("captain_dwarf", [])
	o.add_citizen("manager_dwarf", [])
	# No-authority actor never obeyed; unknown holder
	# never authorised.
	var stranger: Dictionary = o.command("stranger",
		"miner", "dig", "mining")
	if str(stranger["standing"]) != "refused_no_authority" \
			or bool(stranger["obeyed"]):
		fails += 1; lines.append("stranger obeyed %s" % str(stranger))
	if str(o.grant("bad", "player", "unknown",
			"office_holder", "office",
			"citizen_command")["standing"]) != "refused_grant":
		fails += 1; lines.append("unknown holder granted")
	# Player command obeyed; unassigned labour
	# completely refused, distinct from no_authority.
	if not bool(o.command("player", "miner", "dig",
			"mining")["obeyed"]):
		fails += 1; lines.append("player command refused")
	var refused: Dictionary = o.command("player",
		"farmer", "dig", "mining")
	if str(refused["standing"]) != "refused_unassigned_labour" \
			or str(refused["variant"]) != "refused":
		fails += 1; lines.append("unassigned labour %s" % str(refused))
	# Grant office holder labour authority; delegation
	# only from covering holder, granted/delegated
	# distinct; delegation by stranger refused.
	var g: Dictionary = o.grant("mgr_labour", "player",
		"manager_dwarf", "office_holder", "office",
		"labour_assignment")
	if str(g["variant"]) != "granted":
		fails += 1; lines.append("grant %s" % str(g))
	var d: Dictionary = o.grant("deputy_labour",
		"manager_dwarf", "captain_dwarf",
		"office_holder", "delegation",
		"labour_assignment", "", 10)
	if str(d["variant"]) != "delegated" \
			or str(o.authorities["deputy_labour"]["source"]) \
				!= "delegation":
		fails += 1; lines.append("delegation %s" % str(d))
	if str(o.grant("bad_delegation", "stranger",
			"farmer", "office_holder", "delegation",
			"labour_assignment")["variant"]) != "no_authority":
		fails += 1; lines.append("stranger delegated")
	# Labour set by granted holder; exclusive tool
	# labour disables the rival; revoking labour
	# mid-task cancels named.
	if str(o.set_labour("manager_dwarf", "farmer",
			"mining", true)["standing"]) != "labour_enabled":
		fails += 1; lines.append("office labour grant")
	o.set_labour("player", "farmer", "wood_cutting", true)
	if (o.citizens["farmer"]["labours"] as Array).has("mining"):
		fails += 1; lines.append("exclusive labour kept both")
	o.command("player", "farmer", "fell", "wood_cutting")
	var labour_off: Dictionary = o.set_labour("player",
		"farmer", "wood_cutting", false)
	if not bool(labour_off["task_cancelled"]) \
			or str(o.citizens["farmer"]["task"]) != "":
		fails += 1; lines.append("labour revoke cancels %s" % str(labour_off))
	if str(o.set_labour("stranger", "miner",
			"farming", true)["variant"]) != "no_authority":
		fails += 1; lines.append("stranger set labour")
	# Contested control: captain granted command, but
	# miner already under player order; second
	# commander contests, neither silently replaces;
	# only player resolves.
	o.grant("captain_cmd", "player", "captain_dwarf",
		"squad_captain", "office", "citizen_command")
	var contest: Dictionary = o.command("captain_dwarf",
		"miner", "station")
	if str(contest["standing"]) != "contested_control" \
			or str(contest["variant"]) != "contested" \
			or str(o.citizens["miner"]["task"]) != "dig":
		fails += 1; lines.append("contest %s" % str(contest))
	if str(o.resolve_contest("captain_dwarf", "miner",
			"captain_dwarf", "station")["variant"]) \
			!= "no_authority":
		fails += 1; lines.append("non-player resolved contest")
	var resolved: Dictionary = o.resolve_contest("player",
		"miner", "captain_dwarf", "station")
	if str(resolved["standing"]) != "contest_resolved" \
			or str(resolved["loser"]) != "player" \
			or str(o.citizens["miner"]["task"]) != "station":
		fails += 1; lines.append("resolve %s" % str(resolved))
	# Urgent simulation need overrides player job,
	# abandonment surfaced, never silent; player
	# cannot command needs, simulation cannot command
	# jobs.
	o.set_urgent_need("farmer", "drink")
	o.citizens["farmer"]["task"] = "plant"
	o.citizens["farmer"]["task_holder"] = "player"
	var overridden: Dictionary = o.command("player",
		"farmer", "plant", "farming")
	if str(overridden["variant"]) != "overridden" \
			or str(overridden["abandoned_task"]) != "plant" \
			or bool(overridden["silently_overridden"]):
		fails += 1; lines.append("need override %s" % str(overridden))
	if str(o.command("player", "farmer", "drink")["variant"]) \
			!= "no_authority" \
			or str(o.command("simulation_need", "farmer",
				"plant")["variant"]) != "no_authority":
		fails += 1; lines.append("player/simulation boundary")
	o.set_urgent_need("farmer", "")
	o.citizens["farmer"]["task"] = ""
	o.citizens["farmer"]["task_holder"] = ""
	# Burrow/alert binding: player binds and cancels
	# job named, stranger refused, expiry releases.
	o.command("player", "farmer", "plant", "farming")
	var bound: Dictionary = o.bind_burrow("player",
		"farmer", "safe", 5)
	if str(bound["task_cancelled"]) != "plant" \
			or str(o.bind_burrow("stranger", "miner",
				"safe")["variant"]) != "no_authority":
		fails += 1; lines.append("binding %s" % str(bound))
	# Forbidden toggle: forbidden never handled,
	# hauled forbidden dropped, reclaim restores.
	o.set_forbidden("player", "gem", false)
	if not bool(o.use_item("miner", "gem")["handled"]):
		fails += 1; lines.append("reclaimed item refused")
	var forb: Dictionary = o.set_forbidden("player",
		"gem", true)
	if not (forb["dropped_by"] as Array).has("miner") \
			or bool(o.use_item("miner", "gem")["handled"]) \
			or str(o.set_forbidden("stranger", "gem",
				false)["variant"]) != "no_authority":
		fails += 1; lines.append("forbidden %s" % str(forb))
	# Manager office validation: 20+ needs office,
	# incapacitated never validates.
	if bool(o.validate_work_order("manager_dwarf", 20,
			false, false)["validated"]) \
			or not bool(o.validate_work_order(
				"manager_dwarf", 20, true, false)["validated"]) \
			or bool(o.validate_work_order("manager_dwarf",
				7, true, true)["validated"]):
		fails += 1; lines.append("manager validation")
	# Squad transfer removes from previous squad.
	o.assign_squad("player", "miner", "alpha")
	var squad: Dictionary = o.assign_squad("player",
		"miner", "beta")
	if str(squad["removed_from"]) != "alpha" \
			or str(o.citizens["miner"]["squad"]) != "beta":
		fails += 1; lines.append("squad transfer %s" % str(squad))
	# Revocation only by grantor/player, mid-act task
	# cancelled named, revoked distinct from expired.
	if str(o.revoke("captain_cmd", "stranger")["variant"]) \
			!= "no_authority":
		fails += 1; lines.append("stranger revoked")
	var revoked: Dictionary = o.revoke("captain_cmd",
		"player")
	if str(revoked["variant"]) != "revoked" \
			or not (revoked["tasks_cancelled"] as Array) \
				.has("miner") \
			or not bool(revoked["labour_retained"]):
		fails += 1; lines.append("revoke %s" % str(revoked))
	# Expiry distinct from revoked; binding released.
	var advanced: Dictionary = o.advance_tick(10)
	if not (advanced["expired"] as Array).has("deputy_labour") \
			or str(o.authorities["deputy_labour"]["state"]) \
				!= "expired" \
			or not (advanced["bindings_released"] as Array) \
				.has("farmer"):
		fails += 1; lines.append("expiry %s" % str(advanced))
	# Transfer on appointment preserves scope/duration;
	# commander death with successor transfers, without
	# successor lapses to no_authority, labour retained.
	o.grant("cmd_a", "player", "captain_dwarf",
		"squad_captain", "office", "squad_orders",
		"", 100)
	var moved: Dictionary = o.transfer("cmd_a",
		"appointment", "manager_dwarf")
	if str(moved["standing"]) != "transferred" \
			or str(moved["scope"]) != "squad_orders" \
			or int(moved["expires_tick"]) != 110:
		fails += 1; lines.append("transfer %s" % str(moved))
	var death: Dictionary = o.commander_death(
		"manager_dwarf", "captain_dwarf")
	if (death["transferred"] as Array).size() != 2 \
			or not bool(death["labour_retained"]):
		fails += 1; lines.append("death transfer %s" % str(death))
	var lapse: Dictionary = o.commander_death(
		"captain_dwarf")
	if (lapse["lapsed"] as Array).size() != 2 \
			or str(o.authorities["cmd_a"]["state"]) \
				!= "no_authority" \
			or not (o.citizens["miner"]["labours"] as Array) \
				.has("mining"):
		fails += 1; lines.append("death lapse %s" % str(lapse))
	if str(o.command("captain_dwarf", "miner",
			"station")["variant"]) != "no_authority":
		fails += 1; lines.append("lapsed holder still commands")
	# Boundaries preserve; bad boundary refused.
	for boundary in M.BOUNDARIES:
		var crossed: Dictionary = o.cross_boundary(
			"miner", boundary)
		if str(crossed["standing"]) != "authority_preserved" \
				or str(crossed["squad"]) != "beta" \
				or bool(crossed["ungranted_outcomes_invented"]):
			fails += 1; lines.append("boundary " + boundary)
	if str(o.cross_boundary("miner", "nowhere")["standing"]) \
			!= "refused_boundary":
		fails += 1; lines.append("bad boundary accepted")
	# Save/load preserves authorities, citizens, tick.
	var restored = M.new()
	restored.load_state(o.save_state())
	if restored.tick != o.tick \
			or str(restored.authorities["cmd_a"]["state"]) \
				!= "no_authority" \
			or restored.events.size() != o.events.size() \
			or restored.surfaced.size() != o.surfaced.size():
		fails += 1; lines.append("save/load authority")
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
		"res://scripts/citizen_authority.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("completely refuse to do unassigned labors") \
			or not src.contains("never be\n## handled"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.28 owner validates.
	var neighbour = load("res://scripts/citizen_topology.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.28 validate")
	# Register: exactly 1 open row (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-52.23-17-29-authority") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-52.23-17-29-authority"))
	if fails == 0:
		print("Prompt 17.29 gate PASS PARTIAL fails=0 rows=21 possible=21 impossible=0 no_authority_refused=1 unassigned_labour_refused=1 contested_named=1 need_override_surfaced=1 transfer_lapse_named=1 forbidden_never_handled=1")
	else:
		print("Prompt 17.29 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
