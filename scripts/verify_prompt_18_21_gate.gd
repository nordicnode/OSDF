extends SceneTree
## Prompt 18.21 gate PARTIAL: job lifecycle
## transitions. 6 job families crossed with 8
## states gives 48 rows, 4 impossible printed,
## 20 absorbing rows, 3 interruptions rowed per
## family, with the full Prompt 70.36 tuple cited
## and host Prompt 18 cited, never restated.
## Genuine anchors: unworked jobs show Inactive,
## a non-active job can instead be Suspended when
## something prevents the work or the player puts
## it on hold, the classic job list toggles
## suspend and repeat, cancels a job and removes
## the worker, a cancellation is announced with a
## stated reason followed by a suspension notice
## for furniture placement and construction,
## construction cancelled for a creature occupying
## the site stays suspended and still moves
## incrementally toward completion on resumed
## touches, dismantling the wagon cancels the
## returning hauler job while the item remains on
## the ground, hostile creatures spook dwarves
## into cancelling, and a repeat workshop job
## returns to the bottom of the queue when done.
## Engine legs claim, suspend, resume, cancel,
## complete, fail, expire and kill workers
## mid-job, asserting re-queue verdicts, claims
## and residue, with absorbing reversal attempts,
## repeated cancels, interrupted transitions and
## reload as negative controls. Lifecycle rulings
## are interim behind the 1 open verification row;
## PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/job_lifecycle_transitions.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["families"]) != 6 \
			or int(c["states"]) != 8 \
			or int(c["interruptions"]) != 3 \
			or int(c["rows"]) != 48 \
			or int(c["impossible_rows"]) != 4 \
			or int(c["absorbing_rows"]) != 20 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6 \
			or str(c["host_owner"]) != "18" \
			or str(c["template_owner"]) != "70.36" \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var families := ["digging", "hauling", "construction",
		"workshop_production", "gathering", "service"]
	var states := ["created", "claimed", "working",
		"suspended", "cancelled", "completed",
		"failed", "expired"]
	for f in families:
		for s in states:
			var r: Dictionary = M.row(f, s)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-41.24-18-21-lifecycle"] \
					or str(r["host_cited"]) != "18" \
					or str(r["template_cited"]) != "70.36" \
					or str(r["neighbour_cited"]) != "19.45":
				fails += 1; lines.append("row " + f + "/" + s)
	if str(M.row("digging", "expired")["verdict"]) != "impossible" \
			or str(M.row("hauling", "expired")["verdict"]) != "impossible" \
			or str(M.row("service", "expired")["verdict"]) != "rowed" \
			or str(M.row("construction", "failed")["failure_verdict"]) != "retry_in_place" \
			or str(M.row("digging", "failed")["failure_verdict"]) != "requeue_successor" \
			or str(M.row("hauling", "working")["worker_death_successor"]) != "cancelled" \
			or str(M.row("workshop_production", "cancelled")["reversal_route"]) != "no reversal route":
		fails += 1; lines.append("row verdicts")
	if not M.row("unknown", "created").is_empty() \
			or not M.row("digging", "unknown").is_empty():
		fails += 1; lines.append("unknown row")
	var hazards: Array = M.hazard_rows()
	if hazards.size() != 3:
		fails += 1; lines.append("hazards size")
	for h in hazards:
		if str(h["ruling"]) != "repaired" \
				or not bool(h["interim"]):
			fails += 1; lines.append("hazard " + str(h["hazard"]))
	var o = M.new()
	# Claim guard and claim naming: a second job
	# cannot take a held material claim, and a
	# claimed job cannot be claimed again.
	o.create_job("dig-1", "digging", "", "tile-9")
	o.create_job("build-1", "construction", "block-1", "wall-1", 1)
	o.create_job("build-2", "construction", "block-1", "wall-2", 1)
	var claimed: Dictionary = o.claim_job("dig-1", "miner-a", "pick-1")
	if str(claimed["standing"]) != "claimed" \
			or str(claimed["claims"]["worker"]) != "miner-a" \
			or str(claimed["claims"]["tool"]) != "pick-1" \
			or str(claimed["claims"]["target"]) != "tile-9":
		fails += 1; lines.append("claim %s" % str(claimed))
	if str(o.claim_job("dig-1", "miner-b")["standing"]) != "refused_guard":
		fails += 1; lines.append("double claim")
	o.claim_job("build-1", "mason-a")
	if str(o.claim_job("build-2", "mason-b")["standing"]) \
			!= "refused_claim_held":
		fails += 1; lines.append("held material claim")
	# Suspension releases worker and tool, retains
	# the target; resume explicitly re-takes them
	# with a different worker, progress preserved.
	o.start_work("dig-1")
	o.add_progress("dig-1", 0.4)
	var suspended: Dictionary = o.suspend_job("dig-1")
	if str(suspended["display"]) != "Suspended" \
			or not ("worker" in suspended["released_claims"]) \
			or not ("tool" in suspended["released_claims"]) \
			or not ("target" in suspended["retained_claims"]) \
			or str(o.job_state("dig-1")["worker"]) != "":
		fails += 1; lines.append("suspend %s" % str(suspended))
	var resumed: Dictionary = o.resume_job("dig-1", "miner-b", "pick-2")
	if str(resumed["standing"]) != "resumed" \
			or not ("worker" in resumed["retaken_claims"]) \
			or not ("tool" in resumed["retaken_claims"]) \
			or absf(float(o.job_state("dig-1")["progress"]) - 0.4) > 0.001:
		fails += 1; lines.append("resume %s" % str(resumed))
	# Cancellation mid-work: absorbing, residue is
	# the dug fraction accounted once, never
	# finished; a repeated cancel duplicates nothing
	# and no transition revives the instance.
	o.start_work("dig-1")
	o.add_progress("dig-1", 0.2)
	var cancelled: Dictionary = o.cancel_job("dig-1", "player cancelled")
	if str(cancelled["state"]) != "cancelled" \
			or bool(cancelled["residue"]["finished"]) \
			or absf(float(cancelled["residue"]["progress_fraction"]) - 0.6) > 0.001 \
			or not o.job_state("dig-1")["claims"].is_empty():
		fails += 1; lines.append("cancel %s" % str(cancelled))
	var recancel: Dictionary = o.cancel_job("dig-1", "again")
	if str(recancel["standing"]) != "refused_absorbing" \
			or recancel["residue"] != cancelled["residue"] \
			or str(o.claim_job("dig-1", "miner-c")["standing"]) != "refused_guard" \
			or str(o.resume_job("dig-1", "miner-c")["standing"]) != "refused_guard":
		fails += 1; lines.append("absorbing cancel %s" % str(recancel))
	# Hauling death and failure: the job dies, the
	# item stays where dropped, no successor is
	# minted and the dead worker holds no claim.
	o.create_job("haul-1", "hauling", "log-1", "pile-1")
	o.claim_job("haul-1", "hauler-a")
	o.start_work("haul-1")
	o.add_progress("haul-1", 0.5, 0, "tile-44")
	var death: Dictionary = o.worker_death("haul-1")
	if str(death["state"]) != "cancelled" \
			or int(death["claims_held_by_dead"]) != 0 \
			or str(death["residue"]["item_position"]) != "tile-44" \
			or bool(death["residue"]["finished"]):
		fails += 1; lines.append("haul death %s" % str(death))
	o.create_job("haul-2", "hauling", "log-2", "pile-1")
	o.claim_job("haul-2", "hauler-b")
	o.start_work("haul-2")
	var haul_fail: Dictionary = o.fail_job("haul-2", "dropoff inaccessible")
	if str(haul_fail["state"]) != "failed" \
			or str(haul_fail["verdict"]) != "dies_new_job_may_form" \
			or str(haul_fail["successor"]) != "":
		fails += 1; lines.append("haul fail %s" % str(haul_fail))
	# Digging failure re-queues a named successor
	# instance carrying the dug fraction; the
	# failed instance stays absorbing.
	o.create_job("dig-2", "digging", "", "tile-10")
	o.claim_job("dig-2", "miner-a", "pick-1")
	o.start_work("dig-2")
	o.add_progress("dig-2", 0.3)
	var dig_fail: Dictionary = o.fail_job("dig-2", "dangerous terrain")
	if str(dig_fail["state"]) != "failed" \
			or str(dig_fail["successor"]) != "dig-2-r2" \
			or str(o.job_state("dig-2-r2")["state"]) != "created" \
			or int(o.job_state("dig-2-r2")["attempt"]) != 2 \
			or absf(float(o.job_state("dig-2-r2")["progress"]) - 0.3) > 0.001 \
			or str(o.fail_job("dig-2", "again")["standing"]) != "refused_guard":
		fails += 1; lines.append("dig fail %s" % str(dig_fail))
	# Construction failure retries in place as
	# suspended with progress and site material
	# retained; unsuspend and finish increments to
	# completion exactly once.
	o.start_work("build-1")
	o.add_progress("build-1", 0.5)
	var build_fail: Dictionary = o.fail_job("build-1",
		"creature occupying site")
	if str(build_fail["state"]) != "suspended" \
			or int(build_fail["attempt"]) != 2 \
			or absf(float(o.job_state("build-1")["progress"]) - 0.5) > 0.001 \
			or str(o.job_state("build-1")["claims"].get("material", "")) != "block-1":
		fails += 1; lines.append("build fail %s" % str(build_fail))
	o.resume_job("build-1", "mason-b")
	o.start_work("build-1")
	o.add_progress("build-1", 0.5)
	var built: Dictionary = o.complete_job("build-1")
	if str(built["state"]) != "completed" \
			or not bool(built["residue"]["finished"]) \
			or str(o.cancel_job("build-1", "too late")["standing"]) != "refused_absorbing":
		fails += 1; lines.append("build complete %s" % str(built))
	# Workshop material ledger: consumed accounted
	# once, the rest returned, on cancel.
	o.create_job("shop-1", "workshop_production", "bars", "forge-1", 3)
	o.claim_job("shop-1", "smith-a")
	o.start_work("shop-1")
	o.add_progress("shop-1", 0.5, 1)
	var shop_cancel: Dictionary = o.cancel_job("shop-1", "player cancelled")
	if int(shop_cancel["residue"]["material_consumed"]) != 1 \
			or int(shop_cancel["residue"]["material_returned"]) != 2:
		fails += 1; lines.append("shop ledger %s" % str(shop_cancel))
	# Expiry: service and workshop jobs expire
	# through their own guard; digging expiry is
	# impossible and refused.
	o.create_job("care-1", "service", "", "patient-1")
	if str(o.expire_job("care-1")["state"]) != "expired":
		fails += 1; lines.append("service expire")
	o.create_job("dig-3", "digging", "", "tile-11")
	if str(o.expire_job("dig-3")["standing"]) != "refused_impossible" \
			or str(o.job_state("dig-3")["state"]) != "created":
		fails += 1; lines.append("digging expire refused")
	# Remove worker returns the job to Inactive
	# created, claims on material and target kept.
	o.create_job("gather-1", "gathering", "", "tree-1")
	o.claim_job("gather-1", "cutter-a", "axe-1")
	var removed: Dictionary = o.remove_worker("gather-1")
	if str(removed["state"]) != "created" \
			or str(removed["display"]) != "Inactive" \
			or str(o.job_state("gather-1")["claims"].get("target", "")) != "tree-1" \
			or o.job_state("gather-1")["claims"].has("worker"):
		fails += 1; lines.append("remove worker %s" % str(removed))
	# Interrupted transition: 1 named part-done
	# state, resolve fires once, a second resolve
	# is refused and residue is not duplicated.
	o.claim_job("gather-1", "cutter-b", "axe-1")
	o.start_work("gather-1")
	o.add_progress("gather-1", 0.25)
	var part: Dictionary = o.begin_transition("gather-1", "cancelled")
	if str(part["named_state"]) != "working_to_cancelled_part_done" \
			or str(o.job_state("gather-1")["state"]) != "working":
		fails += 1; lines.append("part done %s" % str(part))
	var resolved: Dictionary = o.resolve_transition("gather-1", "resume")
	if str(resolved["state"]) != "cancelled" \
			or absf(float(resolved["residue"]["progress_fraction"]) - 0.25) > 0.001 \
			or str(o.resolve_transition("gather-1", "resume")["standing"]) != "refused_no_pending":
		fails += 1; lines.append("resolve %s" % str(resolved))
	# Save and reload: states stay distinct, dead
	# and cancelled jobs stay dead, claims and
	# attempts survive unchanged.
	var restored = M.new()
	restored.load_state(o.save_state())
	if str(restored.job_state("dig-1")["state"]) != "cancelled" \
			or str(restored.job_state("build-1")["state"]) != "completed" \
			or str(restored.job_state("dig-2")["state"]) != "failed" \
			or str(restored.job_state("care-1")["state"]) != "expired" \
			or str(restored.job_state("dig-2-r2")["state"]) != "created" \
			or int(restored.job_state("build-1")["attempt"]) != 2 \
			or str(restored.claim_job("dig-1", "miner-z")["standing"]) != "refused_guard":
		fails += 1; lines.append("save reload lifecycle")
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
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
		"res://scripts/job_lifecycle_transitions.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("VERIFY-41.24-18-21-lifecycle"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 18.20 knowledge ceiling
	# and 18.19 claim atomicity. Host 18 is cited by
	# owner id; its shell script needs global
	# classes archive staging lacks.
	if not load("res://scripts/jobs_list_knowledge_ceiling.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.20 validate")
	if not load("res://scripts/job_claim_atomicity.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.19 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-41.24-18-21-lifecycle") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-41.24-18-21-lifecycle"))
	if fails == 0:
		print("Prompt 18.21 gate PASS PARTIAL fails=0 families=6 states=8 rows=48 impossible=4 absorbing=20 hazards=3")
	else:
		print("Prompt 18.21 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
