class_name PerformanceArchitecture
extends RefCounted
## Prompt 14.2 sole owner: indexes, active sets, connectivity
## versioning, budgeted path queue/cache, perception locality,
## dirty-cell rendering contract, queued deletion, profiler
## counters, standing rule. Budgets cite SchedulerBudgets
## (14.17) and deferral cites 14.6; no rival budget table.
## Exact-DF check: no genuine 0.47.05 file/capture exposes
## internal indexes/budgets; ceilings project-chosen non-classic,
## report-only off 14.13 reference profile. Classic slows
## honestly; deliberate FPS death never simulated.

const INTERIM := "candidate project-chosen non-classic"
const OPEN_IDS: Array[String] = [
	"VRF-14.2-expansion-cap", "VRF-14.2-path-cache-bound",
	"VRF-14.2-fluid-ceiling-profile", "VRF-14.2-index-coverage",
]
# a-C16 printed table (interim project-chosen values in print).
const PATH_EXPANSION_CAP := 4096 # nodes per search, named constant
const PATH_RETRY_BACKOFF_TICKS := 15 # deterministic, never wall-clock
const PATH_CACHE_MAX := 1024 # entries, canonical eviction below
const REGION_CHECK_COST := 1 # work units, before any search
# Frozen Check ceiling (a-C6): settled fluid mean, 14.13 profile only.
const FLUID_SETTLED_MEAN_MS := 0.10
const FLUID_SETTLED_SHARE_PCT := 2.0
const FLUID_SETTLED_TICKS := 10000
const DIAGNOSTICS_TOLERANCE_PCT := 5.0
const DIAGNOSTICS_TOLERANCE_MS := 0.1
const SPATIAL_BUCKET := 16 # tiles per creature bucket edge
const STANDING_RULE := "new system declares cadence, indexes, active set, worst-case scan before acceptance; no global scans, no optimise-later"
const FORBIDDEN_TOKENS: Array[String] = [
	"performance_overlay", "global_scan",
]
const ACTIVE_KINDS: Array[String] = [
	"fluids", "temperature", "fire", "contaminants", "plants", "creatures",
]

var item_index: Dictionary = {} # "type|material|location|claim" -> {id:true}
var job_index: Dictionary = {} # "labor|source|region" -> {id:true}
var creature_buckets: Dictionary = {} # "x,y,z" bucket -> {id:true}
var active_sets: Dictionary = {} # kind -> {key:true}
var region_version: Dictionary = {} # region -> int
var path_cache: Dictionary = {} # key -> {path, region, version, tick}
var path_queue: Array = [] # {key, urgent, enqueued_tick, retry_tick}
var deletion_queue: Array = [] # {kind, id}
var profiler: Dictionary = {} # subsystem -> {ms, items, deferrals, queue_age_max}
var dirty_cells: Dictionary = {} # "x,y,z" -> true

func _init() -> void:
	for k in ACTIVE_KINDS:
		active_sets[k] = {}

static func _bucket(x: int, y: int, z: int) -> String:
	return "%d,%d,%d" % [floori(float(x) / SPATIAL_BUCKET),
		floori(float(y) / SPATIAL_BUCKET), z]

func index_item(id: int, type_: String, material: String,
		location: String, claim: String) -> void:
	var key := "%s|%s|%s|%s" % [type_, material, location, claim]
	if not item_index.has(key):
		item_index[key] = {}
	item_index[key][id] = true

func query_items(type_: String, material: String, location: String,
		claim: String) -> Array:
	# Index query only; never iterates every item. Empty field = any
	# within indexed keys (key-space scan, not world scan).
	var out: Array = []
	for key in item_index.keys():
		var p: PackedStringArray = str(key).split("|")
		if (type_ == "" or p[0] == type_) and (material == "" or p[1] == material) \
				and (location == "" or p[2] == location) \
				and (claim == "" or p[3] == claim):
			out.append_array(item_index[key].keys())
	out.sort()
	return out

func index_job(id: int, labor: String, source: String, region: int) -> void:
	var key := "%s|%s|%d" % [labor, source, region]
	if not job_index.has(key):
		job_index[key] = {}
	job_index[key][id] = true

func query_jobs(labor: String, source: String, region: int) -> Array:
	var out: Array = []
	for key in job_index.keys():
		var p: PackedStringArray = str(key).split("|")
		if (labor == "" or p[0] == labor) and (source == "" or p[1] == source) \
				and (region < 0 or int(p[2]) == region):
			out.append_array(job_index[key].keys())
	out.sort()
	return out

func index_creature(id: int, x: int, y: int, z: int) -> void:
	var b := _bucket(x, y, z)
	if not creature_buckets.has(b):
		creature_buckets[b] = {}
	creature_buckets[b][id] = true

func perception_candidates(x: int, y: int, z: int, radius: int) -> Array:
	# Local density only: buckets overlapping radius, never population.
	var out: Array = []
	var lo := _bucket(x - radius, y - radius, z).split(",")
	var hi := _bucket(x + radius, y + radius, z).split(",")
	for bx in range(int(lo[0]), int(hi[0]) + 1):
		for by in range(int(lo[1]), int(hi[1]) + 1):
			var b := "%d,%d,%d" % [bx, by, z]
			if creature_buckets.has(b):
				out.append_array(creature_buckets[b].keys())
	out.sort()
	return out

func active_enter(kind: String, key: String) -> void:
	if active_sets.has(kind):
		active_sets[kind][key] = true

func active_leave(kind: String, key: String) -> void:
	if active_sets.has(kind):
		active_sets[kind].erase(key) # leaving as careful as entering

func active_count(kind: String) -> int:
	return active_sets.get(kind, {}).size()

func bump_region(region: int) -> int:
	region_version[region] = int(region_version.get(region, 0)) + 1
	return int(region_version[region])

func cache_path(key: String, path: Array, region: int, tick: int) -> void:
	path_cache[key] = {"path": path, "region": region,
		"version": int(region_version.get(region, 0)), "tick": tick}
	# Canonical eviction: oldest tick, then path key. Never wall-clock.
	while path_cache.size() > PATH_CACHE_MAX:
		var worst := ""
		var worst_tick := 0
		for k in path_cache.keys():
			var t := int(path_cache[k]["tick"])
			if worst == "" or t < worst_tick or (t == worst_tick and str(k) < worst):
				worst = str(k)
				worst_tick = t
		path_cache.erase(worst)

func cached_path(key: String) -> Array:
	if not path_cache.has(key):
		return []
	var e: Dictionary = path_cache[key]
	# Version invalidation, not global flush.
	if int(e["version"]) != int(region_version.get(int(e["region"]), 0)):
		path_cache.erase(key)
		return []
	return e["path"]

func request_path(key: String, urgent: bool, tick: int,
		from_region: int, to_region: int) -> Dictionary:
	# Unreachable bound: connectivity region check before search.
	if from_region != to_region and not _regions_connected(from_region, to_region):
		return {"status": "unreachable", "cost": REGION_CHECK_COST,
			"expansions": 0, "retry_tick": tick + PATH_RETRY_BACKOFF_TICKS}
	path_queue.append({"key": key, "urgent": urgent,
		"enqueued_tick": tick, "retry_tick": tick})
	return {"status": "queued", "cost": REGION_CHECK_COST}

var _connected: Dictionary = {}
func connect_regions(a: int, b: int) -> void:
	_connected["%d|%d" % [mini(a, b), maxi(a, b)]] = true
func _regions_connected(a: int, b: int) -> bool:
	return bool(_connected.get("%d|%d" % [mini(a, b), maxi(a, b)], false))

func next_path_request(tick: int) -> Dictionary:
	# Urgent (flee/combat) preempts routine by rule; then enqueue tick,
	# then key. Deterministic, no wall-clock luck.
	var best := -1
	for i in path_queue.size():
		var r: Dictionary = path_queue[i]
		if int(r["retry_tick"]) > tick:
			continue
		if best < 0:
			best = i
			continue
		var b: Dictionary = path_queue[best]
		if bool(r["urgent"]) != bool(b["urgent"]):
			if bool(r["urgent"]):
				best = i
		elif int(r["enqueued_tick"]) < int(b["enqueued_tick"]) \
				or (int(r["enqueued_tick"]) == int(b["enqueued_tick"]) \
				and str(r["key"]) < str(b["key"])):
			best = i
	if best < 0:
		return {}
	return path_queue.pop_at(best)

func abandon_search(tick: int) -> Dictionary:
	# Cap-hit semantics: fails, deterministic retry/backoff in ticks.
	return {"status": "abandoned", "expansions": PATH_EXPANSION_CAP,
		"retry_tick": tick + PATH_RETRY_BACKOFF_TICKS}

func queue_deletion(kind: String, id: int) -> void:
	deletion_queue.append({"kind": kind, "id": id})

func process_deletions() -> Array:
	# Rotting/deletion phase only; complete index/active removal.
	var done: Array = []
	for d in deletion_queue:
		var id := int(d["id"])
		for key in item_index.keys():
			item_index[key].erase(id)
		for key in job_index.keys():
			job_index[key].erase(id)
		for b in creature_buckets.keys():
			creature_buckets[b].erase(id)
		for kind in ACTIVE_KINDS:
			active_sets[kind].erase(str(id))
		done.append(d)
	deletion_queue.clear()
	return done

func mark_dirty(x: int, y: int, z: int) -> void:
	dirty_cells["%d,%d,%d" % [x, y, z]] = true
func take_dirty() -> Array:
	var out: Array = dirty_cells.keys()
	dirty_cells.clear()
	out.sort()
	return out

func record_profiler(subsystem: String, ms: float, items: int,
		deferrals: int, queue_age: int) -> void:
	var p: Dictionary = profiler.get(subsystem,
		{"ms": 0.0, "items": 0, "deferrals": 0, "queue_age_max": 0})
	p["ms"] = float(p["ms"]) + ms
	p["items"] = int(p["items"]) + items
	p["deferrals"] = int(p["deferrals"]) + deferrals
	# Starvation leg: queue age visible under 14.13 counters.
	p["queue_age_max"] = maxi(int(p["queue_age_max"]), queue_age)
	profiler[subsystem] = p

func diagnostics_sum_ok(total_ms: float) -> bool:
	var sum := 0.0
	for k in profiler.keys():
		sum += float(profiler[k]["ms"])
	var tol := maxf(total_ms * DIAGNOSTICS_TOLERANCE_PCT / 100.0,
		DIAGNOSTICS_TOLERANCE_MS)
	return absf(sum - total_ms) <= tol

static func validate_declaration(decl: Dictionary) -> Array:
	# Standing rule gate for future systems.
	var errs: Array = []
	for f in ["cadence", "indexes", "active_set", "worst_case_scan"]:
		if not decl.has(f) or str(decl[f]) == "":
			errs.append("missing " + f)
	if str(decl.get("worst_case_scan", "")).contains("whole map") \
			or str(decl.get("worst_case_scan", "")).contains("whole world"):
		errs.append("global scan rejected")
	return errs

func serialize() -> Dictionary:
	return {"item_index": item_index.duplicate(true),
		"job_index": job_index.duplicate(true),
		"creature_buckets": creature_buckets.duplicate(true),
		"active_sets": active_sets.duplicate(true),
		"region_version": region_version.duplicate(true),
		"path_cache_size": path_cache.size(),
		"profiler": profiler.duplicate(true)}

static func validate() -> Array:
	var errs: Array = []
	if PATH_EXPANSION_CAP <= 0 or PATH_CACHE_MAX <= 0:
		errs.append("unbounded search/cache")
	if ACTIVE_KINDS.size() != 6:
		errs.append("active kinds")
	return errs
