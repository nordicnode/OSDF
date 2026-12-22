extends SceneTree
## Prompt 18.20 gate PARTIAL: jobs-list knowledge
## ceiling. 5 surfaces crossed with 6 hidden fact
## classes gives 30 rows, 1 impossible printed, 4
## faithful-leak rows, with the full Prompt 70.34
## tuple cited and host Prompt 18 cited, never
## restated. Genuine anchors: above-ground tiles
## start revealed and subterranean tiles are revealed
## by digging, caverns and magma start hidden until
## breached, ore and gem designation works only on
## revealed tiles, unrevealed mining designations
## cancel with a damp or warm stone warning once
## revealed and zoom to the located stone with the
## fluid direction unstated, the job list zooms to
## unit or building and shows unworked jobs inactive,
## and cancellations are announced with a stated
## reason whose ceiling cites Prompt 18.9. Engine
## legs present absent and undiscovered targets
## identically, probe hidden space without mapping
## it, keep the damp and warm leak bounded, sharpen
## only at discovery, and clear stale beliefs on
## correction across save and reload. Ceiling
## rulings are interim behind the 1 open verification
## row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/jobs_list_knowledge_ceiling.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 5 \
			or int(c["hidden_facts"]) != 6 \
			or int(c["rows"]) != 30 \
			or int(c["impossible_rows"]) != 1 \
			or int(c["faithful_leak_rows"]) != 4 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5 \
			or str(c["host_owner"]) != "18" \
			or str(c["template_owner"]) != "70.34" \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var surfaces := ["job_row", "worker", "location",
		"cancellation", "designation_response"]
	var facts := ["undiscovered_item", "undiscovered_area",
		"hidden_blockage", "hidden_creature",
		"hidden_fluid", "hidden_material"]
	for s in surfaces:
		for f in facts:
			var r: Dictionary = M.row(s, f)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-40.28-18-20-knowledge"] \
					or str(r["host_cited"]) != "18" \
					or str(r["template_cited"]) != "70.34" \
					or str(r["reporter_cited"]) != "18.9":
				fails += 1; lines.append("row " + s + "/" + f)
	if str(M.row("designation_response", "hidden_creature")["leakage_verdict"]) != "impossible" \
			or str(M.row("cancellation", "hidden_fluid")["leakage_verdict"]) != "faithful_leak_bounded" \
			or str(M.row("job_row", "hidden_material")["surface_form"]) != "coarse_row" \
			or str(M.row("worker", "undiscovered_item")["surface_form"]) != "no_worker" \
			or str(M.row("location", "undiscovered_area")["surface_form"]) != "no_location":
		fails += 1; lines.append("row verdicts")
	if not M.row("unknown", "undiscovered_item").is_empty() \
			or not M.row("job_row", "unknown").is_empty():
		fails += 1; lines.append("unknown row")
	var hazards: Array = M.hazard_rows()
	if hazards.size() != 3:
		fails += 1; lines.append("hazards size")
	for h in hazards:
		if not str(h["ruling"]).begins_with("repaired") \
				or not bool(h["interim"]):
			fails += 1; lines.append("hazard " + str(h["hazard"]))
	# Absent versus undiscovered: identical coarse row,
	# no worker, no location, identical vague cancel
	# wording and delay. Live truth must not leak.
	var o = M.new()
	var undiscovered := {"family": "Haul item",
		"fact_id": "item-1", "fact_class": "undiscovered_item",
		"worker": "worker-a", "location": [40, 41, -2],
		"target_present": true}
	var absent := {"family": "Haul item",
		"fact_id": "item-2", "fact_class": "undiscovered_item",
		"worker": "worker-a", "location": [40, 41, -2],
		"target_present": false}
	var shown_a: Dictionary = o.present_job(undiscovered)
	var shown_b: Dictionary = o.present_job(absent)
	if shown_a != shown_b \
			or str(shown_a["standing"]) != "coarse_row" \
			or str(shown_a["worker"]) != "" \
			or not (shown_a["location"] as Array).is_empty():
		fails += 1; lines.append("coarse identity %s %s" % [str(shown_a), str(shown_b)])
	var cancel_a: Dictionary = o.cancel_job(undiscovered)
	var cancel_b: Dictionary = o.cancel_job(absent)
	if cancel_a != cancel_b \
			or str(cancel_a["standing"]) != "vague_cancel" \
			or int(cancel_a["delay_ticks"]) != 10:
		fails += 1; lines.append("vague identity %s %s" % [str(cancel_a), str(cancel_b)])
	for leak in ["40", "41", "worker-a", "item-1"]:
		if str(cancel_a["text"]).contains(leak) \
				or str(shown_a["row"]).contains(leak):
			fails += 1; lines.append("leak " + leak)
	# Every hidden cause cancels in the same vague form.
	for f in facts:
		if f == "hidden_fluid":
			continue
		var r: Dictionary = o.cancel_job({"family": "Dig",
			"fact_id": "fact-x", "fact_class": f,
			"worker": "worker-a", "location": [1, 2, -1]})
		if str(r["text"]) != M.VAGUE_CANCELLATION:
			fails += 1; lines.append("cause wording " + f)
	# Designation probing: a sweep over absent, item,
	# area, blockage and material cells returns exactly
	# 1 distinct answer; only a revealed cell differs.
	var sweep: Dictionary = o.probe_sweep({
		"c1": "absent", "c2": "undiscovered_item",
		"c3": "undiscovered_area", "c4": "hidden_blockage",
		"c5": "hidden_material", "c6": "absent"})
	if int(sweep["distinct_answers"]) != 1:
		fails += 1; lines.append("probe sweep %s" % str(sweep))
	if str(o.probe_designation("c7", "revealed")["answer"]) \
			!= M.PROBE_ACCEPTED:
		fails += 1; lines.append("revealed probe")
	# Damp and warm faithful leak: only on reveal,
	# wording exact, bound adjacency, no direction.
	var damp: Dictionary = o.cancel_job({"family": "Dig",
		"fact_id": "fluid-1", "fact_class": "hidden_fluid",
		"fluid_word": "damp", "revealed": true,
		"location": [9, 9, -3]})
	var warm: Dictionary = o.cancel_job({"family": "Dig",
		"fact_id": "fluid-2", "fact_class": "hidden_fluid",
		"fluid_word": "warm", "revealed": true,
		"location": [9, 9, -3]})
	var unrevealed: Dictionary = o.cancel_job({"family": "Dig",
		"fact_id": "fluid-3", "fact_class": "hidden_fluid",
		"fluid_word": "damp", "revealed": false,
		"location": [9, 9, -3]})
	if str(damp["text"]) != "digging designation cancelled: damp stone located" \
			or str(warm["text"]) != "digging designation cancelled: warm stone located" \
			or not str(damp["inference_bound"]).contains("direction unstated") \
			or str(unrevealed["standing"]) != "vague_cancel":
		fails += 1; lines.append("damp warm %s %s %s" % [str(damp), str(warm), str(unrevealed)])
	# Discovery sharpens at its moment and not before;
	# stale belief persists until correction fires.
	o.set_belief("item-1", "believed absent")
	if str(o.present_belief("item-1")["standing"]) != "stale_belief" \
			or str(o.present_job(undiscovered)["standing"]) != "coarse_row":
		fails += 1; lines.append("stale belief")
	o.discover("item-1")
	var sharp: Dictionary = o.present_job(undiscovered)
	if str(sharp["standing"]) != "sharp_row" \
			or str(sharp["worker"]) != "worker-a" \
			or str(sharp["location_precision"]) != "exact" \
			or str(o.present_belief("item-1")["standing"]) != "known":
		fails += 1; lines.append("discovery sharpen %s" % str(sharp))
	o.set_belief("item-9", "believed present")
	if str(o.correct_belief("item-9")["standing"]) != "unknown":
		fails += 1; lines.append("belief correction")
	# Save and reload: ceiling and beliefs unchanged,
	# reloading never sharpens a surface early.
	var restored = M.new()
	restored.load_state(o.save_state())
	if str(restored.present_job(undiscovered)["standing"]) != "sharp_row" \
			or str(restored.present_job(absent)["standing"]) != "coarse_row" \
			or str(restored.cancel_job(absent)["text"]) != M.VAGUE_CANCELLATION:
		fails += 1; lines.append("save reload ceiling")
	var legs: Array = M.fixture_legs()
	if legs.size() != 5:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 8:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/jobs_list_knowledge_ceiling.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("VERIFY-40.28-18-20-knowledge"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 18.9 reporter ceiling and
	# 18.19 claim atomicity. Host 18 is cited by owner
	# id; its shell script needs global classes archive
	# staging lacks.
	if not load("res://scripts/cancellation_specificity.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.9 validate")
	if not load("res://scripts/job_claim_atomicity.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.19 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-40.28-18-20-knowledge") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-40.28-18-20-knowledge"))
	if fails == 0:
		print("Prompt 18.20 gate PASS PARTIAL fails=0 surfaces=5 hidden_facts=6 rows=30 impossible=1 faithful_leaks=4 hazards=3")
	else:
		print("Prompt 18.20 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
