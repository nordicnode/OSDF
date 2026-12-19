extends SceneTree
## Prompt 19.41 gate PARTIAL naming
## VERIFY-38.01-kitchen-distribution (and template owner
## 70.30). Identical kitchen jobs under pinned seeds: some
## run to completion, twins are cancelled, reissued, split
## and reloaded; outcomes stay in support and reroll
## behaviour matches the rows. Negative controls included,
## never a single undisturbed happy path alone.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/kitchen_yield_distribution.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 720:
		fails += 1; print("census ", O.census().size())
	var t: Dictionary = O.tuple_for("quality_tier", "cook",
		"expert", "fresh", "small")
	for k in ["outcome", "host", "distribution_family",
			"support", "endpoints", "weights",
			"weighting_inputs", "seed_source",
			"stream_identity", "roll_moment",
			"reroll_surfaces", "continuity",
			"streak_variance_bounds", "degenerate_extremes",
			"visible_odds", "internal_state", "verify_row",
			"label", "template_owner"]:
		if not t.has(k) or str(t[k]) == "":
			fails += 1; print("tuple missing ", k)
	if str(t["verify_row"]) != "VERIFY-38.01-kitchen-distribution" \
			or str(t["support"]) != "[0, 5] integer tiers" \
			or str(t["distribution_family"]).find("WeightedTable") < 0:
		fails += 1; print("quality row ", t)
	# Degenerate yield/seed rows carry the raw PRODUCT:100 pin.
	var y: Dictionary = O.tuple_for("yield_count", "brew",
		"unskilled", "ordinary", "single")
	if str(y["distribution_family"]).find("Degenerate") < 0 \
			or str(y["weights"]).find("PRODUCT:100") < 0:
		fails += 1; print("yield row ", y)
	# Impossible combinations print as impossible.
	for args in [["quality_tier", "mill", "expert", "fresh",
				"single"],
			["quality_tier", "render", "expert", "fresh",
				"single"],
			["seed_byproduct", "cook", "expert", "fresh",
				"single"],
			["yield_count", "cook", "expert", "rotten",
				"single"]]:
		var r: Dictionary = O.tuple_for(args[0], args[1],
			args[2], args[3], args[4])
		if not bool(r["impossible"]):
			fails += 1; print("not impossible ", args)
	if not O.tuple_for("nope", "cook", "expert", "fresh",
			"single").is_empty():
		fails += 1; print("unknown not refused")
	# Pinned-seed twin: undisturbed completion.
	var stream: Dictionary = O.new_stream(1941)
	var job: Dictionary = O.begin_job("j1", "cook", "expert",
		"fresh", 4)
	if int(stream["draws"]) != 0:
		fails += 1; print("draw taken at creation")
	var done: Dictionary = O.complete_job(stream, job)
	var q1 := int(done["job"]["outcome"]["quality_tier"])
	if not bool(done["ok"]) or q1 < 0 or q1 > 5 \
			or int(done["stream"]["draws"]) != 1:
		fails += 1; print("completion ", done)
	# Cancel/reissue twin: no draw consumed, reissued job
	# completing first draws identically -- nothing to farm.
	var s2: Dictionary = O.new_stream(1941)
	var j2: Dictionary = O.begin_job("j2", "cook", "expert",
		"fresh", 4)
	var cancelled: Dictionary = O.cancel_job(s2, j2)
	if not bool(cancelled["ok"]) \
			or int(cancelled["stream"]["draws"]) != 0 \
			or int(cancelled["stream"]["state"]) != 1941:
		fails += 1; print("cancel consumed draw ", cancelled)
	var reissued: Dictionary = O.begin_job("j2b", "cook",
		"expert", "fresh", 4)
	var done2: Dictionary = O.complete_job(
		cancelled["stream"], reissued)
	if int(done2["job"]["outcome"]["quality_tier"]) != q1:
		fails += 1; print("reissue rerolled ", done2, " vs ", q1)
	# Repeated cancel/reissue cycles never change the outcome.
	var s3: Dictionary = O.new_stream(1941)
	for i in 10:
		var jj: Dictionary = O.begin_job("jx" + str(i), "cook",
			"expert", "fresh", 4)
		s3 = O.cancel_job(s3, jj)["stream"]
	var done3: Dictionary = O.complete_job(s3,
		O.begin_job("jfinal", "cook", "expert", "fresh", 4))
	if int(done3["job"]["outcome"]["quality_tier"]) != q1:
		fails += 1; print("cancel farming ", done3)
	# Committed outcome: cancel refused, recomplete refused,
	# outcome stands (no-reroll).
	var late_cancel: Dictionary = O.cancel_job(
		done["stream"], done["job"])
	var redo: Dictionary = O.complete_job(done["stream"],
		done["job"])
	if bool(late_cancel["ok"]) or bool(redo["ok"]) \
			or int(late_cancel["job"]["outcome"]
				["quality_tier"]) != q1:
		fails += 1; print("committed redraw ", late_cancel, redo)
	# Reload twins: save before completion, reload, complete
	# identically; save after completion preserves outcome.
	var saved_pre: Dictionary = O.serialize(
		O.new_stream(1941),
		[O.begin_job("jr", "cook", "expert", "fresh", 4)])
	var loaded: Dictionary = O.deserialize(saved_pre)
	var done_reload: Dictionary = O.complete_job(
		loaded["stream"], loaded["jobs"][0])
	if int(done_reload["job"]["outcome"]["quality_tier"]) != q1:
		fails += 1; print("reload rerolled ", done_reload)
	var saved_post: Dictionary = O.serialize(done["stream"],
		[done["job"]])
	var loaded_post: Dictionary = O.deserialize(saved_post)
	if int(loaded_post["jobs"][0]["outcome"]
			["quality_tier"]) != q1:
		fails += 1; print("reload lost outcome ", loaded_post)
	# Split batch: parts must sum; each sub-job draws once
	# in stream order, yields stay degenerate per 19.36.
	var big_job: Dictionary = O.begin_job("jbig", "brew",
		"competent", "ordinary", 10)
	var split: Dictionary = O.split_job(big_job, [4, 6])
	if not bool(split["ok"]) or split["sub_jobs"].size() != 2:
		fails += 1; print("split ", split)
	if bool(O.split_job(big_job, [4, 5])["ok"]) \
			or bool(O.split_job(big_job, [0, 10])["ok"]):
		fails += 1; print("bad split accepted")
	var ss: Dictionary = O.new_stream(777)
	var qualities: Array = []
	for sub in split["sub_jobs"]:
		var r: Dictionary = O.complete_job(ss, sub)
		ss = r["stream"]
		qualities.append(int(r["job"]["outcome"]
			["quality_tier"]))
	if int(ss["draws"]) != 2:
		fails += 1; print("split draws ", ss, qualities)
	# Non-quality transformations consume no draw.
	var mill_done: Dictionary = O.complete_job(
		O.new_stream(5),
		O.begin_job("jm", "mill", "expert", "fresh", 3))
	if int(mill_done["stream"]["draws"]) != 0 \
			or int(mill_done["job"]["outcome"]
				["quality_tier"]) != -1 \
			or int(mill_done["job"]["outcome"]
				["spoilage_units"]) != 0:
		fails += 1; print("mill drew ", mill_done)
	# Rotten and unknown jobs refused at begin.
	if bool(O.begin_job("jr2", "cook", "expert", "rotten",
			1)["ok"]) \
			or bool(O.begin_job("", "cook", "expert",
				"fresh", 1)["ok"]) \
			or bool(O.begin_job("jr3", "cook", "expert",
				"fresh", 0)["ok"]):
		fails += 1; print("bad job accepted")
	# Support/streak/distribution sanity over a long pinned
	# run: every tier in [0,5], unskilled never tier 5
	# (zero weight), legendary mean beats unskilled mean,
	# frequencies near printed weights.
	for skill in ["unskilled", "legendary"]:
		var st: Dictionary = O.new_stream(424242)
		var counts := [0, 0, 0, 0, 0, 0]
		var n := 4000
		for i in n:
			var r: Dictionary = O.complete_job(st,
				O.begin_job("s" + str(i), "cook", skill,
					"fresh", 1))
			st = r["stream"]
			var q := int(r["job"]["outcome"]["quality_tier"])
			if q < 0 or q > 5:
				fails += 1; print("out of support ", q)
				break
			counts[q] += 1
		var mean := 0.0
		for i in 6:
			mean += float(i * counts[i]) / float(n)
		if skill == "unskilled" and (counts[5] != 0
				or mean < 0.3 or mean > 0.7):
			fails += 1; print("unskilled dist ", counts, mean)
		if skill == "legendary" and (mean < 2.3 or mean > 2.8
				or counts[5] == 0):
			fails += 1; print("legendary dist ", counts, mean)
	# Wiring: kitchen shell delegates distribution to owner.
	var KP = load("res://scripts/kitchen_permissions.gd")
	var wired: Dictionary = KP.transform_distribution(
		"quality_tier", "cook", "expert", "fresh", "small")
	if str(wired.get("verify_row", "")) \
			!= "VERIFY-38.01-kitchen-distribution":
		fails += 1; print("wiring ", wired)
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-38.01-kitchen-distribution") != 1:
		fails += 1; print("register count")
	print("PROMPT19_41_GATE ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails > 0 else 0)
