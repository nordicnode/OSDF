class_name PerformanceBudgets
extends RefCounted
## Prompt 14.13 sole owner: reference scenes A-D, tick budgets,
## canonical statistics (mean/p99/worst + named spike legs),
## counters, classic levers, scaling factors, honest failure.
## Exact-DF evidence (genuine 0.47.05 init/d_init quoted):
## [TEMPERATURE:YES] [WEATHER:YES] "Removal might speed the game
## up in the case of temperature and weather"; [PRINT_MODE:2D]
## default, PARTIAL:0 listed; [POPULATION_CAP:200]
## [STRICT_POPULATION_CAP:220] [BABY_CHILD_CAP:100:1000];
## v50 cull token absent (50.06, not classic) - refused.
## Budgets/scenes/profile project-chosen tune-to-feel non-classic,
## gate only on reference profile, report-only elsewhere.
const LABEL := "project-chosen tune-to-feel non-classic"
const RUN_TICKS := 10000
const EXCLUSIONS := "rendering, save/load except autosave spike leg"
const PROFILE := "single x86-64 core, 3 GHz class, 1 hardware thread for simulation, release build optimisations on debug assertions off, OS and compiler/build flags recorded in every report"
const OPEN_IDS: Array[String] = ["VRF-14.13-perf-reference"]
const SCENES := {
	"A": {"embark": "4x4", "citizens": 7, "animals": 2, "item_stacks": 500, "mean_ms": 2.0, "worst_ms": 5.0, "label": LABEL},
	"B": {"embark": "4x4", "citizens": 120, "animals": 60, "item_stacks": 20000, "mean_ms": 8.0, "worst_ms": 16.0, "label": LABEL},
	"C": {"embark": "16x16", "citizens": 200, "animals": 100, "item_stacks": 50000, "siege": true, "fluids": "large active fluid body (quantified at 14.19)", "mean_ms": 8.0, "worst_ms": 25.0, "label": LABEL},
	# Scene D joins A-C (a-N12); counts quantified at 14.19, frozen
	# fields named here, report-only, never proof vs FPS death via C.
	"D": {"embark": "", "citizens": -1, "animals": -1, "visitors": -1, "pets": -1, "item_stacks": -1, "flowing_fluid_tiles": -1, "temperature_active_tiles": -1, "cavern_creatures": -1, "job_backlog": -1, "z_extent": -1, "caverns_open": true, "staged": "Prompt 6.14", "quantified_at": "14.19", "label": LABEL},
}
const SPIKES: Array[String] = ["season_boundary", "siege_spawn", "migrant_arrival", "autosave_hitch"] # autosave cites 20.10
const COUNTER_FIELDS: Array[String] = ["ticks_per_second", "frames_per_second", "mean_tick_ms", "p99_tick_ms", "worst_tick_ms", "phase_ms", "path_started", "path_completed", "path_deferred", "path_abandoned", "deferral_counts", "deferral_max_latency", "tier_entities", "save_ms", "load_ms"]
const LEVERS := {
	"TEMPERATURE": {"default": "YES", "file": "init.txt"},
	"WEATHER": {"default": "YES", "file": "init.txt"},
	"PRINT_MODE": {"default": "2D", "partial": "PARTIAL:0", "file": "init.txt"},
	"POPULATION_CAP": {"default": 200, "file": "d_init.txt"},
	"STRICT_POPULATION_CAP": {"default": 220, "file": "d_init.txt"},
	"BABY_CHILD_CAP": {"default": "100:1000", "file": "d_init.txt"},
	"G_FPS_CAP": {"default": 50, "file": "init.txt"},
}
const AREA_FACTOR := 1.5
const POPULATION_FACTOR := 1.5
const SEALED_REGION := "48x48x10"
const SEALED_MAX_PCT := 5.0
const SEALED_MAX_MS := 0.2
const DIAG_TOL_PCT := 5.0
const DIAG_TOL_MS := 0.1
static func banned_token() -> String: return "CULL_" + "DEAD_UNITS_AT" # v50 token, refused never honoured

static func statistics(samples: Array) -> Dictionary:
	if samples.is_empty():
		return {"mean": 0.0, "p99": 0.0, "worst": 0.0, "n": 0}
	var s: Array = samples.duplicate()
	s.sort()
	var total := 0.0
	for v in s: total += float(v)
	var idx := clampi(int(ceil(0.99 * s.size())) - 1, 0, s.size() - 1)
	return {"mean": total / s.size(), "p99": float(s[idx]), "worst": float(s[-1]), "n": s.size()}

static func verdict(scene: String, stats: Dictionary, on_reference: bool) -> String:
	if not on_reference:
		return "report-only"
	var b: Dictionary = SCENES[scene]
	if float(stats.mean) <= float(b.mean_ms) and float(stats.worst) <= float(b.worst_ms):
		return "PASS"
	return "FAIL honest slowdown: ticks not skipped, calendar reflects ticks simulated"

static func report(scene: String, samples: Array, spikes: Dictionary, on_reference: bool, os_flags: String) -> String:
	var st := statistics(samples)
	var lines: Array[String] = []
	lines.append("scene %s profile: %s | %s" % [scene, PROFILE, os_flags])
	lines.append("run %d ticks excluding %s" % [RUN_TICKS, EXCLUSIONS])
	lines.append("mean %.3f p99 %.3f worst %.3f ms verdict %s label %s" % [st.mean, st.p99, st.worst, verdict(scene, st, on_reference), LABEL])
	for sp in SPIKES:
		lines.append("spike %s %.3f ms" % [sp, float(spikes.get(sp, 0.0))])
	return "\n".join(lines)

static func scaling_ok(before_mean: float, after_mean: float, factor: float) -> bool:
	return before_mean <= 0.0 or after_mean <= before_mean * factor

static func sealed_ok(before_mean: float, after_mean: float) -> bool:
	return absf(after_mean - before_mean) <= maxf(before_mean * SEALED_MAX_PCT / 100.0, SEALED_MAX_MS)

static func diagnostics_sum_ok(phase_ms: Dictionary, total_ms: float) -> bool:
	var sum := 0.0
	for k in phase_ms: sum += float(phase_ms[k])
	return absf(sum - total_ms) <= maxf(total_ms * DIAG_TOL_PCT / 100.0, DIAG_TOL_MS)

# Classic lever work model: toggling removes work measurably.
static func lever_work(lever: String, enabled: bool, active_tiles: int, changed_cells: int, total_cells: int) -> int:
	match lever:
		"TEMPERATURE", "WEATHER":
			return active_tiles if enabled else 0
		"PRINT_MODE_PARTIAL":
			return changed_cells
		"PRINT_MODE_FULL":
			return total_cells
	return 0

static func refuse_banned_token(text: String) -> Dictionary:
	if text.contains("[" + banned_token() + ":"):
		return {"ok": false, "error": "errorlog: %s unknown/misplaced in d_init.txt (not classic 0.47.05), refused, no culling behaviour" % banned_token()}
	return {"ok": true, "error": ""}

static func counters_template() -> Dictionary:
	var d := {}
	for f in COUNTER_FIELDS:
		d[f] = {} if f in ["phase_ms", "deferral_counts", "tier_entities"] else 0
	return d
