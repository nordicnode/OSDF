extends RefCounted
## Prompt 19.37 sole owner: status wealth measurement --
## value unit, internal precision, appraisal rounding point,
## subtotal-to-total reconciliation and sum-order rule for
## created/imported/exported wealth and category subtotals.
## Host Prompt 19 with 19.13 owns the status/stocks shells
## and [z] line table, cited never restated. Measurement
## rows use the single template owned by Prompt 70.28
## (quantity, internal unit/precision, display unit,
## conversion factor, rounding point/direction, remainder
## owner, accumulation/error bound, consumer reading form,
## VERIFY row), cited never redefined; registers
## 140.16/444.13 cited by label only. Built before 70.28
## lands: labelled interim, PARTIAL naming 70.28 and
## VERIFY-36.4-measurement; rows candidate interim
## project-chosen non-classic while that row is open.
##
## Exact-DF evidence first: ref45 [z] main (19.6/19.13)
## shows Created Wealth:/Trade Information: with the broker
## appraisal message when unappraised and a full exact
## integer when appraised -- no abbreviation, no fractional
## marker, no rounding residue printed, no category
## subtotal surface. So none is invented on screen: the
## display below is the full floored integer, and the
## residue is an internal reconciliation figure only.
## 19.16 appraisal scope (merchant/visitor/unrevealed
## excluded) and 19.28 title scope are cited, never
## restated; this owner measures only what they admit.
##
## Interim ruling printed: internal unit is the milliunit,
## 1000 per displayed value unit, exact rational 1000/1.
## Appraisal rounds once per item unit value to the
## nearest milliunit, half up; stack quantity multiplies
## the rounded unit value exactly. Every sum after that
## point is exact integer addition, so sum order, save
## and load, and inventory reordering cannot change any
## figure. Display floors milliunits to whole units once,
## at display only; display never feeds back. Category
## subtotal displays floor independently; the displayed
## total derives from the internal total, and the
## difference is the explicit rounding residue, owned by
## the total figure, bounded 0..categories-1 whole units.
## Figures are derived from inventory at read time, never
## stored, so re-appraisal changes only known/unknown
## (broker present), never the amount.
const REGISTER_IDS := ["VERIFY-36.4-measurement"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.28"
const LABEL := "candidate interim project-chosen non-classic"
const MILLI_PER_UNIT := 1000
const FIGURES := ["created", "imported", "exported",
	"category_subtotal"]
const EVENTS := ["item_creation", "import", "export",
	"destruction", "reappraisal", "save_load", "reorder"]
# figure -> event -> effect. save_load/reorder changing a
# figure is impossible, printed as such, never omitted.
const EFFECTS := {
	"created": {
		"item_creation": "changes", "import": "no_change",
		"export": "no_change", "destruction": "changes",
		"reappraisal": "display_only",
		"save_load": "impossible_change",
		"reorder": "impossible_change"},
	"imported": {
		"item_creation": "no_change", "import": "changes",
		"export": "no_change", "destruction": "changes",
		"reappraisal": "display_only",
		"save_load": "impossible_change",
		"reorder": "impossible_change"},
	"exported": {
		"item_creation": "no_change", "import": "no_change",
		"export": "changes", "destruction": "no_change",
		"reappraisal": "display_only",
		"save_load": "impossible_change",
		"reorder": "impossible_change"},
	"category_subtotal": {
		"item_creation": "changes", "import": "changes",
		"export": "changes", "destruction": "changes",
		"reappraisal": "display_only",
		"save_load": "impossible_change",
		"reorder": "impossible_change"},
}
const HAZARDS := [
	["wealth_changes_on_save_load_or_reorder", "repaired",
		"exact integer milliunit sums derived at read; " \
		+ "no stored figure to drift"],
	["subtotals_cannot_sum_to_total", "repaired",
		"explicit rounding residue owned by total figure, " \
		+ "bounded 0..categories-1 whole units"],
	["display_abbreviation_feeds_back", "repaired",
		"display is full floored integer derivation only, " \
		+ "never stored, never abbreviated (19.6)"],
]
static func validate() -> Array:
	var e := []
	if FIGURES.size() * EVENTS.size() != 28:
		e.append("census size")
	for f in FIGURES:
		for ev in EVENTS:
			if not EFFECTS[f].has(ev):
				e.append("missing " + f + "/" + ev)
	if HAZARDS.size() != 3: e.append("hazards")
	return e
static func census() -> Array:
	var rows := []
	for f in FIGURES:
		for ev in EVENTS:
			rows.append(tuple_for(f, ev))
	return rows
static func tuple_for(figure: String, event: String) -> Dictionary:
	if not FIGURES.has(figure) or not EVENTS.has(event):
		return {}
	var effect: String = EFFECTS[figure][event]
	return {
		"quantity": figure + " wealth on " + event,
		"figure": figure, "event": event, "effect": effect,
		"impossible": effect == "impossible_change",
		"stored_or_derived": "derived_from_inventory_at_read",
		"internal_unit_precision": "integer milliunits, " \
			+ "1000 per value unit",
		"display_unit": "whole value units, full integer, " \
			+ "no abbreviation",
		"conversion_factor": "1000/1 milliunits per unit, " \
			+ "exact rational",
		"rounding_point_direction": "appraisal rounds unit " \
			+ "value once to nearest milliunit half up; " \
			+ "display floors once; no other rounding",
		"remainder_owner": "rounding residue owned by " \
			+ "total figure; sub-unit remainder stays in " \
			+ "internal milliunits",
		"accumulation_error_bound": "appraisal error at " \
			+ "most 0.5 milliunit per item unit; sums exact, " \
			+ "order/save/load error 0; display residue " \
			+ "0..categories-1 whole units",
		"consumer_reading_form": "internal milliunits for " \
			+ "consumers; floored integer on [z] only",
		"reconciliation": "displayed total from internal " \
			+ "total; subtotal displays floor independently; " \
			+ "residue = total display - subtotal display sum",
		"reappraisal_trigger": "broker appraisal presence " \
			+ "toggles known/unknown only, never amount",
		"verify_row": "VERIFY-36.4-measurement",
		"template_owner": TEMPLATE_OWNER, "label": LABEL,
	}
static func unit_milli(value: float) -> int:
	# Appraisal rounding point: once per item unit value,
	# nearest milliunit, half up. Negative refused by caller.
	return int(floor(value * float(MILLI_PER_UNIT) + 0.5))
static func display_of(milli: int) -> int:
	# Display derivation only: floor once, never stored.
	return milli / MILLI_PER_UNIT if milli >= 0 \
		else -((-milli + MILLI_PER_UNIT - 1) / MILLI_PER_UNIT)
static func _qty(it: Dictionary) -> int:
	return maxi(1, int(it.get("stack_count",
		it.get("count", 1))))
static func appraise(items: Array) -> Dictionary:
	# Exact integer milliunit sums; order cannot matter.
	# Scope/title admission is 19.16/19.28, cited: caller
	# passes admitted items (shell uses appraisal_items).
	var fig := {"created": 0, "imported": 0, "exported": 0}
	var cats := {}
	for it in items:
		var v := float(it.get("value", 10))
		if v < 0.0:
			return {"ok": false, "reason": "negative_value",
				"item_id": int(it.get("id", 0))}
		var milli := unit_milli(v) * _qty(it)
		var origin := str(it.get("origin", "created"))
		if not fig.has(origin): origin = "created"
		fig[origin] = int(fig[origin]) + milli
		var cat := str(it.get("category",
			it.get("kind", it.get("type", "uncategorised"))))
		cats[cat] = int(cats.get(cat, 0)) + milli
	var total_milli := 0
	var subtotal_display_sum := 0
	var cat_rows := {}
	for cat in cats:
		var m := int(cats[cat])
		total_milli += m
		subtotal_display_sum += display_of(m)
		cat_rows[cat] = {"milli": m, "display": display_of(m)}
	var total_display := display_of(total_milli)
	return {"ok": true,
		"created_milli": int(fig["created"]),
		"imported_milli": int(fig["imported"]),
		"exported_milli": int(fig["exported"]),
		"created": display_of(int(fig["created"])),
		"imported": display_of(int(fig["imported"])),
		"exported": display_of(int(fig["exported"])),
		"total_milli": total_milli,
		"total_display": total_display,
		"categories": cat_rows,
		"subtotal_display_sum": subtotal_display_sum,
		"rounding_residue": total_display - subtotal_display_sum,
		"residue_owner": "total figure",
		"item_count": items.size(),
		"appraisal_error_bound_milli": 0.5 * float(items.size()),
		"verify_row": "VERIFY-36.4-measurement",
		"label": LABEL}
static func save_load(items: Array) -> Array:
	# JSON round trip exactly as persistence would carry
	# the inventory; appraisal after must be identical.
	var parsed = JSON.parse_string(JSON.stringify(items))
	return parsed if parsed is Array else []
