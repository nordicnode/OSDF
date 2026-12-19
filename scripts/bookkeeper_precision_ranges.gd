extends RefCounted
## Prompt 19.35 sole owner: bookkeeper precision range
## measurement -- endpoint rounding and width formula under
## the uncertainty form Prompt 19.18 owns. 19.18 form, 19.7
## tiers/sigfigs/thresholds, 19.16 live count, 19.17 column
## width, 70.28 measurement template, registers
## 140.16/444.13: cited, never restated or redefined.
## Exact-classic surface first: classic stocks print NO range
## text (19.18 genuine captures) -- a rounded figure with ?
## or an exact figure, None at zero. So no range string is
## invented for the screen; a veteran would spot one. The
## range owned here is the implied preimage of the displayed
## figure under 19.7 count_display: every true count that
## prints that figure. That makes containment exact by
## construction and endpoints outward, never inward.
## Width is granularity, not percentage: unit =
## 10^(digits-sigfigs) at/above the tier threshold, 1 below
## it, and the bucket is the exact preimage, so digit-
## boundary buckets are wider/narrower than one unit
## (level 1 "100?" is 95..149, width 55; "10?" is 10..14,
## width 5). No percentage term governs anywhere; where a
## percentage width and the granularity floor would disagree
## the granularity preimage governs, printed per row.
## Rounding direction, width and consumer readings are
## candidate interim project-chosen non-classic behind
## VERIFY-36.2-measurement; PARTIAL naming it and 70.28.
## Hazards, none silent: a range excluding the true count
## REPAIRED (preimage containment, swept in the gate);
## endpoints rounding inward REPAIRED (exact preimage,
## outward); a warning/mandate silently reading a midpoint
## REPAIRED (consumers declare displayed figure or true
## count per 19.18 WARNING_READS, cited; no midpoint form
## exists to read).
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const Form19 = preload("res://scripts/stocks_uncertainty_form.gd")
const REGISTER_IDS := ["VERIFY-36.2-measurement"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "Prompt 70.28"
const SITUATIONS := ["zero", "below_step", "at_boundary",
	"large", "drifting_within_bucket"]
# consumer, declared reading form (19.18 cited, not restated)
const CONSUMER_READS := [
	["manager_conditions", "displayed_figure"],
	["kitchen_permissions", "true_count"],
	["trade_offers", "true_count"],
	["stocks_screen", "displayed_figure"],
	["mandates", "true_count"],
	["warnings", "displayed_figure"],
]
static func granularity(n: int, level: int) -> int:
	level = clampi(level, 1, 5)
	if level >= 5 or n <= 0:
		return 1
	var row: Dictionary = Stocks19.LEVELS[level - 1]
	if n < int(row["threshold"]):
		return 1
	var unit := 1
	for i in range(str(n).length() - int(row["sigfigs"])):
		unit *= 10
	return unit
static func display_of(n: int, level: int) -> String:
	return Stocks19.count_display(n, level)
# Exact preimage of the displayed figure: smallest and
# largest true counts printing the same text. Display is
# monotone in count, so the preimage is one interval and
# binary search on count_display finds its ends exactly,
# digit boundaries included. Pure function of (count,
# tier): path, age and drift history change nothing, no
# hysteresis, update immediate on the live count (19.16),
# staleness bound zero ticks.
static func range_for(n: int, level: int) -> Dictionary:
	level = clampi(level, 1, 5)
	var disp := display_of(n, level)
	if n <= 0:
		return {"true_count": 0, "level": level,
			"display": "None", "form": "none",
			"lo": 0, "hi": 0, "width": 1,
			"granularity": 1, "contains_true": true,
			"endpoint_direction": "exact",
			"verify_row": REGISTER_IDS[0]}
	var lo := 0
	var a := 0
	var b := n
	while a < b:
		var mid := (a + b) / 2
		if display_of(mid, level) == disp:
			b = mid
		else:
			a = mid + 1
	lo = a
	a = n
	b = n + granularity(n, level) * 2 + 16
	while display_of(b, level) == disp:
		b = b * 2 + 16
	while a < b:
		var mid2 := (a + b + 1) / 2
		if display_of(mid2, level) == disp:
			a = mid2
		else:
			b = mid2 - 1
	var hi := a
	return {"true_count": n, "level": level,
		"display": disp,
		"form": "rounded_question" if disp.ends_with("?")
			else "exact",
		"lo": lo, "hi": hi, "width": hi - lo + 1,
		"granularity": granularity(n, level),
		"contains_true": lo <= n and n <= hi,
		"endpoint_direction": "outward_exact_preimage",
		"verify_row": REGISTER_IDS[0]}
static func width_formula(level: int) -> String:
	if level >= 5:
		return "width 1 always; exact at every count"
	return "width = exact preimage of displayed figure; " \
		+ "granularity 10^(digits-sigfigs) at/above tier " \
		+ "threshold (19.7), 1 below; digit-boundary " \
		+ "buckets take their true preimage width; no " \
		+ "percentage term governs"
static func census() -> Array:
	var rows := []
	for level in range(1, 6):
		for sit in SITUATIONS:
			rows.append(tuple_for(level, sit))
	return rows
static func tuple_for(level: int, situation: String) -> Dictionary:
	if level < 1 or level > 5 or not situation in SITUATIONS:
		return {}
	var impossible := level >= 5 and situation in \
		["at_boundary", "large", "drifting_within_bucket"]
	var form := "exact"
	if situation == "zero":
		form = "none"
	elif level < 5 and situation != "below_step":
		form = "rounded_question"
	return {
		"quantity": "stocks count at bookkeeper tier %d, %s"
			% [level, situation],
		"internal_unit_precision":
			"whole item units, exact integer (19.34 cited)",
		"display_unit": "count figure, ? when rounded (19.18)",
		"conversion_factor": "1/1 exact rational; rounding " \
			+ "is granularity, not unit conversion",
		"rounding_point_direction": "display derivation " \
			+ "only, half-up to granularity (19.7 cited); " \
			+ "range endpoints outward exact preimage",
		"remainder_owner": "true count itself; remainder " \
			+ "below granularity stays in the live count, " \
			+ "never written back from display",
		"accumulation_error_bound": "zero internal; display " \
			+ "error under one granularity unit, width " \
			+ "formula printed per tier",
		"consumer_reading_form": "declared per consumer: " \
			+ "displayed_figure or true_count; no midpoint",
		"verify_row": REGISTER_IDS[0],
		"template_owner": TEMPLATE_OWNER,
		"level": level, "situation": situation,
		"displayed_form": form, "impossible": impossible,
		"width_formula": width_formula(level),
		"containment_guarantee": "yes, exact preimage",
		"small_count_form": "exact figure below threshold; " \
			+ "None at zero; one granularity step never " \
			+ "swallows a small count into a range",
		"update_rule": "immediate on live count (19.16); " \
			+ "no hysteresis; staleness bound 0 ticks; " \
			+ "drifting inside one bucket changes nothing " \
			+ "until the figure itself changes",
		"label": "candidate interim project-chosen " \
			+ "non-classic while VERIFY-36.2-measurement open",
	}
static func consumer_reading(consumer: String,
		true_count: int, level: int) -> Dictionary:
	for row in CONSUMER_READS:
		if row[0] == consumer:
			if row[1] == "displayed_figure":
				var d := display_of(true_count, level)
				return {"consumer": consumer,
					"form": "displayed_figure",
					"value": 0 if d == "None"
						else int(d.trim_suffix("?"))}
			return {"consumer": consumer,
				"form": "true_count", "value": true_count}
	return {}
static func hazards() -> Array:
	return [
		["range_excludes_true_count", "repaired",
			"exact preimage containment, gate-swept"],
		["endpoints_round_inward", "repaired",
			"outward exact preimage endpoints"],
		["warning_reads_midpoint_silently", "repaired",
			"declared displayed_figure/true_count only"],
	]
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS,
		"template_owner": TEMPLATE_OWNER}
static func validate() -> Array:
	var e := []
	if census().size() != 25:
		e.append("census25")
	if Form19.TIER_FORM.size() != 5:
		e.append("19.18 cited")
	if Stocks19.LEVELS.size() != 5:
		e.append("19.7 cited")
	for r in census():
		for k in ["quantity", "internal_unit_precision",
				"display_unit", "conversion_factor",
				"rounding_point_direction",
				"remainder_owner",
				"accumulation_error_bound",
				"consumer_reading_form", "verify_row",
				"width_formula", "containment_guarantee"]:
			if not r.has(k) or str(r[k]) == "":
				e.append("tuple " + k)
	return e
