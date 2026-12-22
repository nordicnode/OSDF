extends SceneTree
## Prompt 17.30 gate PARTIAL: citizen obligation
## forms. 3 surfaces x 11 obligation forms = 33 rows
## (33 possible, 0 impossible), 8 variants, 7
## sources, 5 needs, 3 transfer triggers, 5
## boundaries, need as fortress duty source,
## reciprocal assignment duties, alert/need/job
## conflicting-duty resolution, overdue/breach/
## excuse/sanction, delegation, transfer and noble
## death, and persistence across save/load. Interim
## behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_obligation.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 3 \
			or int(c["obligation_forms"]) != 11 \
			or int(c["variants"]) != 8 \
			or int(c["sources"]) != 7 \
			or int(c["needs"]) != 5 \
			or int(c["transfer_triggers"]) != 3 \
			or int(c["boundaries"]) != 5 \
			or int(c["rows"]) != 33 \
			or int(c["possible_rows"]) != 33 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.OBLIGATION_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-53.23-17-30-obligation"] \
					or str(r["template_cited"]) != "70.48" \
					or str(r["host_cited"]) != "17.29":
				fails += 1; lines.append("row " + surface)
	if not M.row("nope", "duty_source").is_empty():
		fails += 1; lines.append("bad row accepted")
	var o = M.new()
	o.add_citizen("miner", ["mining"])
	o.add_citizen("farmer", ["farming"])
	o.add_citizen("mayor", [])
	# Unknown obligor never binding; unknown
	# obligation is no_obligation, never enforced.
	if bool(o.create_obligation("bad", "custom",
			"unknown", "fortress", "dig")["binding"]) \
			or str(o.get_obligation("missing")["variant"]) \
				!= "no_obligation" \
			or bool(o.enforce("missing")["enforced"]):
		fails += 1; lines.append("unknown obligation binding")
	# Need as duty source: fortress owes food, the
	# citizen is never in breach for hunger, and the
	# player cannot discharge the need by fiat.
	var need: Dictionary = o.need_duty("food_miner",
		"miner", "food", 5)
	if str(need["variant"]) != "pending" \
			or bool(need["citizen_breach"]) \
			or str(o.obligations["food_miner"]["obligor"]) \
				!= "fortress":
		fails += 1; lines.append("need duty %s" % str(need))
	if str(o.discharge("food_miner", "player")["standing"]) \
			!= "refused_need_discharge_by_fiat":
		fails += 1; lines.append("need discharged by fiat")
	# Non-obligor performance refused named; obligor
	# fulfils; fulfilled never enforced again and
	# distinct from discharged.
	if str(o.fulfil("food_miner", "farmer")["standing"]) \
			!= "refused_non_obligor":
		fails += 1; lines.append("non-obligor performed")
	var fed: Dictionary = o.fulfil("food_miner",
		"fortress")
	if str(fed["variant"]) != "fulfilled" \
			or bool(o.enforce("food_miner")["enforced"]):
		fails += 1; lines.append("fulfilled enforced %s" % str(fed))
	# Reciprocal assignment: enabled labour creates
	# citizen and fortress duties; unassigned labour
	# creates no citizen obligation.
	var assigned: Dictionary = o.assign_work("miner",
		"dig", "mining")
	if str(assigned["citizen_duty"]) == "" \
			or str(assigned["fortress_duty"]) == "" \
			or str(o.obligations[assigned["citizen_duty"]]["obligor"]) != "miner" \
			or str(o.obligations[assigned["fortress_duty"]]["obligor"]) != "fortress":
		fails += 1; lines.append("reciprocal %s" % str(assigned))
	var unassigned: Dictionary = o.assign_work(
		"farmer", "dig", "mining")
	if str(unassigned["variant"]) != "no_obligation" \
			or str(unassigned["citizen_duty"]) != "":
		fails += 1; lines.append("unassigned duty %s" % str(unassigned))
	# Discharge by obligee distinct from fulfilled.
	o.create_obligation("promise_a", "promise",
		"farmer", "miner", "deliver_gem")
	if str(o.discharge("promise_a", "farmer")["standing"]) \
			!= "refused_discharge_actor" \
			or str(o.discharge("promise_a", "miner")["variant"]) \
				!= "discharged" \
			or bool(o.enforce("promise_a")["enforced"]):
		fails += 1; lines.append("discharge")
	# Overdue then breached, distinct from pending;
	# mandate breach sanction is the genuine
	# violation of production order punishment, and
	# sanction before breach is refused.
	o.create_obligation("mandate_a", "mandate",
		"fortress", "mayor", "produce_chairs", 2)
	if str(o.apply_sanction("mandate_a")["standing"]) \
			!= "refused_sanction_not_breached":
		fails += 1; lines.append("early sanction")
	var advanced: Dictionary = o.advance_tick(3)
	if not (advanced["overdue"] as Array).has("mandate_a"):
		fails += 1; lines.append("overdue %s" % str(advanced))
	advanced = o.advance_tick(2)
	if not (advanced["breached"] as Array).has("mandate_a") \
			or str(o.obligations["mandate_a"]["state"]) \
				!= "breached":
		fails += 1; lines.append("breach %s" % str(advanced))
	var sanction: Dictionary = o.apply_sanction(
		"mandate_a")
	if str(sanction["sanction"]) \
			!= "violation_of_production_order_punishment":
		fails += 1; lines.append("mandate sanction %s" % str(sanction))
	# Need breach: unhappy thought recorded against
	# the fortress, sanction never punishes citizen.
	o.need_duty("drink_farmer", "farmer", "drink",
		o.tick + 1)
	o.advance_tick(4)
	if str(o.obligations["drink_farmer"]["state"]) \
			!= "breached" \
			or (o.citizens["farmer"]["thoughts"] as Array).is_empty() \
			or str(o.apply_sanction("drink_farmer")["sanction"]) \
				!= "unhappy_thought_and_stress_no_citizen_punishment":
		fails += 1; lines.append("need breach")
	# Excuse distinct from breached and
	# no_obligation, carrying no sanction.
	o.create_obligation("shelter_farmer", "need",
		"fortress", "farmer", "provide_shelter")
	var excused: Dictionary = o.excuse(
		"shelter_farmer", "alert_confinement")
	if str(excused["variant"]) != "excused" \
			or bool(o.enforce("shelter_farmer")["enforced"]) \
			or str(o.apply_sanction("shelter_farmer")["standing"]) \
				!= "refused_sanction_not_breached":
		fails += 1; lines.append("excuse %s" % str(excused))
	# Delegation: delegate may perform, duty neither
	# vanishes nor duplicates.
	o.create_obligation("debt_a", "debt", "miner",
		"farmer", "repay")
	o.delegate("debt_a", "mayor")
	if str(o.fulfil("debt_a", "mayor")["variant"]) \
			!= "fulfilled" \
			or o.obligations.size() < 1:
		fails += 1; lines.append("delegation fulfil")
	# Transfer on appointment preserves deadline,
	# transferred distinct from discharged, new
	# obligor can fulfil.
	o.create_obligation("office_a", "office",
		"mayor", "fortress", "validate_orders", 100)
	var moved: Dictionary = o.transfer("office_a",
		"appointment", "farmer")
	if str(moved["variant"]) != "transferred" \
			or int(moved["deadline_tick"]) != 100 \
			or str(o.fulfil("office_a", "farmer")["variant"]) \
				!= "fulfilled":
		fails += 1; lines.append("transfer %s" % str(moved))
	# Obligor death with successor transfers, without
	# successor excuses named, never vanishes.
	o.create_obligation("custom_a", "custom",
		"miner", "fortress", "haul")
	o.create_obligation("custom_b", "custom",
		"farmer", "fortress", "plant")
	var death: Dictionary = o.obligor_death("miner",
		"farmer")
	if not (death["transferred"] as Array).has("custom_a"):
		fails += 1; lines.append("death transfer %s" % str(death))
	var lapse: Dictionary = o.obligor_death("farmer")
	if not (lapse["excused"] as Array).has("custom_b") \
			or str(o.obligations["custom_b"]["state"]) \
				!= "excused":
		fails += 1; lines.append("death excuse %s" % str(lapse))
	# Noble death ends mandates discharged (genuine),
	# never enforced afterwards.
	o.create_obligation("mandate_b", "mandate",
		"fortress", "mayor", "produce_tables", 1000)
	var ended: Dictionary = o.noble_death("mayor")
	if not (ended["discharged"] as Array).has("mandate_b") \
			or bool(o.enforce("mandate_b")["enforced"]):
		fails += 1; lines.append("noble death %s" % str(ended))
	# Conflicting duties: alert wins movement, job
	# cancels, fortress provision duty recorded,
	# citizen excused and never in breach, no
	# leaving for food or drink.
	var alert: Dictionary = o.resolve_conflict(
		"miner", "safe", "food", true, "dig")
	if str(alert["winner"]) != "alert" \
			or bool(alert["citizen_breach"]) \
			or not bool(alert["citizen_excused"]) \
			or bool(alert["leaves_for_food_or_drink"]) \
			or str(alert["fortress_duty"]) == "" \
			or not o.obligations.has(
				str(alert["fortress_duty"])):
		fails += 1; lines.append("alert conflict %s" % str(alert))
	# Without an alert, urgent need wins over job
	# and cancels it named.
	var need_wins: Dictionary = o.resolve_conflict(
		"farmer", "", "drink", true, "plant")
	if str(need_wins["winner"]) != "need" \
			or str(need_wins["job_cancelled"]) != "plant" \
			or bool(need_wins["citizen_breach"]):
		fails += 1; lines.append("need conflict %s" % str(need_wins))
	# No conflict: job proceeds.
	if str(o.resolve_conflict("farmer", "", "",
			false, "plant")["winner"]) != "job":
		fails += 1; lines.append("job proceeds")
	# Boundaries preserve; bad boundary refused.
	for boundary in M.BOUNDARIES:
		var crossed: Dictionary = o.cross_boundary(
			"miner", boundary)
		if str(crossed["standing"]) \
				!= "obligations_preserved" \
				or (crossed["obligations"] as Array).is_empty() \
				or bool(crossed["ungranted_outcomes_invented"]):
			fails += 1; lines.append("boundary " + boundary)
	if str(o.cross_boundary("miner", "nowhere")["standing"]) \
			!= "refused_boundary":
		fails += 1; lines.append("bad boundary accepted")
	# Save/load preserves obligations, citizens, tick.
	var restored = M.new()
	restored.load_state(o.save_state())
	if restored.tick != o.tick \
			or str(restored.obligations["mandate_a"]["state"]) \
				!= "breached" \
			or restored.events.size() != o.events.size() \
			or restored.surfaced.size() != o.surfaced.size():
		fails += 1; lines.append("save/load obligation")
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
		"res://scripts/citizen_obligation.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("will not leave the burrow") \
			or not src.contains("violation of production order"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.29 owner validates.
	var neighbour = load("res://scripts/citizen_authority.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.29 validate")
	# Register: exactly 1 open row (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-53.23-17-30-obligation") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-53.23-17-30-obligation"))
	if fails == 0:
		print("Prompt 17.30 gate PASS PARTIAL fails=0 rows=33 possible=33 impossible=0 need_fortress_duty=1 citizen_breach_for_need=0 alert_wins_movement=1 need_wins_over_job=1 mandate_breach_sanction=1 fulfilled_not_enforced=1")
	else:
		print("Prompt 17.30 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
