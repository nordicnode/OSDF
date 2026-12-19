class_name DistanceMetricMeasurement
extends RefCounted

## Prompt 2.8 sole owner: measurement layer over Prompt 2.4
## adjacency/distance-metric table (host cited by label only,
## restated none of its content). Rows instantiate the
## Prompt 70.28 measurement template (cited, never
## redefined); registers 140.16/444.13 cited by label only.
## Every row is candidate, interim, project-chosen and
## non-classic while VERIFY-36.17-measurement is open.
## Genuine 0.47.05 d_init names only [PATH_COST:1:2:5:25];
## no diagonal ratio, accumulation arithmetic, rounding
## point or threshold-comparison rule is named in
## announcements/d_init/init/interface/world_gen text, so
## no classic measurement rule is claimed. Diagonal ratio
## 1/1 and vertical +0 are cited from Prompts 2.4/2.7,
## never re-derived here.

const VERIFY_ID := "VERIFY-36.17-measurement"
const TEMPLATE := "70.28"
const HOST := "2.4"
const REGISTERS := "140.16/444.13"
const LABEL := "candidate interim project-chosen non-classic"

const STEP_CLASSES: Array[String] = [
	"orthogonal", "diagonal", "footprint_sampled"]
const USES: Array[String] = [
	"single_step", "accumulated_route",
	"goal_adjacency", "ranged_threshold"]

# Exact diagonal-to-orthogonal ratio as a rational, cited
# from Prompt 2.4/2.7. Any other ratio is refused, so no
# fractional remainder ever exists to round per step.
const DIAGONAL_RATIO_NUM := 1
const DIAGONAL_RATIO_DEN := 1


static func _row(step_class: String, use: String) -> Dictionary:
	var impossible := false
	var reason := ""
	if step_class == "footprint_sampled" \
			and use == "goal_adjacency":
		impossible = true
		reason = "goal adjacency is lawful-tile set " \
			+ "membership per Prompt 2.4, not a sampled " \
			+ "cost comparison; no footprint cost enters"
	if step_class == "footprint_sampled" \
			and use == "ranged_threshold":
		impossible = true
		reason = "ranged thresholds compare integer tile " \
			+ "distance centre-to-centre; footprint " \
			+ "sampling does not enter the comparison"
	var exact := "entered tile integer traffic cost"
	if step_class == "diagonal":
		exact = "entered tile integer traffic cost x 1/1 " \
			+ "exact rational, cited from Prompt 2.4"
	elif step_class == "footprint_sampled":
		exact = "sampled centre tile integer traffic " \
			+ "cost, sampling row cited from Prompt 2.4"
	return {
		"step_class": step_class,
		"use": use,
		"quantity": step_class + " step cost, " + use,
		"exact_cost_value": exact,
		"internal_unit": "integer cost units per tile entered",
		"precision": "integer exact; diagonal ratio 1/1 " \
			+ "rational, no fraction ever stored",
		"display_unit": "none (no numeric route-cost " \
			+ "display surface; chosen route only)",
		"conversion": "identity 1/1; diagonal ratio " \
			+ "1/1 exact, vertical +0 cited from 2.4",
		"accumulation_arithmetic": "integer sum over " \
			+ "entered tiles, start tile 0; no fixed-" \
			+ "point scale, no float, no per-step rounding",
		"rounding_point": "never before comparison; no " \
			+ "rounding exists in accumulation at all",
		"rounding_direction": "none, exact integer sum",
		"remainder_owner": "none exists: ratio 1/1 leaves " \
			+ "no fractional remainder to own, carry " \
			+ "or discard at any path length",
		"accumulation": "sum of entered-tile costs; " \
			+ "error bound 0 x path length = 0 for " \
			+ "10, 10000 or any printed length",
		"error_bound": "0 cost units at every path length",
		"error_bound_scaling": "bound(n) = 0 for all n; " \
			+ "a short-path bound is never silently " \
			+ "claimed for long paths because the " \
			+ "bound is identically zero, not fitted",
		"comparison_rounding": "distance and route cost " \
			+ "compared exact, never rounded before " \
			+ "comparing; pre-rounded input refused",
		"consumer_reading_form": "integer accumulated " \
			+ "cost and exact comparison verdict; " \
			+ "goal adjacency same integer arithmetic " \
			+ "as route accumulation, no separate form",
		"threshold_form": "integer cost units / integer " \
			+ "tiles only; fractional or pre-rounded " \
			+ "threshold input refused",
		"comparison_before_display_rounding": true,
		"evaluation_point": "step cost at tile entry; " \
			+ "route total at comparison; threshold " \
			+ "verdict on exact value at use",
		"stored_back": "never; accumulated/displayed " \
			+ "totals are refused as stored step input",
		"consumers": "pathfinding route choice, goal " \
			+ "adjacency, ranged threshold consumers",
		"tie_rule": "exact costs differing by more than " \
			+ "the bound (0) order by exact cost; " \
			+ "equal exact costs are tie-or-either by " \
			+ "row, never decided by rounding accident",
		"impossible": impossible,
		"impossible_reason": reason,
		"label": LABEL,
		"verify_row": VERIFY_ID,
		"template": TEMPLATE,
		"host_cite": HOST,
		"registers_cite": REGISTERS,
	}


static func census() -> Dictionary:
	var rows: Array = []
	for s in STEP_CLASSES:
		for u in USES:
			rows.append(_row(s, u))
	return {"rows": rows, "template": TEMPLATE,
		"host_cite": HOST, "registers_cite": REGISTERS,
		"verify_row": VERIFY_ID, "label": LABEL,
		"hazards": hazard_rows()}


static func hazard_rows() -> Array:
	return [
		{"hazard": "route choice flipping from per-step " \
			+ "rounding where exact costs differ beyond " \
			+ "the bound",
			"ruling": "repaired: diagonal ratio 1/1 exact " \
				+ "integer, no per-step rounding exists; " \
				+ "any other ratio refused",
			"label": LABEL},
		{"hazard": "threshold comparisons rounding " \
			+ "distance before comparing, unprinted",
			"ruling": "repaired: comparisons exact; " \
				+ "pre-rounded or fractional threshold " \
				+ "input refused, printed per row",
			"label": LABEL},
		{"hazard": "long diagonal routes systematically " \
			+ "under- or over-costed as error grows " \
			+ "with route length",
			"ruling": "repaired: accumulated error bound " \
				+ "is 0 at every length, asserted at " \
				+ "10000 diagonal steps in the gate",
			"label": LABEL},
		{"hazard": "fractional cost vanishing per step " \
			+ "inside a displayed total",
			"ruling": "repaired: no fraction exists and " \
				+ "no numeric total is displayed; chosen " \
				+ "route must match exact ordering beyond " \
				+ "the bound",
			"label": LABEL},
		{"hazard": "goal adjacency using different " \
			+ "arithmetic from route accumulation",
			"ruling": "repaired: same integer arithmetic; " \
				+ "no separate goal-adjacency form or " \
				+ "conversion is minted",
			"label": LABEL},
	]


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var c := census()
	var rows: Array = c["rows"]
	if rows.size() != STEP_CLASSES.size() * USES.size():
		errors.append("census size")
	var seen := {}
	var impossible := 0
	for row in rows:
		var key := str(row["step_class"]) + "|" \
			+ str(row["use"])
		if seen.has(key):
			errors.append("duplicate row " + key)
		seen[key] = true
		if bool(row["impossible"]):
			impossible += 1
			if str(row["impossible_reason"]) == "":
				errors.append("impossible without " \
					+ "reason " + key)
		for field in ["quantity", "exact_cost_value",
				"internal_unit", "precision",
				"display_unit", "conversion",
				"accumulation_arithmetic",
				"rounding_point", "rounding_direction",
				"remainder_owner", "accumulation",
				"error_bound", "error_bound_scaling",
				"comparison_rounding",
				"consumer_reading_form", "threshold_form",
				"evaluation_point", "stored_back",
				"consumers", "tie_rule", "label",
				"verify_row", "template"]:
			if not row.has(field) \
					or str(row[field]) == "":
				errors.append("tuple field " + field \
					+ " missing on " + key)
		if row["verify_row"] != VERIFY_ID:
			errors.append("verify row on " + key)
		if not bool(row["comparison_before_display_rounding"]):
			errors.append("comparison order on " + key)
	if hazard_rows().size() != 5:
		errors.append("hazard rows")
	for h in hazard_rows():
		if str(h["ruling"]) == "" \
				or str(h["label"]) != LABEL:
			errors.append("hazard ruling/label")
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": rows.size(), "impossible": impossible,
		"step_classes": STEP_CLASSES.size(),
		"uses": USES.size()}


## Exact step cost as a rational. Unknown step class,
## non-positive entered cost, or a diagonal ratio other
## than the cited 1/1 is refused.
static func exact_step_cost(step_class: String,
		entered_cost: int,
		ratio_num: int = DIAGONAL_RATIO_NUM,
		ratio_den: int = DIAGONAL_RATIO_DEN) -> Dictionary:
	if not STEP_CLASSES.has(step_class) \
			or entered_cost < 1:
		return {"ok": false, "reason": "refused-step"}
	if step_class == "diagonal" and (ratio_num != 1 \
			or ratio_den != 1):
		return {"ok": false,
			"reason": "refused-diagonal-ratio"}
	return {"ok": true, "num": entered_cost, "den": 1,
		"error_bound": 0}


## Accumulated route cost: integer sum, zero error at any
## length. steps: Array of [step_class, entered_cost].
static func route_cost(steps: Array) -> Dictionary:
	var total := 0
	var diagonal_steps := 0
	for s in steps:
		var r := exact_step_cost(str(s[0]), int(s[1]))
		if not bool(r["ok"]):
			return {"ok": false, "reason": r["reason"]}
		total += int(r["num"])
		if str(s[0]) == "diagonal":
			diagonal_steps += 1
	return {"ok": true, "num": total, "den": 1,
		"steps": steps.size(),
		"diagonal_steps": diagonal_steps,
		"error_bound": accumulated_error_bound(steps.size())}


static func accumulated_error_bound(path_length: int) -> int:
	# Identically zero, not fitted: bound(n) = 0 for all n.
	return 0 if path_length >= 0 else -1


## Route ordering must match exact ordering beyond the
## bound; inside the bound (equal exact costs) the pair
## is declared tie-or-either, never rounding-decided.
static func compare_routes(a_cost: int, b_cost: int) -> String:
	var bound := accumulated_error_bound(0)
	if a_cost < b_cost - bound:
		return "a_cheaper"
	if b_cost < a_cost - bound:
		return "b_cheaper"
	return "tie_or_either"


## Goal-adjacency / ranged distance: integer Chebyshev
## tiles, same integer arithmetic as route accumulation.
static func tile_distance(dx: int, dy: int) -> int:
	return maxi(absi(dx), absi(dy))


## Threshold verdict on the exact integer value only.
## Pre-rounded or fractional input is refused, never
## silently compared.
static func threshold_verdict(distance: int,
		threshold: int, input_form: String,
		at_or_below: bool = true) -> String:
	if input_form != "exact_integer":
		return "refused-pre-rounded-or-fractional"
	if at_or_below:
		return "within" if distance <= threshold \
			else "beyond"
	return "within" if distance >= threshold else "beyond"
