class_name PathCostTemperatureMeasurement
extends RefCounted

## Prompt 2.7 sole owner: measurement layer over Prompt 2.2
## PATH_COST defaults and temperature scale (host cited by
## label only, restated none of its content; diagonal metric
## conversion cited from Prompt 2.4, never re-derived).
## Rows instantiate the Prompt 70.28 measurement template
## (cited, never redefined); registers 140.16/444.13 cited
## by label only. Every row is candidate, interim,
## project-chosen and non-classic while
## VERIFY-36.16-measurement is open. Genuine 0.47.05
## d_init names only [PATH_COST:1:2:5:25] and
## [TEMPERATURE:YES]; no unit, zero point, conversion,
## precision or rounding rule is named there, so no
## classic measurement rule is claimed.

const VERIFY_ID := "VERIFY-36.16-measurement"
const TEMPLATE := "70.28"
const HOST := "2.2"
const DIAGONAL_CITE := "2.4"
const REGISTERS := "140.16/444.13"
const LABEL := "candidate interim project-chosen non-classic"

const STEP_CLASSES: Array[String] = [
	"high", "normal", "low", "restricted"]
const QUANTITIES: Array[String] = [
	"path_cost_high", "path_cost_normal", "path_cost_low",
	"path_cost_restricted", "path_cost_diagonal",
	"path_cost_vertical", "temperature"]
const FORMS: Array[String] = [
	"stored", "displayed", "consumer_threshold",
	"raw_or_config_input"]

# Interim stored-unit anchors, diffed by the gate against
# Prompt 2.2's owner tokens; not restated host content.
const COST_UNIT := "integer cost units per tile entered"
const TEMP_UNIT := "integer degrees Urist (stored)"
const TEMP_ZERO_CELSIUS_U := 10000
const TEMP_ZERO_FAHRENHEIT_U := 9968


static func _row(quantity: String, form: String) -> Dictionary:
	var is_temp := quantity == "temperature"
	var impossible := false
	var reason := ""
	# Printed impossible combinations, never omitted.
	if not is_temp and form == "displayed":
		impossible = true
		reason = "no numeric path-cost display surface; " \
			+ "traffic designation name is shown, not units"
	if is_temp and form == "displayed":
		impossible = false
		reason = "exact numeric temperature is not shown " \
			+ "to the player (qualitative look text); " \
			+ "row governs converted display form only"
	if quantity in ["path_cost_diagonal",
			"path_cost_vertical"] \
			and form == "raw_or_config_input":
		impossible = true
		reason = "no config token; conversion cited from " \
			+ "Prompt 2.4 metric row only"
	return {
		"quantity": quantity,
		"form": form,
		"internal_unit": TEMP_UNIT if is_temp else COST_UNIT,
		"precision": "integer, exact, no fraction stored",
		"display_unit": ("tenths of a degree Celsius, " \
			+ "truncated toward zero; Fahrenheit exact " \
			+ "integer") if is_temp else \
			"none (designation name only)",
		"conversion": ("Celsius = (U - 10000) * 5/9 exact " \
			+ "rational; Fahrenheit = U - 9968 exact") \
			if is_temp else \
			("diagonal x 1/1, vertical + 0, cited from " \
			+ "Prompt 2.4" if quantity in \
			["path_cost_diagonal", "path_cost_vertical"] \
			else "identity 1/1, stored units are summed"),
		"rounding_point": "display only, after every " \
			+ "threshold comparison",
		"rounding_direction": ("truncate toward zero at " \
			+ "tenths, sign preserved across 10000 U") \
			if is_temp else "none, integer sum exact",
		"remainder_owner": "display layer discards it; " \
			+ "never stored back, never accumulated",
		"accumulation": "none; conversions evaluated " \
			+ "fresh from stored value each time",
		"error_bound": ("< 0.1 degree Celsius display " \
			+ "error, zero stored error") if is_temp \
			else "zero, exact integer arithmetic",
		"consumer_reading_form": ("stored integer U; " \
			+ "thresholds stated in stored units") \
			if is_temp else \
			"stored integer cost of tile entered, " \
			+ "summed over entered tiles, start tile 0",
		"threshold_form": "stored units only; a threshold " \
			+ "in any other form is refused",
		"comparison_before_display_rounding": true,
		"evaluation_point": ("config load for PATH_COST; " \
			+ "display conversion on render; threshold " \
			+ "comparison on stored value at use"),
		"stored_back": "never; converted or displayed " \
			+ "values are refused as stored input",
		"consumers": ("phase change, magma adjacency, " \
			+ "creature tolerance, look qualitative text") \
			if is_temp else \
			"pathfinding route sum, traffic designation",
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
	for q in QUANTITIES:
		for f in FORMS:
			rows.append(_row(q, f))
	return {"rows": rows, "template": TEMPLATE,
		"host_cite": HOST, "diagonal_cite": DIAGONAL_CITE,
		"registers_cite": REGISTERS,
		"verify_row": VERIFY_ID, "label": LABEL,
		"hazards": hazard_rows()}


static func hazard_rows() -> Array:
	return [
		{"hazard": "consumer threshold applied to the " \
			+ "wrong scale form",
			"ruling": "repaired: refused, thresholds " \
			+ "accepted in stored units only",
			"label": LABEL},
		{"hazard": "diagonal cost inconsistent with " \
			+ "the Prompt 2.4 metric conversion",
			"ruling": "repaired: diagonal x 1/1 exact, " \
			+ "any other multiplier refused",
			"label": LABEL},
		{"hazard": "display temperature rounding across " \
			+ "an uncrossed threshold",
			"ruling": "repaired: verdicts computed on " \
			+ "stored value before display; tenths " \
			+ "truncation preserves threshold sign",
			"label": LABEL},
		{"hazard": "converted values stored back with loss",
			"ruling": "repaired: refused; display and " \
			+ "converted forms never become stored input, " \
			+ "so display/reload cycles cannot ratchet",
			"label": LABEL},
		{"hazard": "path cost and temperature sharing a " \
			+ "conversion because they share a host",
			"ruling": "repaired: separate units, zero " \
			+ "points and rounding; no cross conversion " \
			+ "exists in this census",
			"label": LABEL},
	]


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var c := census()
	var rows: Array = c["rows"]
	if rows.size() != QUANTITIES.size() * FORMS.size():
		errors.append("census size")
	var seen := {}
	var impossible := 0
	for row in rows:
		var key := str(row["quantity"]) + "|" \
			+ str(row["form"])
		if seen.has(key):
			errors.append("duplicate row " + key)
		seen[key] = true
		if bool(row["impossible"]):
			impossible += 1
			if str(row["impossible_reason"]) == "":
				errors.append("impossible without " \
					+ "reason " + key)
		for field in ["quantity", "form", "internal_unit",
				"precision", "display_unit", "conversion",
				"rounding_point", "rounding_direction",
				"remainder_owner", "accumulation",
				"error_bound", "consumer_reading_form",
				"threshold_form", "evaluation_point",
				"stored_back", "consumers", "label",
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
		"quantities": QUANTITIES.size(),
		"forms": FORMS.size()}


## Stored-unit step cost. Unknown step class, or a diagonal
## multiplier other than the cited 1/1, is refused (-1).
static func step_cost(step_class: String, costs: Array,
		diagonal: bool = false, vertical: bool = false,
		diagonal_multiplier_num: int = 1,
		diagonal_multiplier_den: int = 1) -> int:
	var i := STEP_CLASSES.find(step_class)
	if i < 0 or i >= costs.size():
		return -1
	if diagonal and (diagonal_multiplier_num != 1 \
			or diagonal_multiplier_den != 1):
		return -1
	# Diagonal x1/1 and vertical +0 add nothing beyond the
	# entered tile's stored cost (Prompt 2.4 cite).
	return int(costs[i])


static func route_cost(step_classes: Array, costs: Array,
		diagonal_steps: Array = []) -> int:
	var total := 0
	for n in step_classes.size():
		var diag := n < diagonal_steps.size() \
			and bool(diagonal_steps[n])
		var c := step_cost(str(step_classes[n]), costs,
			diag)
		if c < 0:
			return -1
		total += c
	return total


## Threshold verdict on the stored form only. Any other
## declared form (celsius, fahrenheit, displayed) is
## refused rather than silently converted.
static func threshold_verdict(stored_u: int,
		threshold_u: int, form: String,
		at_or_above: bool = true) -> String:
	if form != "stored":
		return "refused-wrong-scale-form"
	if at_or_above:
		return "crossed" if stored_u >= threshold_u \
			else "not-crossed"
	return "crossed" if stored_u < threshold_u \
		else "not-crossed"


## Exact rational Celsius conversion, never stored back.
static func celsius_rational(stored_u: int) -> Dictionary:
	return {"num": (stored_u - TEMP_ZERO_CELSIUS_U) * 5,
		"den": 9, "unit": "celsius", "stored_back": false}


static func fahrenheit_exact(stored_u: int) -> int:
	return stored_u - TEMP_ZERO_FAHRENHEIT_U


## Display tenths of a degree Celsius, truncated toward
## zero: sign across the 10000 U threshold is preserved,
## so display can never imply a crossing not reached.
static func display_celsius_tenths(stored_u: int) -> int:
	var num := (stored_u - TEMP_ZERO_CELSIUS_U) * 50
	return int(num / 9) # GDScript int division truncates


## Converted/displayed values are refused as stored input;
## repeated display-and-reload cycles cannot ratchet.
static func store_converted_back(_value: float,
		_unit: String) -> String:
	return "refused-stored-back-with-loss"
