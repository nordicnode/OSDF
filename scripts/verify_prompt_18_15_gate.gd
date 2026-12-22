extends SceneTree
## Prompt 18.15 gate PARTIAL: aggregate-work accounting for
## merged and split jobs. 5 classes crossed with 6 transitions
## gives 30 rows, each with the full scale-tier tuple cited
## from Prompt 70.26 and host Prompt 18.8 cited, never
## restated. Genuine anchors: hauling carries 1 object or
## stack, at most 3 wheelbarrows per stockpile, a bin holds
## up to 10 bars or blocks, each wall tile costs 1 material
## with b-C last-in first-out, manager quantity 0 is perpetual
## with tasks added until quota, manual queue limit 10.
## Engine legs split, merge and cancel at partial progress and
## assert quantity, items and progress reconcile. Classic
## split and merge accounting is interim behind the 1 open
## verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/aggregate_work_accounting.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["classes"]) != 5 or int(c["transitions"]) != 6 \
			or int(c["rows"]) != 30 or int(c["hazards"]) != 3 \
			or int(c["surfaces"]) != 4 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5 \
			or str(c["host_owner"]) != "18.8" \
			or str(c["template_owner"]) != "70.26" \
			or int(c["wheelbarrows_per_stockpile_max"]) != 3 \
			or int(c["bin_bars_or_blocks_max"]) != 10 \
			or int(c["wall_material_per_tile"]) != 1 \
			or int(c["manual_workshop_queue_max"]) != 10 \
			or int(c["perpetual_order_quantity"]) != 0 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	for cls in ["hauling", "stockpile_filling", "construction_runs",
			"batch_processing", "designation_runs"]:
		for tr in ["creation", "merge", "split",
				"partial_completion", "cancellation",
				"worker_reassignment"]:
			var r: Dictionary = M.row(cls, tr)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-34.11-scale"] \
					or str(r["conservation_equation"]) != \
						"materialised + remainder + losses = starting quantity" \
					or str(r["host_cited"]) != "18.8" \
					or str(r["template_cited"]) != "70.26":
				fails += 1; lines.append("row " + cls + "/" + tr)
	if str(M.row("hauling", "creation")["representation_before"]) != "absent" \
			or str(M.row("hauling", "creation")["representation_after"]) != "full_individuals" \
			or str(M.row("batch_processing", "cancellation")["representation_after"]) != "residue_record" \
			or str(M.row("stockpile_filling", "split")["detail_ceiling"]) != "counts_and_bands" \
			or str(M.row("construction_runs", "merge")["detail_ceiling"]) != "individuals":
		fails += 1; lines.append("row values")
	if not M.row("unknown", "split").is_empty():
		fails += 1; lines.append("unknown row")
	var hazards: Array = M.hazard_rows()
	if hazards.size() != 3:
		fails += 1; lines.append("hazards size")
	for h in hazards:
		if str(h["ruling"]) != "repaired" or not bool(h["interim"]):
			fails += 1; lines.append("hazard " + str(h["hazard"]))
	# Engine: create 12 construction tiles, finish 5, split the
	# rest as 7 and 5, merge back, reassign, cancel with residue.
	var owner = M.new()
	if str(owner.create("unknown", 4, "w1").get("standing", "")) != "rejected_unknown_class" \
			or str(owner.create("hauling", 0, "w1").get("standing", "")) != "rejected_nonpositive_quantity":
		fails += 1; lines.append("create refusals")
	var made: Dictionary = owner.create("construction_runs", 12, "mason-1")
	var id := int(made.get("id", -1))
	if str(made.get("standing", "")) != "created" or id <= 0:
		fails += 1; lines.append("create")
	if str(owner.complete(id, 13).get("standing", "")) != "rejected_over_completion":
		fails += 1; lines.append("over completion")
	owner.complete(id, 5)
	var t: Dictionary = owner.totals(id)
	if int(t["start"]) != 12 or int(t["materialised"]) != 5 \
			or int(t["remainder"]) != 7 or not bool(t["conserved"]):
		fails += 1; lines.append("partial totals %s" % str(t))
	# Observation changes nothing.
	var before: Dictionary = owner.totals(id)
	var seen: Dictionary = owner.observe(id)
	if int(seen["remainder"]) != int(before["remainder"]) \
			or str(seen["surface"]) != "individuals" \
			or owner.totals(id) != before:
		fails += 1; lines.append("observation")
	# Bad splits refused; exact split conserves quantity and progress.
	if str(owner.split(id, [7, 4]).get("standing", "")) != "rejected_parts_do_not_sum_to_whole" \
			or str(owner.split(id, [4, 8]).get("standing", "")) != "rejected_first_part_below_done" \
			or str(owner.split(id, [12]).get("standing", "")) != "rejected_parts_do_not_sum_to_whole":
		fails += 1; lines.append("split refusals")
	var split: Dictionary = owner.split(id, [7, 5])
	var ids: Array = split.get("ids", [])
	if str(split.get("standing", "")) != "split" or ids.size() != 2:
		fails += 1; lines.append("split %s" % str(split))
	var sum_start := 0
	var sum_done := 0
	var sum_rem := 0
	for pid in ids:
		var pt: Dictionary = owner.totals(int(pid))
		sum_start += int(pt["start"])
		sum_done += int(pt["materialised"])
		sum_rem += int(pt["remainder"])
		if not bool(pt["conserved"]):
			fails += 1; lines.append("part conserved " + str(pid))
	if sum_start != 12 or sum_done != 5 or sum_rem != 7:
		fails += 1; lines.append("split sums %d %d %d" % [sum_start, sum_done, sum_rem])
	# Merge back conserves; cross-class merge refused.
	var other: Dictionary = owner.create("hauling", 3, "hauler-1")
	if str(owner.merge([ids[0], int(other["id"])]).get("standing", "")) != "rejected_cross_class_merge":
		fails += 1; lines.append("cross class merge")
	var merged: Dictionary = owner.merge(ids)
	var mid := int(merged.get("id", -1))
	var mt: Dictionary = owner.totals(mid)
	if str(merged.get("standing", "")) != "merged" \
			or int(mt["start"]) != 12 or int(mt["materialised"]) != 5 \
			or int(mt["remainder"]) != 7 or not bool(mt["conserved"]):
		fails += 1; lines.append("merge totals %s" % str(mt))
	# Reassignment moves only the worker.
	owner.reassign(mid, "mason-2")
	var rt: Dictionary = owner.totals(mid)
	if str(rt["worker"]) != "mason-2" or int(rt["remainder"]) != 7 \
			or int(rt["materialised"]) != 5:
		fails += 1; lines.append("reassign")
	# Cancellation leaves owned, visible residue, never unowned.
	var cancelled: Dictionary = owner.cancel(mid)
	var ct: Dictionary = owner.totals(mid)
	if str(cancelled.get("standing", "")) != "cancelled_with_owned_residue" \
			or str(ct["state"]) != "cancelled" \
			or str(ct["residue_owner"]).is_empty() \
			or int(ct["remainder"]) != 7 or not bool(ct["conserved"]) \
			or str(owner.complete(mid, 1).get("standing", "")) != "rejected_not_live":
		fails += 1; lines.append("cancel residue %s" % str(ct))
	# Batch quota surface shows counts, never finer detail.
	var batch: Dictionary = owner.create("batch_processing", 30, "")
	if str(owner.observe(int(batch["id"]))["surface"]) != "counts_and_bands":
		fails += 1; lines.append("batch detail ceiling")
	# Save and reload preserve totals and the id sequence.
	var restored = M.new()
	restored.load_state(owner.save_state())
	if int(restored.totals(mid)["remainder"]) != 7 \
			or str(restored.totals(mid)["residue_owner"]).is_empty():
		fails += 1; lines.append("save reload")
	var again: Dictionary = restored.create("hauling", 1, "h2")
	if int(again.get("id", -1)) <= int(batch["id"]):
		fails += 1; lines.append("id reuse after reload")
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
		"res://scripts/aggregate_work_accounting.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("VERIFY-34.11-scale") \
			or not src.contains("JobIdentity"):
		fails += 1; lines.append("interim/host unlabelled")
	# Neighbours preserved: host 18.8 and previous 18.14 validate.
	if not load("res://scripts/job_identity.gd").validate().is_empty():
		fails += 1; lines.append("host 18.8 validate")
	if not load("res://scripts/claim_stealing.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.14 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-34.11-scale") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-34.11-scale"))
	if fails == 0:
		print("Prompt 18.15 gate PASS PARTIAL fails=0 classes=5 transitions=6 rows=30 hazards=3 surfaces=4 split_merge_cancel=reconciled residue=owned")
	else:
		print("Prompt 18.15 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
