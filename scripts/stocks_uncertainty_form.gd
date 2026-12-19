extends RefCounted
## Prompt 19.18 sole owner: stock-count uncertainty form by tier.
## Exact-classic correction over spec premise: classic 0.47.05 has
## NO interval, confidence band or age annotation on stocks. The
## count is live (19.16) and printed at current bookkeeper
## precision (19.7): exact figure below the tier threshold, else
## rounded figure with trailing ? in olive (19.11). Inventing an
## interval form would make a veteran tell instantly, so the spec
## interval/band premise is struck, not shipped. Tier values,
## columns and count-age rules are cited from 19.7/19.11/19.16/
## 19.17 and never restated. Rounding direction and the derived/
## warning rulings below are interim, project-chosen, non-classic
## behind VRF-19.18-stock-uncertainty; consumers report PARTIAL.
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const Scope19 = preload("res://scripts/stocks_scope_staleness.gd")
const REGISTER_IDS := ["VRF-19.18-stock-uncertainty"]
const OPEN_IDS := REGISTER_IDS
# level, form below threshold, form at/above threshold, how the
# player tells it apart. Thresholds/sigfigs live in 19.7 only.
const TIER_FORM := [
	[1, "exact", "rounded_question", "? suffix, olive"],
	[2, "exact", "rounded_question", "? suffix, olive"],
	[3, "exact", "rounded_question", "? suffix, olive"],
	[4, "exact", "rounded_question", "? suffix, olive"],
	[5, "exact", "exact", "no suffix; highest precision"],
]
# consumer, figure a threshold warning reads (citing 19.16 trust)
const WARNING_READS := [
	["manager_conditions", "displayed_precision_count"],
	["kitchen_permissions", "true_stock"],
	["trade_offers", "true_stock"],
	["stocks_screen", "live_count_at_current_precision"],
]
static func form_for(n: int, level: int) -> Dictionary:
	var display := Stocks19.count_display(n, level)
	var form := "exact"
	if n <= 0:
		form = "none"
	elif display.ends_with("?"):
		form = "rounded_question"
	# An imprecise count never renders in exact form: the ? is
	# the whole uncertainty signal classic gives. No interval,
	# no band, no age annotation exists to add.
	return {"true_count": n, "level": clampi(level, 1, 5),
		"display": display, "form": form,
		"exact_claim": form == "exact",
		"interval": "", "age_annotation": ""}
static func aged_form(n: int, level: int, _age_ticks: int) -> Dictionary:
	# Age is not an axis in classic: precision deteriorates with
	# item/wealth change and is restored by records work (19.16).
	# A count of any age renders from (true count, level) alone,
	# so fresh-imprecise and old-exact stay distinguishable by
	# the ? alone, and refresh means raising precision.
	return form_for(n, level)
static func derived_total(counts: Array, level: int) -> Dictionary:
	# Totals sum TRUE counts first and apply precision once;
	# summing rounded point figures would manufacture a total
	# classic never printed (food total, 19.8).
	var total := 0
	for c in counts:
		total += int(c)
	var out := form_for(total, level)
	out["summands"] = counts.duplicate()
	return out
static func warning_fires(consumer: String, true_count: int,
		level: int, threshold: int) -> bool:
	for row in WARNING_READS:
		if row[0] == consumer:
			if row[1] == "displayed_precision_count":
				var d := Stocks19.count_display(true_count, level)
				return int(d.trim_suffix("?")) >= threshold \
					if d != "None" else threshold <= 0
			return true_count >= threshold
	return false
static func entitled_form(items: Array, level: int) -> Dictionary:
	# Entitlement cited from 19.16 scope: unentitled stock is
	# excluded before counting, and with no interval width there
	# is no side-channel encoding the excluded quantity.
	var counted := Scope19.counted_items(items)
	var total := 0
	for it in counted:
		total += int(it.get("count", 1))
	return form_for(total, level)
static func refresh_form(n: int, level: int, desired: int) -> Dictionary:
	# Refresh event: Update Stockpile Records work raises
	# precision one step toward desired (19.16); the form
	# transition is ? dropping away tier by tier.
	var step: Dictionary = Scope19.precision_step(level, desired, 0, true)
	return form_for(n, int(step["level"]))
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS}
static func validate() -> Array:
	var e := []
	if TIER_FORM.size() != 5:
		e.append("tiers5")
	for i in range(5):
		if int(TIER_FORM[i][0]) != i + 1:
			e.append("tier order")
		if "interval" in str(TIER_FORM[i][2]) \
				or "band" in str(TIER_FORM[i][2]):
			e.append("invented interval form")
	if WARNING_READS.size() != 4:
		e.append("warnings4")
	if Stocks19.LEVELS.size() != 5:
		e.append("precision cited 19.7")
	return e
