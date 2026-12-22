extends SceneTree
## Prompt 18.22 gate PARTIAL: job outcome
## attribution. 5 outcome classes crossed with 5
## contributors and 4 shared-work splits gives
## 100 rows, 5 impossible printed, with the full
## Prompt 70.37 tuple cited and host Prompt 18.21
## cited, never restated. Genuine anchors: item
## quality primary factors are creator skill and
## materials, masterworks cap at a 1 in 3 chance,
## raw materials have no quality except cloth,
## core quality is distinct from total quality,
## destroying or stealing a masterwork may give
## its maker an unhappy thought while eating a
## masterwork meal and dismantling a masterwork
## building do not, a designed building is built
## by architect then mason, carpenter or
## metalsmith with total quality from both
## skills as 2 added values, experience is given
## per use with more for quality items, and a job
## cancellation is announced with a stated reason
## while dismantling the wagon cancels a hauler
## job as misplaced with the item remaining.
## Engine legs attribute masterpiece, ordinary,
## failed, cancelled and botched outcomes, split
## shared and resumed work, grant skill by
## fraction, break and cap chains, correct by
## supersession and decay blame, with non-rowed
## contributors, double counts, hauler blame,
## orderer craftsmanship, over-long chains,
## no-cause confusion and reload as negative
## controls. Attribution rulings are interim
## behind the 1 open verification row; PARTIAL,
## no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/job_outcome_attribution.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["outcomes"]) != 5 \
			or int(c["contributors"]) != 5 \
			or int(c["shared_splits"]) != 4 \
			or int(c["rows"]) != 100 \
			or int(c["impossible_rows"]) != 5 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5 \
			or str(c["host_owner"]) != "18.21" \
			or str(c["template_owner"]) != "70.37" \
			or int(c["chain_cutoff"]) != 3 \
			or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	var outcomes := ["masterpiece",
		"ordinary_completion", "failed_construction",
		"cancelled_haul", "botched_task"]
	var contributors := ["worker", "orderer",
		"material", "interruption", "environment"]
	var splits := ["solo", "resumed_second_worker",
		"shared_multi_worker", "designer_builder_pair"]
	for oc in outcomes:
		for ct in contributors:
			for sp in splits:
				var r: Dictionary = M.row(oc, ct, sp)
				if r.is_empty() or not bool(r["interim"]) \
						or r["verify"] != ["VERIFY-42.24-18-22-causality"] \
						or str(r["host_cited"]) != "18.21" \
						or str(r["template_cited"]) != "70.37" \
						or r["neighbours_cited"] != ["18.15", "18.18", "18.19"] \
						or r["registers_cited"] != ["140.22", "444.19"]:
					fails += 1
					lines.append("row " + oc + "/" + ct)
	if str(M.row("cancelled_haul", "worker",
			"designer_builder_pair")["verdict"]) \
			!= "impossible" \
			or str(M.row("masterpiece", "worker",
			"solo")["verdict"]) != "rowed" \
			or str(M.row("failed_construction",
			"environment",
			"designer_builder_pair")["verdict"]) \
			!= "rowed":
		fails += 1; lines.append("row verdicts")
	if not M.row("unknown", "worker", "solo").is_empty() \
			or not M.row("masterpiece", "unknown",
			"solo").is_empty():
		fails += 1; lines.append("unknown row")
	var hazards: Array = M.hazard_rows()
	if hazards.size() != 4:
		fails += 1; lines.append("hazards size")
	for h in hazards:
		if str(h["ruling"]) != "repaired" \
				or not bool(h["interim"]):
			fails += 1
			lines.append("hazard " + str(h["hazard"]))
	var o = M.new()
	# Masterpiece: worker skill takes the quality
	# credit, material its printed share only, the
	# orderer ordering credit only. Material whole
	# credit, orderer craftsmanship and a non-rowed
	# contributor are all refused.
	var mp: Dictionary = o.record_outcome("mp-1",
		"masterpiece", [
			{"recipient": "smith-a", "role": "worker",
				"share": 0.8},
			{"recipient": "steel", "role": "material",
				"share": 0.2}])
	if str(mp["standing"]) != "attributed" \
			or str(mp["display"]) != "attributed":
		fails += 1; lines.append("masterpiece %s" % str(mp))
	if str(o.record_outcome("mp-2", "masterpiece", [
			{"recipient": "steel", "role": "material",
				"share": 1.0}])["standing"]) \
			!= "refused_material_whole_credit":
		fails += 1; lines.append("material whole credit")
	if str(o.record_outcome("mp-3", "masterpiece", [
			{"recipient": "noble-a", "role": "orderer",
				"kind": "craftsmanship",
				"share": 1.0}])["standing"]) \
			!= "refused_orderer_craftsmanship":
		fails += 1; lines.append("orderer craftsmanship")
	if str(o.record_outcome("mp-4", "masterpiece", [
			{"recipient": "bystander",
				"role": "bystander",
				"share": 1.0}])["standing"]) \
			!= "refused_non_rowed":
		fails += 1; lines.append("non-rowed contributor")
	# Shared work: resumed second worker splits by
	# fraction summing to 1; a whole outcome for
	# every participant is refused double-counted,
	# and an undercount is refused too.
	var shared: Dictionary = o.record_outcome("ord-1",
		"ordinary_completion", [
			{"recipient": "mason-a", "role": "worker",
				"share": 0.4},
			{"recipient": "mason-b", "role": "worker",
				"share": 0.6}])
	if str(shared["standing"]) != "attributed":
		fails += 1; lines.append("shared %s" % str(shared))
	if str(o.record_outcome("ord-2",
			"ordinary_completion", [
			{"recipient": "mason-a", "role": "worker",
				"share": 1.0},
			{"recipient": "mason-b", "role": "worker",
				"share": 1.0}])["standing"]) \
			!= "refused_double_count":
		fails += 1; lines.append("double count")
	if str(o.record_outcome("ord-3",
			"ordinary_completion", [
			{"recipient": "mason-a", "role": "worker",
				"share": 0.5}])["standing"]) \
			!= "refused_undercount":
		fails += 1; lines.append("undercount")
	# Skill follows contribution actually made,
	# including part-done work abandoned at
	# interruption, capped at the rowed total.
	var sk1: Dictionary = o.grant_skill("ord-1",
		"mason-a", 0.4, 60.0)
	var sk2: Dictionary = o.grant_skill("ord-1",
		"mason-b", 0.6, 60.0)
	if absf(float(sk1["xp"]) - 24.0) > 0.001 \
			or absf(float(sk2["xp"]) - 36.0) > 0.001 \
			or absf(float(sk2["skill_total"]) - 1.0) \
			> 0.001:
		fails += 1; lines.append("skill split")
	if str(o.grant_skill("ord-1", "mason-c", 0.5,
			60.0)["standing"]) \
			!= "refused_double_count":
		fails += 1; lines.append("skill double count")
	# Failed construction: design, material and
	# execution blame are distinct shares.
	var fc: Dictionary = o.record_outcome("fc-1",
		"failed_construction", [
			{"recipient": "architect-a",
				"role": "designer", "share": 0.3},
			{"recipient": "block-1",
				"role": "material", "share": 0.2},
			{"recipient": "mason-a", "role": "builder",
				"share": 0.5}])
	if str(fc["standing"]) != "attributed":
		fails += 1; lines.append("failed construction")
	# Cancelled haul: blame lands on the cancelling
	# cause, never the interrupted hauler.
	var ch: Dictionary = o.record_outcome("ch-1",
		"cancelled_haul", [
			{"recipient": "hostile creature",
				"role": "interruption",
				"share": 1.0}])
	if str(ch["standing"]) != "attributed":
		fails += 1; lines.append("cancelled haul")
	if str(o.record_outcome("ch-2", "cancelled_haul", [
			{"recipient": "hauler-a", "role": "worker",
				"share": 1.0}])["standing"]) \
			!= "refused_hauler_blame":
		fails += 1; lines.append("hauler blame")
	# Botched task: worker, material and
	# environment partition, chain at the cutoff.
	var bt: Dictionary = o.record_outcome("bt-1",
		"botched_task", [
			{"recipient": "cutter-a", "role": "worker",
				"share": 0.5},
			{"recipient": "axe-1", "role": "material",
				"share": 0.2},
			{"recipient": "rain", "role": "environment",
				"share": 0.3}],
		["order", "work", "botch"])
	if str(bt["standing"]) != "attributed" \
			or int(bt["chain_length"]) != 3 \
			or bool(bt["chain_broke"]):
		fails += 1; lines.append("botched %s" % str(bt))
	# Chain discipline: past the cutoff is refused;
	# an intervening agent breaks and truncates it.
	if str(o.record_outcome("bt-2", "botched_task", [
			{"recipient": "cutter-a", "role": "worker",
				"share": 1.0}],
			["a", "b", "c", "d"])["standing"]) \
			!= "refused_chain_cutoff":
		fails += 1; lines.append("chain cutoff")
	var broke: Dictionary = o.record_outcome("bt-3",
		"botched_task", [
			{"recipient": "rain", "role": "environment",
				"share": 1.0}],
		["order", "intervening:flood", "later",
			"later still"])
	if str(broke["standing"]) != "attributed" \
			or not bool(broke["chain_broke"]) \
			or int(broke["chain_length"]) != 2:
		fails += 1; lines.append("chain break %s" % str(broke))
	# No-cause, unknown and missing data are 3
	# distinct forms and never display alike.
	var nc: Dictionary = o.record_outcome("nc-1",
		"ordinary_completion", [], [],
		"explicit_no_cause")
	var un: Dictionary = o.record_outcome("un-1",
		"botched_task", [], [], "unknown")
	if str(nc["display"]) != "no cause" \
			or str(un["display"]) != "cause unknown" \
			or str(o.record_outcome("nc-2",
				"ordinary_completion", [
				{"recipient": "mason-a",
					"role": "worker",
					"share": 1.0}], [],
				"explicit_no_cause")["standing"]) \
			!= "refused_no_cause_shares" \
			or str(o.record_outcome("un-2",
				"botched_task", [], [],
				"")["standing"]) \
			!= "refused_missing_data":
		fails += 1; lines.append("cause markings")
	# Consumers agree: records, panels and legends
	# read the 1 current split identically.
	var rec: Dictionary = o.read_attribution("mp-1",
		"records")
	var pan: Dictionary = o.read_attribution("mp-1",
		"panels")
	var leg: Dictionary = o.read_attribution("mp-1",
		"legends")
	if rec["entries"] != pan["entries"] \
			or pan["entries"] != leg["entries"] \
			or int(rec["version"]) != 1:
		fails += 1; lines.append("consumers disagree")
	# Correction by supersession: version advances,
	# predecessor named, consumers read the new
	# split; a double-counted correction is refused.
	if str(o.correct_attribution("mp-1", [
			{"recipient": "smith-a", "role": "worker",
				"share": 1.0},
			{"recipient": "steel", "role": "material",
				"share": 0.5}])["standing"]) \
			!= "refused_double_count":
		fails += 1; lines.append("correction double count")
	var corr: Dictionary = o.correct_attribution("mp-1", [
		{"recipient": "smith-a", "role": "worker",
			"share": 0.9},
		{"recipient": "steel", "role": "material",
			"share": 0.1}])
	if str(corr["standing"]) != "corrected" \
			or int(corr["version"]) != 2 \
			or str(corr["supersedes"]) != "mp-1-v1" \
			or int(o.read_attribution("mp-1",
				"legends")["version"]) != 2:
		fails += 1; lines.append("correction %s" % str(corr))
	# Decay: blame decays as rowed, maker credit
	# does not, and decayed blame never revives
	# across save and reload. No-cause marking and
	# unknown survive distinctly.
	o.age_attribution("bt-1", 100000)
	o.age_attribution("mp-1", 100000)
	if not bool(o.read_attribution("bt-1",
			"records")["blame_decayed"]) \
			or bool(o.read_attribution("mp-1",
			"records")["blame_decayed"]):
		fails += 1; lines.append("decay")
	var restored = M.new()
	restored.load_state(o.save_state())
	if not bool(restored.read_attribution("bt-1",
			"panels")["blame_decayed"]) \
			or str(restored.read_attribution("nc-1",
			"records")["display"]) != "no cause" \
			or str(restored.read_attribution("un-1",
			"records")["display"]) \
			!= "cause unknown" \
			or int(restored.read_attribution("mp-1",
			"legends")["version"]) != 2 \
			or restored.read_attribution("mp-1",
			"records")["entries"] \
			!= o.read_attribution("mp-1",
			"records")["entries"]:
		fails += 1; lines.append("save reload attribution")
	var legs: Array = M.fixture_legs()
	if legs.size() != 5:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg2 in legs:
		if str(leg2["fixture_cited"]) != "6.14" \
				or bool(leg2["listed_in_start_playing"]) \
				or bool(leg2["writes_gamelog_legends_records"]) \
				or not bool(leg2["outside_data_save"]) \
				or str(leg2["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg2["negative_assertions"] as Array).size() != 8:
			fails += 1
			lines.append("fixture leg " + str(leg2["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/job_outcome_attribution.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("VERIFY-42.24-18-22-causality"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 18.21 lifecycle host and
	# 18.19 claim atomicity. Host 18.21 is cited by
	# owner id.
	if not load("res://scripts/job_lifecycle_transitions.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.21 validate")
	if not load("res://scripts/job_claim_atomicity.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 18.19 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-42.24-18-22-causality") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-42.24-18-22-causality"))
	if fails == 0:
		print("Prompt 18.22 gate PASS PARTIAL fails=0 outcomes=5 contributors=5 splits=4 rows=100 impossible=5 hazards=4")
	else:
		print("Prompt 18.22 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
