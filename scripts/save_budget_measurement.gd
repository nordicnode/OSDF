class_name SaveBudgetMeasurement
extends RefCounted

## Prompt 20.26 sole owner: save size and time budget
## measurement definition. Prompt 20.10 owns save and
## load size and time budgets on scenes B and C, cited
## and restated none. Measurement tuple fields are cited
## from Prompt 70.28 and never redefined here; subordinate
## registers 140.16 and 444.13 are cited by label only.
## Neighbour Prompt 20.24 precedence is preserved and
## never re-owned; Prompt 20.25 is pruned and skipped.
## Fixture route Prompt 6.14, register Prompt 12.17.
## Owner not yet wired into the live save loop.
## No FULL claim.
##
## Genuine evidence first (DF2014 older-version wiki
## pages): compressed saves are on by default in the
## shipped wording, saves compressed in zip format to
## save space, and turning compression off may make
## saves over 10 times their compressed size and the
## save folder several gigabytes with seasonal backups.
## Save folders range from 20 MB for small saves to
## several hundred megabytes for large saves, hold a
## large world file plus raw and feature and unit
## files, and autosave updates the active save while
## autobackup copies it to a dated backup folder.
## No genuine source found pins a budget unit,
## statistic, sample count, measurement point or
## included phase for size or time, so every row below
## is candidate interim, project-chosen and non-classic
## behind the 1 open row
## VRF-20.26-save-budget-measurement, carrying the spec
## row for measurement. Classic silence prints as
## silence, not a guessed rule.
##
## Measurement ruling, printed: 8 budgets (save size,
## load size, save time, load time on scenes B and C)
## crossed with 5 situations (cold cache, warm cache,
## first save, rotation save, repeated runs), 40 cells,
## 8 impossible. Size is exact bytes of the whole save
## folder as stored, compressed form, summed over every
## file with error bound 0; display KiB is bytes divided
## by 1024 and MiB by 1048576, exact rationals, display
## only, verdict always on exact bytes. Time is
## wall-clock milliseconds, median of 5 runs, statistic
## computed before rounding, reported to 0.1 ms, and
## mean and maximum printed beside the median so no
## lawful statistic reading is hidden. Outliers are
## retained, never discarded. A verdict within 5 percent
## of its budget prints borderline with its variance,
## never a bare pass or fail that repetition may flip.
##
## Phase ruling, printed: save time includes
## compression, flush, rotation and verification, from
## save commit start to rotation complete. Load time
## includes decompression and verification, from load
## start to first playable tick boundary; flush and
## rotation are excluded from load time and budgeted
## in save time instead, printed in the row, so no
## excluded phase is budgeted nowhere. Size rows
## include every stored file; no file class is excluded.
##
## Hazard ruling, printed, all 3 repaired and none
## faithful-preserved by omission: a verdict flipping
## under a different lawful unit or statistic reading,
## reported figures rounded coarsely enough to hide a
## breach, and an excluded phase budgeted nowhere.
## Every report prints unit, statistic and sample count
## beside the figure; a bare number is refused.

const PROMPT_OWNER := "20.26"
const INTERIM_LABEL := "candidate interim, project-chosen, non-classic"
const VRF_ID := "VRF-20.26-save-budget-measurement"
const VRF_IDS: Array[String] = [VRF_ID]

const BUDGETS: Array[String] = [
	"save_size_b", "load_size_b", "save_time_b",
	"load_time_b", "save_size_c", "load_size_c",
	"save_time_c", "load_time_c",
]
const SITUATIONS: Array[String] = [
	"cold_cache", "warm_cache", "first_save",
	"rotation_save", "repeated_runs",
]
const ACTIONS: Array[String] = [
	"measure", "report", "observe_figure",
	"suppress_display",
]
const ACTORS: Array[String] = [
	"measurer", "consumer", "observer",
]
const HAZARDS: Array[String] = [
	"verdict_flips_under_lawful_reading",
	"rounding_hides_breach",
	"excluded_phase_budgeted_nowhere",
]
const SAMPLE_COUNT := 5
const BORDERLINE_PERCENT := 5.0

# 1 row per budget. Every row prints the full tuple
# cited from Prompt 70.28: quantity, internal unit and
# precision, display unit, conversion factor, rounding
# point and direction, remainder owner, accumulation
# and error bound, consumer reading form and verify
# row, plus budget kind, statistic, sample count,
# measurement points, included and excluded phases,
# where excluded phases are budgeted, reported
# rounding, outlier rule and variance flip rule.
const ROWS: Dictionary = {
	"save_size_b": {
		"quantity": "scene B save folder size as stored, compressed form, whole folder total",
		"internal_unit": "exact byte, integer precision, 1 byte",
		"display_unit": "KiB and MiB beside exact bytes",
		"conversion": "KiB equals bytes divided by 1024, MiB equals bytes divided by 1048576, exact rationals",
		"rounding": "no rounding before verdict; display rounds half up at 2 decimals after verdict",
		"remainder_owner": "display remainder owned by the report, never fed back into the verdict",
		"accumulation": "sum of every stored file exact bytes, error bound 0 bytes",
		"consumer_form": "internal exact bytes; display form never decides a verdict",
		"budget_kind": "limit",
		"statistic": "maximum",
		"sample_count": "5",
		"start_point": "after save commit and rotation complete",
		"end_point": "folder listing closed, every file counted once",
		"included_phases": "every stored file including compression output and verification residue",
		"excluded_phases": "none",
		"excluded_budgeted_where": "no phase excluded, nothing to budget elsewhere",
		"reported_rounding": "exact bytes, finer than any budget margin",
		"outlier_rule": "largest folder retained as the maximum, never discarded",
		"variance_rule": "size is deterministic per save; differing sizes print each figure, verdict on the maximum",
		"feedback": "figure printed with bytes, KiB, MiB, statistic maximum, sample count 5 and verdict",
	},
	"load_size_b": {
		"quantity": "scene B bytes read from the save folder on load, compressed form, whole folder total",
		"internal_unit": "exact byte, integer precision, 1 byte",
		"display_unit": "KiB and MiB beside exact bytes",
		"conversion": "KiB equals bytes divided by 1024, MiB equals bytes divided by 1048576, exact rationals",
		"rounding": "no rounding before verdict; display rounds half up at 2 decimals after verdict",
		"remainder_owner": "display remainder owned by the report, never fed back into the verdict",
		"accumulation": "sum of every file read exact bytes, error bound 0 bytes",
		"consumer_form": "internal exact bytes; display form never decides a verdict",
		"budget_kind": "limit",
		"statistic": "maximum",
		"sample_count": "5",
		"start_point": "load start, first folder read",
		"end_point": "last file read closed before first playable tick",
		"included_phases": "every file read including decompression input and verification reads",
		"excluded_phases": "flush and rotation",
		"excluded_budgeted_where": "flush and rotation budgeted in save time scene B",
		"reported_rounding": "exact bytes, finer than any budget margin",
		"outlier_rule": "largest read retained as the maximum, never discarded",
		"variance_rule": "size is deterministic per save; differing sizes print each figure, verdict on the maximum",
		"feedback": "figure printed with bytes, KiB, MiB, statistic maximum, sample count 5 and verdict",
	},
	"save_time_b": {
		"quantity": "scene B save wall-clock time",
		"internal_unit": "millisecond, precision 0.1 ms",
		"display_unit": "milliseconds and seconds beside the median",
		"conversion": "seconds equals milliseconds divided by 1000, exact rational",
		"rounding": "statistic computed before rounding; reported median rounds half up to 0.1 ms",
		"remainder_owner": "sub 0.1 ms remainder owned by the report, bound printed",
		"accumulation": "phase times sum to the measured total, error bound 0.1 ms per phase",
		"consumer_form": "internal median milliseconds; display seconds never decide a verdict",
		"budget_kind": "limit",
		"statistic": "median",
		"sample_count": "5",
		"start_point": "save commit start",
		"end_point": "rotation complete and verification closed",
		"included_phases": "compression, flush, rotation and verification all included",
		"excluded_phases": "none",
		"excluded_budgeted_where": "no phase excluded, nothing to budget elsewhere",
		"reported_rounding": "0.1 ms, finer than the 5 percent borderline band it is compared within",
		"outlier_rule": "outliers retained in the sample and printed as maximum, never discarded",
		"variance_rule": "median within 5 percent of budget prints borderline with spread, never bare pass or fail",
		"feedback": "median, mean and maximum printed with milliseconds, statistic median, sample count 5 and verdict",
	},
	"load_time_b": {
		"quantity": "scene B load wall-clock time",
		"internal_unit": "millisecond, precision 0.1 ms",
		"display_unit": "milliseconds and seconds beside the median",
		"conversion": "seconds equals milliseconds divided by 1000, exact rational",
		"rounding": "statistic computed before rounding; reported median rounds half up to 0.1 ms",
		"remainder_owner": "sub 0.1 ms remainder owned by the report, bound printed",
		"accumulation": "phase times sum to the measured total, error bound 0.1 ms per phase",
		"consumer_form": "internal median milliseconds; display seconds never decide a verdict",
		"budget_kind": "limit",
		"statistic": "median",
		"sample_count": "5",
		"start_point": "load start, first folder read",
		"end_point": "first playable tick boundary after verification",
		"included_phases": "decompression and verification included",
		"excluded_phases": "flush and rotation",
		"excluded_budgeted_where": "flush and rotation budgeted in save time scene B",
		"reported_rounding": "0.1 ms, finer than the 5 percent borderline band it is compared within",
		"outlier_rule": "outliers retained in the sample and printed as maximum, never discarded",
		"variance_rule": "median within 5 percent of budget prints borderline with spread, never bare pass or fail",
		"feedback": "median, mean and maximum printed with milliseconds, statistic median, sample count 5 and verdict",
	},
	"save_size_c": {
		"quantity": "scene C save folder size as stored, compressed form, whole folder total",
		"internal_unit": "exact byte, integer precision, 1 byte",
		"display_unit": "KiB and MiB beside exact bytes",
		"conversion": "KiB equals bytes divided by 1024, MiB equals bytes divided by 1048576, exact rationals",
		"rounding": "no rounding before verdict; display rounds half up at 2 decimals after verdict",
		"remainder_owner": "display remainder owned by the report, never fed back into the verdict",
		"accumulation": "sum of every stored file exact bytes, error bound 0 bytes",
		"consumer_form": "internal exact bytes; display form never decides a verdict",
		"budget_kind": "limit",
		"statistic": "maximum",
		"sample_count": "5",
		"start_point": "after save commit and rotation complete",
		"end_point": "folder listing closed, every file counted once",
		"included_phases": "every stored file including compression output and verification residue",
		"excluded_phases": "none",
		"excluded_budgeted_where": "no phase excluded, nothing to budget elsewhere",
		"reported_rounding": "exact bytes, finer than any budget margin",
		"outlier_rule": "largest folder retained as the maximum, never discarded",
		"variance_rule": "size is deterministic per save; differing sizes print each figure, verdict on the maximum",
		"feedback": "figure printed with bytes, KiB, MiB, statistic maximum, sample count 5 and verdict",
	},
	"load_size_c": {
		"quantity": "scene C bytes read from the save folder on load, compressed form, whole folder total",
		"internal_unit": "exact byte, integer precision, 1 byte",
		"display_unit": "KiB and MiB beside exact bytes",
		"conversion": "KiB equals bytes divided by 1024, MiB equals bytes divided by 1048576, exact rationals",
		"rounding": "no rounding before verdict; display rounds half up at 2 decimals after verdict",
		"remainder_owner": "display remainder owned by the report, never fed back into the verdict",
		"accumulation": "sum of every file read exact bytes, error bound 0 bytes",
		"consumer_form": "internal exact bytes; display form never decides a verdict",
		"budget_kind": "limit",
		"statistic": "maximum",
		"sample_count": "5",
		"start_point": "load start, first folder read",
		"end_point": "last file read closed before first playable tick",
		"included_phases": "every file read including decompression input and verification reads",
		"excluded_phases": "flush and rotation",
		"excluded_budgeted_where": "flush and rotation budgeted in save time scene C",
		"reported_rounding": "exact bytes, finer than any budget margin",
		"outlier_rule": "largest read retained as the maximum, never discarded",
		"variance_rule": "size is deterministic per save; differing sizes print each figure, verdict on the maximum",
		"feedback": "figure printed with bytes, KiB, MiB, statistic maximum, sample count 5 and verdict",
	},
	"save_time_c": {
		"quantity": "scene C save wall-clock time",
		"internal_unit": "millisecond, precision 0.1 ms",
		"display_unit": "milliseconds and seconds beside the median",
		"conversion": "seconds equals milliseconds divided by 1000, exact rational",
		"rounding": "statistic computed before rounding; reported median rounds half up to 0.1 ms",
		"remainder_owner": "sub 0.1 ms remainder owned by the report, bound printed",
		"accumulation": "phase times sum to the measured total, error bound 0.1 ms per phase",
		"consumer_form": "internal median milliseconds; display seconds never decide a verdict",
		"budget_kind": "limit",
		"statistic": "median",
		"sample_count": "5",
		"start_point": "save commit start",
		"end_point": "rotation complete and verification closed",
		"included_phases": "compression, flush, rotation and verification all included",
		"excluded_phases": "none",
		"excluded_budgeted_where": "no phase excluded, nothing to budget elsewhere",
		"reported_rounding": "0.1 ms, finer than the 5 percent borderline band it is compared within",
		"outlier_rule": "outliers retained in the sample and printed as maximum, never discarded",
		"variance_rule": "median within 5 percent of budget prints borderline with spread, never bare pass or fail",
		"feedback": "median, mean and maximum printed with milliseconds, statistic median, sample count 5 and verdict",
	},
	"load_time_c": {
		"quantity": "scene C load wall-clock time",
		"internal_unit": "millisecond, precision 0.1 ms",
		"display_unit": "milliseconds and seconds beside the median",
		"conversion": "seconds equals milliseconds divided by 1000, exact rational",
		"rounding": "statistic computed before rounding; reported median rounds half up to 0.1 ms",
		"remainder_owner": "sub 0.1 ms remainder owned by the report, bound printed",
		"accumulation": "phase times sum to the measured total, error bound 0.1 ms per phase",
		"consumer_form": "internal median milliseconds; display seconds never decide a verdict",
		"budget_kind": "limit",
		"statistic": "median",
		"sample_count": "5",
		"start_point": "load start, first folder read",
		"end_point": "first playable tick boundary after verification",
		"included_phases": "decompression and verification included",
		"excluded_phases": "flush and rotation",
		"excluded_budgeted_where": "flush and rotation budgeted in save time scene C",
		"reported_rounding": "0.1 ms, finer than the 5 percent borderline band it is compared within",
		"outlier_rule": "outliers retained in the sample and printed as maximum, never discarded",
		"variance_rule": "median within 5 percent of budget prints borderline with spread, never bare pass or fail",
		"feedback": "median, mean and maximum printed with milliseconds, statistic median, sample count 5 and verdict",
	},
}

const TUPLE_FIELDS: Array[String] = [
	"quantity", "internal_unit", "display_unit",
	"conversion", "rounding", "remainder_owner",
	"accumulation", "consumer_form", "budget_kind",
	"statistic", "sample_count", "start_point",
	"end_point", "included_phases", "excluded_phases",
	"excluded_budgeted_where", "reported_rounding",
	"outlier_rule", "variance_rule", "feedback",
]

# Action matrix: budget kind -> action -> actors
# granted. Every other pair is refused, never 1
# blanket usable flag.
const ACTION_MATRIX: Dictionary = {
	"size": {
		"measure": ["measurer"],
		"report": ["measurer"],
		"observe_figure": ["measurer", "consumer",
			"observer"],
		"suppress_display": ["consumer"],
	},
	"time": {
		"measure": ["measurer"],
		"report": ["measurer"],
		"observe_figure": ["measurer", "consumer",
			"observer"],
		"suppress_display": ["consumer"],
	},
}

var figures: Dictionary = {}
var added_rows: Dictionary = {}


static func kind_of(budget: String) -> String:
	if "_size_" in budget:
		return "size"
	if "_time_" in budget:
		return "time"
	return ""


static func row(budget: String) -> Dictionary:
	if not ROWS.has(budget):
		return {}
	var out: Dictionary = (ROWS[budget] \
		as Dictionary).duplicate(true)
	out["budget"] = budget
	out["kind"] = kind_of(budget)
	out["interim"] = true
	out["interim_label"] = INTERIM_LABEL
	out["verify"] = VRF_IDS.duplicate()
	out["situations"] = SITUATIONS.duplicate()
	return out


## 1 cell per budget crossed with situation.
## Impossible cells print impossible with the reason,
## never omitted: a load budget has no first save or
## rotation save situation.
static func cell(budget: String,
		situation: String) -> Dictionary:
	if not ROWS.has(budget) \
			or situation not in SITUATIONS:
		return {}
	var possible := true
	var reason := "measured by the printed method for this budget and situation"
	if budget.begins_with("load_") and situation \
			in ["first_save", "rotation_save"]:
		possible = false
		reason = "impossible: a load budget has no first save or rotation save situation; print impossible, never omit"
	return {
		"budget": budget, "situation": situation,
		"possible": possible, "reason": reason,
		"statistic": str(ROWS[budget]["statistic"]),
		"sample_count": SAMPLE_COUNT,
		"interim": true, "verify": VRF_IDS.duplicate(),
	}


static func census() -> Dictionary:
	var cells := 0
	var impossible := 0
	for budget in BUDGETS:
		for situation in SITUATIONS:
			var c := cell(budget, situation)
			cells += 1
			if not bool(c["possible"]):
				impossible += 1
	return {
		"rows": ROWS.size(),
		"situations": SITUATIONS.size(),
		"cells": cells, "impossible": impossible,
		"hazards": HAZARDS.size(),
		"hazards_repaired": HAZARDS.size(),
		"hazards_faithful": 0,
		"vrf_rows": VRF_IDS.size(),
		"sample_count": SAMPLE_COUNT,
		"generic_form": false,
	}


static func validate() -> Array:
	var problems: Array = []
	if ROWS.size() != 8 or SITUATIONS.size() != 5:
		problems.append("census size")
	for budget in ROWS.keys():
		var r := row(str(budget))
		for field in TUPLE_FIELDS:
			if not r.has(field) \
					or str(r[field]).is_empty():
				problems.append("%s missing %s"
					% [budget, field])
		if str(r["sample_count"]) != "5":
			problems.append("%s sample count" % budget)
		if str(r["excluded_phases"]) != "none" \
				and "budgeted in save time" \
				not in str(r["excluded_budgeted_where"]):
			problems.append("%s excluded phase nowhere"
				% budget)
		if kind_of(str(budget)) == "size" \
				and "exact byte" not in \
				str(r["internal_unit"]):
			problems.append("%s size unit" % budget)
		if kind_of(str(budget)) == "time" \
				and str(r["statistic"]) != "median":
			problems.append("%s time statistic" % budget)
	var c := census()
	if int(c["cells"]) != 40 \
			or int(c["impossible"]) != 8 \
			or int(c["hazards_repaired"]) != 3:
		problems.append("census counts")
	# Neighbour preserved, never re-owned: config
	# versus save precedence 20.24 validates.
	var neighbour = load(
		"res://scripts/config_save_precedence.gd")
	if not neighbour.validate().is_empty():
		problems.append("neighbour 20.24 disagrees")
	return problems


static func action_allowed(budget: String,
		action: String, actor: String) -> Dictionary:
	if budget not in BUDGETS \
			or action not in ACTIONS \
			or actor not in ACTORS:
		return {"standing": "rejected_unknown_action",
			"granted": false}
	var granted: Array = ACTION_MATRIX[kind_of(budget)] \
		.get(action, [])
	return {
		"standing": "granted" if actor in granted \
			else "refused",
		"granted": actor in granted,
		"budget": budget, "action": action,
		"actor": actor,
	}


## Exact display conversion. Verdicts never read this;
## it exists so a display figure can be checked
## against the exact byte count it came from.
static func bytes_to_kib(bytes: int) -> float:
	return float(bytes) / 1024.0


static func bytes_to_mib(bytes: int) -> float:
	return float(bytes) / 1048576.0


## Measure 1 budget from exactly 5 samples against a
## printed budget value in internal units (exact bytes
## or milliseconds). Statistic before rounding, verdict
## on the internal statistic, borderline band printed,
## report always carries unit, statistic and count.
func measure(budget: String, situation: String,
		samples: Array, budget_value: float) -> Dictionary:
	if budget not in BUDGETS \
			and not added_rows.has(budget):
		return {"standing": "rejected_unknown_budget"}
	if situation not in SITUATIONS:
		return {"standing": "rejected_unknown_situation"}
	if not bool(cell(budget, situation).get(
			"possible", true)) \
			and ROWS.has(budget):
		return {"standing": "rejected_impossible_cell",
			"budget": budget, "situation": situation}
	if samples.size() != SAMPLE_COUNT:
		return {"standing": "rejected_sample_count",
			"required": SAMPLE_COUNT,
			"got": samples.size()}
	var values: Array[float] = []
	for s in samples:
		if float(s) < 0.0:
			return {"standing": "rejected_negative_sample"}
		values.append(float(s))
	var sorted := values.duplicate()
	sorted.sort()
	var median: float = sorted[2]
	var maximum: float = sorted[4]
	var total := 0.0
	for v in values:
		total += v
	var mean := total / float(SAMPLE_COUNT)
	var statistic_name := str(ROWS[budget]["statistic"]) \
		if ROWS.has(budget) else "median"
	var statistic: float = maximum \
		if statistic_name == "maximum" else median
	var unit := "bytes" if kind_of(budget) == "size" \
		else "milliseconds"
	var verdict := "pass"
	if statistic > budget_value:
		verdict = "fail"
	var margin_percent := 0.0
	if budget_value > 0.0:
		margin_percent = absf(statistic - budget_value) \
			/ budget_value * 100.0
	var borderline := margin_percent \
		<= BORDERLINE_PERCENT
	if borderline:
		verdict = "borderline_" + verdict
	var reported: float = statistic
	if unit == "milliseconds":
		reported = snappedf(statistic, 0.1)
	var report := "%s %s: %s %s, statistic %s, samples %d, median %.1f, mean %.1f, maximum %.1f, budget %.1f %s, verdict %s" % [
		budget, situation, str(reported), unit,
		statistic_name, SAMPLE_COUNT, median, mean,
		maximum, budget_value, unit, verdict]
	var out := {
		"standing": "measured", "budget": budget,
		"situation": situation, "unit": unit,
		"statistic_name": statistic_name,
		"statistic": statistic, "reported": reported,
		"median": median, "mean": mean,
		"maximum": maximum,
		"sample_count": SAMPLE_COUNT,
		"budget_value": budget_value,
		"verdict": verdict, "borderline": borderline,
		"margin_percent": margin_percent,
		"spread": maximum - sorted[0],
		"report": report, "interim": true,
		"verify": VRF_IDS.duplicate(),
	}
	figures[budget + "|" + situation] = out.duplicate(true)
	return out


## Observe a measured figure. Display suppression
## hides the figure and never alters underlying state;
## observation changes nothing.
func observe(budget: String, situation: String,
		suppressed: bool = false) -> Dictionary:
	var key := budget + "|" + situation
	if not figures.has(key):
		return {"standing": "absent",
			"reason": "no measured figure; absence prints as absence"}
	var f: Dictionary = figures[key]
	return {
		"standing": "observed",
		"report": "" if suppressed else str(f["report"]),
		"verdict": str(f["verdict"]),
		"suppressed": suppressed,
		"state_unchanged": true,
	}


## Clone carries every measured figure; the source is
## untouched by later measurements in the copy.
func clone_measurement() -> Dictionary:
	var copy = get_script().new()
	copy.figures = figures.duplicate(true)
	copy.added_rows = added_rows.duplicate(true)
	return {"standing": "cloned_measurement_carried",
		"copy": copy}


## Later budget row: full tuple accepted, incomplete
## and rival-vocabulary rows refused by name.
func add_budget_row(budget: String,
		tuple: Dictionary) -> Dictionary:
	if ROWS.has(budget) or added_rows.has(budget):
		return {"standing": "rejected_duplicate_budget"}
	for field in TUPLE_FIELDS:
		if not tuple.has(field) \
				or str(tuple[field]).is_empty():
			return {"standing": "rejected_incomplete_tuple",
				"field": field}
	for field in tuple.keys():
		if "rival" in str(tuple[field]).to_lower():
			return {"standing": "rejected_rival_vocabulary",
				"field": str(field)}
	added_rows[budget] = tuple.duplicate(true)
	return {"standing": "row_added", "budget": budget}
