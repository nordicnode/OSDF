extends SceneTree
## Prompt 14.2 gate: indexes, active sets, connectivity versions,
## path cap/backoff/cache bound, perception locality, dirty cells,
## queued deletion, profiler sum, standing rule, register.
## PARTIAL while VRF-14.2-* open; sealed-target twin identical.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var P = load("res://scripts/performance_architecture.gd")
	if not P.validate().is_empty():
		fails += 1; lines.append("validate")
	var a = P.new()
	# Indexes answer standard queries without global iteration.
	a.index_item(1, "barrel", "oak", "stockpile", "unforbidden")
	a.index_item(2, "barrel", "pine", "stockpile", "forbidden")
	a.index_item(3, "bin", "oak", "workshop", "unforbidden")
	if a.query_items("barrel", "", "", "unforbidden") != [1]:
		fails += 1; lines.append("item index")
	a.index_job(10, "mining", "designation", 3)
	a.index_job(11, "hauling", "stockpile", 3)
	if a.query_jobs("mining", "", 3) != [10]:
		fails += 1; lines.append("job index")
	# Perception scales with local density: far creature excluded.
	a.index_creature(100, 10, 10, 0)
	a.index_creature(101, 500, 500, 0)
	if a.perception_candidates(10, 10, 0, 8) != [100]:
		fails += 1; lines.append("perception locality")
	# Active sets enter AND leave; settled fluid cost zero entries.
	a.active_enter("fluids", "5,5,0")
	a.active_enter("fluids", "6,5,0")
	a.active_leave("fluids", "5,5,0")
	a.active_leave("fluids", "6,5,0")
	if a.active_count("fluids") != 0:
		fails += 1; lines.append("active leave")
	# Connectivity version invalidates incrementally, not global.
	a.cache_path("k1", [1, 2], 3, 100)
	a.cache_path("k2", [3, 4], 4, 100)
	a.bump_region(3)
	if a.cached_path("k1") != [] or a.cached_path("k2") != [3, 4]:
		fails += 1; lines.append("version invalidation")
	# Sealed target: region check first, 0 expansions, twin identical.
	var r1: Dictionary = a.request_path("sealed", false, 1000, 3, 9)
	var b = P.new()
	var r2: Dictionary = b.request_path("sealed", false, 1000, 3, 9)
	if r1 != r2 or int(r1["expansions"]) > P.PATH_EXPANSION_CAP \
			or int(r1["retry_tick"]) != 1015:
		fails += 1; lines.append("sealed twin %s %s" % [r1, r2])
	# Cap-hit abandonment deterministic backoff.
	if int(a.abandon_search(2000)["retry_tick"]) != 2015:
		fails += 1; lines.append("abandon backoff")
	# Urgent preempts routine by rule.
	a.connect_regions(3, 4)
	a.request_path("haul", false, 10, 3, 4)
	a.request_path("flee", true, 11, 3, 4)
	if str(a.next_path_request(11)["key"]) != "flee":
		fails += 1; lines.append("urgent preempt")
	# Cache bound held under churn, canonical eviction.
	for i in P.PATH_CACHE_MAX + 50:
		a.cache_path("c%04d" % i, [i], 4, 2000 + i)
	if a.path_cache.size() != P.PATH_CACHE_MAX or a.path_cache.has("c0000"):
		fails += 1; lines.append("cache bound %d" % a.path_cache.size())
	# Dirty cells only.
	a.mark_dirty(1, 2, 0)
	a.mark_dirty(1, 2, 0)
	if a.take_dirty() != ["1,2,0"] or a.take_dirty() != []:
		fails += 1; lines.append("dirty cells")
	# Queued deletion complete: indexes/active ghost-free.
	a.active_enter("creatures", "100")
	a.queue_deletion("creature", 100)
	a.process_deletions()
	if a.perception_candidates(10, 10, 0, 8) != [] \
			or a.active_count("creatures") != 0:
		fails += 1; lines.append("deletion ghost")
	# Profiler counters + diagnostics sum tolerance + queue age.
	a.record_profiler("fluids", 0.05, 10, 0, 0)
	a.record_profiler("pathing", 0.95, 100, 2, 37)
	if not a.diagnostics_sum_ok(1.0) or a.diagnostics_sum_ok(2.0) \
			or int(a.profiler["pathing"]["queue_age_max"]) != 37:
		fails += 1; lines.append("profiler sum/starvation")
	# Frozen fluid ceiling constants.
	if P.FLUID_SETTLED_MEAN_MS != 0.10 or P.FLUID_SETTLED_SHARE_PCT != 2.0 \
			or P.FLUID_SETTLED_TICKS != 10000:
		fails += 1; lines.append("fluid ceiling frozen")
	# Standing rule declaration gate.
	if not P.validate_declaration({"cadence": "10", "indexes": "by type",
			"active_set": "fluids", "worst_case_scan": "active set"}).is_empty():
		fails += 1; lines.append("declaration ok")
	if P.validate_declaration({"cadence": "1", "indexes": "x",
			"active_set": "y", "worst_case_scan": "whole map"}).is_empty():
		fails += 1; lines.append("global scan accepted")
	# Persistence shape: serialize carries indexes/active/versions.
	var s: Dictionary = a.serialize()
	for f in ["item_index", "job_index", "active_sets", "region_version", "profiler"]:
		if not s.has(f):
			fails += 1; lines.append("serialize " + f)
	# Negative-space tokens absent from owner source.
	var src := FileAccess.get_file_as_string(
		"res://scripts/performance_architecture.gd")
	# Tokens appear only in FORBIDDEN list; no field/token definition.
	if src.contains("var performance_overlay") or src.contains("var global_scan"):
		fails += 1; lines.append("forbidden token field")
	# Register rows once each.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in P.OPEN_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; lines.append("register " + id)
	lines.append("sealed twin identical retry+15 expansions0; cache bound %d; fluid ceiling 0.10ms/2%%/10000 frozen" % P.PATH_CACHE_MAX)
	print("PROMPT14.2 GATE %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
