extends SceneTree
## Prompt 18.19 gate PARTIAL: job and item claim
## atomicity. 3 claim classes crossed with 8
## claimant sets gives 24 rows, 4 impossible printed,
## with the full Prompt 70.31 tuple cited and host
## Prompt 18 cited, never restated. Genuine anchors:
## an idle dwarf with the labour enabled is assigned
## a created job and refuses unassigned labours, a
## tasked container and its contents are unavailable
## from job creation before pickup, workshop
## profiles restrict permitted workers and persist,
## and a mood claims a workshop outside the profile
## kicking out its user. Engine legs settle
## same-tick competition in printed-key order under
## permuted presentation, refuse ineligible and
## stale-snapshot claims, keep losers phantom-free
## with a next-tick re-scan, consume an input
## exactly once, refuse same-tick stealing, replay
## a claim id exactly once across save and reload.
## Winner and timing rulings are interim behind the
## 1 open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/job_claim_atomicity.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["claim_classes"]) != 3 \
			or int(c["claimant_sets"]) != 8 \
			or int(c["rows"]) != 24 \
			or int(c["impossible_rows"]) != 4 \
			or int(c["hazards"]) != 3 or int(c["surfaces"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 3 \
			or str(c["host_owner"]) != "18" \
			or str(c["template_owner"]) != "70.31" \
			or int(c["rescan_delay_ticks"]) != 1 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var classes := ["job", "input_item", "workshop"]
	var sets := ["one_eligible_idle", "two_eligible_idle",
		"many_eligible_idle", "eligible_plus_ineligible",
		"eligible_plus_busy", "eligible_plus_mood",
		"system_creation_plus_worker", "no_eligible_claimant"]
	for cl in classes:
		for s in sets:
			var r: Dictionary = M.row(cl, s)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-39.24-18-19-concurrency"] \
					or str(r["host_cited"]) != "18" \
					or str(r["template_cited"]) != "70.31":
				fails += 1; lines.append("row " + cl + "/" + s)
	if str(M.row("job", "eligible_plus_mood")["winner"]) != "impossible" \
			or str(M.row("input_item", "system_creation_plus_worker")["winner"]) != "system" \
			or str(M.row("workshop", "eligible_plus_mood")["winner"]) != "mood" \
			or str(M.row("job", "no_eligible_claimant")["winner"]) != "none" \
			or str(M.row("workshop", "eligible_plus_busy")["winner"]) != "impossible":
		fails += 1; lines.append("row winners")
	if not M.row("unknown", "two_eligible_idle").is_empty() \
			or not M.row("job", "unknown").is_empty():
		fails += 1; lines.append("unknown row")
	var hazards: Array = M.hazard_rows()
	if hazards.size() != 3:
		fails += 1; lines.append("hazards size")
	for h in hazards:
		if str(h["ruling"]) != "repaired" or not bool(h["interim"]):
			fails += 1; lines.append("hazard " + str(h["hazard"]))
	# Same-tick competition presented in reverse scan
	# order: printed key, not presentation, decides.
	# worker-a wins job-1; worker-b and worker-c lose
	# phantom-free and re-scan next tick.
	var o = M.new()
	var settled: Dictionary = o.claim_tick(10, [
		{"claim_id": "c3", "claim_class": "job",
			"target_id": "job-1", "claimant_id": "worker-c",
			"eligible": true, "expected_version": 0},
		{"claim_id": "c1", "claim_class": "job",
			"target_id": "job-1", "claimant_id": "worker-a",
			"eligible": true, "expected_version": 0},
		{"claim_id": "c2", "claim_class": "job",
			"target_id": "job-1", "claimant_id": "worker-b",
			"eligible": true, "expected_version": 0},
	])
	var results: Array = settled["results"]
	if str(results[0].get("standing", "")) != "winner_holds" \
			or str(results[0].get("claimant_id", "")) != "worker-a" \
			or str(o.holder_of("job", "job-1")) != "worker-a":
		fails += 1; lines.append("winner key %s" % str(results))
	for i in [1, 2]:
		if str(results[i].get("standing", "")) \
				!= "loser_rescan_next_tick" \
				or bool(results[i].get("phantom_claim", true)) \
				or int(results[i].get("rescan_tick", -1)) != 11:
			fails += 1; lines.append("loser %s" % str(results[i]))
	if o.due_rescans(10).size() != 0 \
			or o.due_rescans(11).size() != 2:
		fails += 1; lines.append("rescan timing")
	# Permutation invariance on a fresh store: forward
	# presentation gives the identical winner.
	var p = M.new()
	p.claim_tick(10, [
		{"claim_id": "p1", "claim_class": "job",
			"target_id": "job-1", "claimant_id": "worker-a",
			"eligible": true, "expected_version": 0},
		{"claim_id": "p2", "claim_class": "job",
			"target_id": "job-1", "claimant_id": "worker-b",
			"eligible": true, "expected_version": 0},
		{"claim_id": "p3", "claim_class": "job",
			"target_id": "job-1", "claimant_id": "worker-c",
			"eligible": true, "expected_version": 0},
	])
	if str(p.holder_of("job", "job-1")) != "worker-a":
		fails += 1; lines.append("permutation winner")
	# Ineligible never wins, even alone and first.
	var ineligible: Dictionary = o.claim_tick(11, [
		{"claim_id": "c4", "claim_class": "workshop",
			"target_id": "shop-1", "claimant_id": "worker-a",
			"eligible": false, "expected_version": 0},
		{"claim_id": "c5", "claim_class": "workshop",
			"target_id": "shop-1", "claimant_id": "worker-z",
			"eligible": true, "expected_version": 0},
	])
	if str(o.holder_of("workshop", "shop-1")) != "worker-z" \
			or str(ineligible["results"][1].get(
				"standing", "")) != "loser_ineligible_never":
		fails += 1; lines.append("ineligible %s" % str(ineligible))
	# Mood priority class wins a workshop ahead of an
	# ordinary claim with the lower stable id.
	var q = M.new()
	q.claim_tick(20, [
		{"claim_id": "q1", "claim_class": "workshop",
			"target_id": "shop-9", "claimant_id": "worker-a",
			"eligible": true, "expected_version": 0},
		{"claim_id": "q2", "claim_class": "workshop",
			"target_id": "shop-9", "claimant_id": "worker-z",
			"eligible": true, "expected_version": 0,
			"kind": "mood"},
	])
	if str(q.holder_of("workshop", "shop-9")) != "worker-z":
		fails += 1; lines.append("mood priority")
	# System creation tasks an input at creation; a
	# later ordinary claim loses, only the holder
	# consumes, and consumption happens exactly once.
	o.claim_tick(12, [
		{"claim_id": "c6", "claim_class": "input_item",
			"target_id": "item-1", "claimant_id": "job-7",
			"eligible": true, "expected_version": 0,
			"kind": "system"},
	])
	var late: Dictionary = o.claim_tick(12, [
		{"claim_id": "c7", "claim_class": "input_item",
			"target_id": "item-1", "claimant_id": "job-8",
			"eligible": true, "expected_version": 0},
	])
	if str(late["results"][0].get("standing", "")) \
			!= "loser_rescan_next_tick" \
			or str(o.consume_input("item-1", "job-8").get(
				"standing", "")) != "rejected_not_holder" \
			or str(o.consume_input("item-1", "job-7").get(
				"standing", "")) != "consumed_exactly_once" \
			or str(o.consume_input("item-1", "job-7").get(
				"standing", "")) != "rejected_already_consumed":
		fails += 1; lines.append("input exactly once")
	# Stale snapshot: scan, another claim settles, then
	# the stale compare-and-set loses and re-scans.
	var snap: Dictionary = o.scan("job", "job-2")
	o.claim_tick(13, [
		{"claim_id": "c8", "claim_class": "job",
			"target_id": "job-2", "claimant_id": "worker-a",
			"eligible": true,
			"expected_version": int(snap["expected_version"])},
	])
	# Release by fresh target for the stale leg: claim
	# job-3, then replay an old-version claim on it
	# under a new claim id from a stale scan basis.
	o.claim_tick(13, [
		{"claim_id": "c9", "claim_class": "job",
			"target_id": "job-3", "claimant_id": "worker-a",
			"eligible": true, "expected_version": 0},
	])
	var stale: Dictionary = o.claim_tick(14, [
		{"claim_id": "c10", "claim_class": "job",
			"target_id": "job-3", "claimant_id": "worker-b",
			"eligible": true, "expected_version": 0},
	])
	if str(stale["results"][0].get("standing", "")) \
			!= "loser_rescan_next_tick" \
			or str(o.holder_of("job", "job-3")) != "worker-a":
		fails += 1; lines.append("stale claim %s" % str(stale))
	# Stealing in the claim tick is refused; after the
	# tick it delegates to its owners, holder intact.
	if str(o.attempt_steal(14, "job", "job-3", "worker-b").get(
			"standing", "")) != "rejected_same_tick_steal" \
			or str(o.attempt_steal(15, "job", "job-3",
				"worker-b").get("standing", "")) \
				!= "delegated_after_settle" \
			or str(o.holder_of("job", "job-3")) != "worker-a":
		fails += 1; lines.append("steal timing")
	# Save and reload between scan and claim, then
	# replay a settled claim id: exactly 1 holder.
	var restored = M.new()
	restored.load_state(o.save_state())
	var replay: Dictionary = restored.claim_tick(16, [
		{"claim_id": "c9", "claim_class": "job",
			"target_id": "job-3", "claimant_id": "worker-a",
			"eligible": true, "expected_version": 0},
	])
	if str(restored.holder_of("job", "job-3")) != "worker-a" \
			or not bool(replay["results"][0].get(
				"replayed", false)) \
			or str(restored.consume_input("item-1", "job-7").get(
				"standing", "")) != "rejected_already_consumed":
		fails += 1; lines.append("save reload replay")
	var legs: Array = M.fixture_legs()
	if legs.size() != 3:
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
		"res://scripts/job_claim_atomicity.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("VERIFY-39.24-18-19-concurrency"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: host 18, 18.11, 18.14, 18.18.
	if not load("res://scripts/jobs_list_shell.gd").validate().is_empty():
		fails += 1; lines.append("host 18 validate")
	if not load("res://scripts/blocked_job_arbitration.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.11 validate")
	if not load("res://scripts/claim_stealing.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.14 validate")
	if not load("res://scripts/job_participant_identity.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.18 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-39.24-18-19-concurrency") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-39.24-18-19-concurrency"))
	if reg.count("ID: VERIFY-31.11-blocked-arbitration") != 1:
		fails += 1; lines.append("host 18.11 register row count %d" % reg.count("ID: VERIFY-31.11-blocked-arbitration"))
	if fails == 0:
		print("Prompt 18.19 gate PASS PARTIAL fails=0 claim_classes=3 claimant_sets=8 rows=24 impossible=4 hazards=3 surfaces=4")
	else:
		print("Prompt 18.19 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
