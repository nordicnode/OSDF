class_name PerformanceSceneD
extends RefCounted
## Prompt 14.19 sole owner: scene D counts/staging/scaling only.
## 14.13 remains canonical scenes/budgets/statistics owner, cited.
## Counts interim candidate project-chosen non-classic.
## VRF-14.19-scene-d-counts open, deadline before 14.13 missed
## (14.13 already implemented) carried, report PARTIAL naming it.
## Passing A-C never proof against FPS death; scene C frozen.
const PerformanceBudgets = preload("res://scripts/performance_budgets.gd")
const LABEL := "candidate project-chosen non-classic"
const OPEN_IDS: Array[String] = ["VRF-14.19-scene-d-counts"]
const FIXTURE_ID := "scene-d-caverns-open"
const MANIFEST_SEED := 1419
# driver: [count, unit, staging source, owning prompt, partial_until]
const TABLE := {
 "citizens": [200, "creatures", "6.14 fixture", "population", ""],
 "tame_animals": [120, "creatures", "6.14 fixture", "animals", ""],
 "pets": [40, "creatures", "6.14 fixture", "animals", ""],
 "visitors": [60, "creatures", "6.14 fixture", "locations/visitors", "PARTIAL-until visitor producer"],
 "cavern_creatures_layer1": [80, "creatures", "6.14 fixture", "caverns", "PARTIAL-until cavern producer"],
 "cavern_creatures_layer2": [60, "creatures", "6.14 fixture", "caverns", "PARTIAL-until cavern producer"],
 "cavern_creatures_layer3": [40, "creatures", "6.14 fixture", "caverns", "PARTIAL-until cavern producer"],
 "item_stacks": [75000, "stacks", "6.14 fixture", "items", ""],
 "flowing_water_tiles": [12000, "tiles", "6.14 fixture", "fluids", "PARTIAL-until fluid producer"],
 "flowing_magma_tiles": [8000, "tiles", "6.14 fixture", "fluids", "PARTIAL-until fluid producer"],
 "temperature_active_tiles": [25000, "tiles", "6.14 fixture", "temperature", "PARTIAL-until temperature producer"],
 "open_designations": [5000, "designations", "6.14 fixture", "designations", ""],
 "job_backlog_hauling": [3000, "jobs", "6.14 fixture", "jobs", ""],
 "job_backlog_construction": [1500, "jobs", "6.14 fixture", "jobs", ""],
 "job_backlog_crafting": [1000, "jobs", "6.14 fixture", "jobs", ""],
 "embark_tiles_x": [192, "tiles", "6.14 fixture", "embark 4x4", ""],
 "embark_tiles_y": [192, "tiles", "6.14 fixture", "embark 4x4", ""],
 "z_extent_levels": [120, "levels", "6.14 fixture", "worldgen", ""],
 "breached_cavern_layers": [3, "layers", "6.14 fixture", "caverns", ""],
}
const SYSTEMS: Array[String] = ["fluids","temperature","creatures","pathing","jobs","visitors","designations","other"]
static func counts() -> Dictionary:
 var d := {}
 for k in TABLE: d[k] = int(TABLE[k][0])
 return d
static func manifest(permuted: bool = false) -> Array:
 var rows: Array = []
 var keys := TABLE.keys()
 if permuted: keys.reverse()
 for k in keys: rows.append([k, int(TABLE[k][0])])
 return rows
static func staged_hash(permuted: bool = false) -> int:
 # Canonical creation order: sort by driver, stable IDs from seed.
 var rows := manifest(permuted)
 rows.sort_custom(func(a,b): return str(a[0]) < str(b[0]))
 var h := MANIFEST_SEED
 for r in rows: h = int((h * 1000003 + hash(str(r[0])) + int(r[1]) * 97) % 2147483647)
 return h
static func breakdown(phase_ms: Dictionary) -> Dictionary:
 var total := 0.0
 for s in SYSTEMS: total += float(phase_ms.get(s, 0.0))
 var out := {"total_ms": total, "dominant": "", "dominant_ms": 0.0}
 for s in SYSTEMS:
  var v := float(phase_ms.get(s, 0.0))
  out[s] = v
  out[s + "_pct"] = (100.0 * v / total) if total > 0.0 else 0.0
  if v > float(out.dominant_ms): out.dominant = s; out.dominant_ms = v
 return out
static func scaling_exponent(driver_counts: Array, times_ms: Array) -> Dictionary:
 # Log-log least squares; needs >=3 positive distinct points.
 if driver_counts.size() != times_ms.size() or driver_counts.size() < 3:
  return {"ok": false, "reason": "cannot fit: fewer than 3 scenes with positive driver/time", "exponent": 0.0}
 var xs: Array[float] = []; var ys: Array[float] = []
 for i in driver_counts.size():
  if float(driver_counts[i]) <= 0.0 or float(times_ms[i]) <= 0.0:
   return {"ok": false, "reason": "cannot fit: non-positive driver/time in a scene", "exponent": 0.0}
  xs.append(log(float(driver_counts[i]))); ys.append(log(float(times_ms[i])))
 var mx := 0.0; var my := 0.0
 for i in xs.size(): mx += xs[i]; my += ys[i]
 mx /= xs.size(); my /= ys.size()
 var num := 0.0; var den := 0.0
 for i in xs.size(): num += (xs[i]-mx)*(ys[i]-my); den += (xs[i]-mx)*(xs[i]-mx)
 if den == 0.0: return {"ok": false, "reason": "cannot fit: identical driver counts across scenes", "exponent": 0.0}
 return {"ok": true, "reason": "", "exponent": num/den}
static func report(samples: Array, phase_ms: Dictionary, spikes: Dictionary, on_reference: bool) -> String:
 var base := PerformanceBudgets.report("D", samples, spikes, on_reference, "scene D mature-fort caverns open")
 var b := breakdown(phase_ms)
 var lines: Array[String] = [base, "per-system breakdown total %.3f ms dominant %s %.3f ms" % [b.total_ms, b.dominant, b.dominant_ms]]
 for s in SYSTEMS: lines.append("system %s %.3f ms %.1f%%" % [s, float(b[s]), float(b[s+"_pct"])])
 lines.append("label %s open %s PARTIAL" % [LABEL, OPEN_IDS[0]])
 lines.append("passing A-C is not proof against FPS death")
 if not on_reference: lines.append("report-only off reference profile")
 return "\n".join(lines)
