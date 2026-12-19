extends RefCounted
## Prompt 19.16 sole owner: stocks scope and staleness.
## Exact-classic correction over spec premise: classic counts are
## LIVE item counts printed at current bookkeeper precision; what
## deteriorates as items/wealth are created or lost is precision,
## restored by Update Stockpile Records work in an office. There is
## no stale snapshot ledger and no as-of date on screen; rounded
## counts carry ? (19.7). Spec stale-snapshot model struck, not
## shipped. Scope/zoom/appraisal rows interim candidate
## project-chosen non-classic behind VRF-19.16 rows; precision
## table cited from 19.7, aggregation 19.12, never restated.
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const Agg19 = preload("res://scripts/stocks_aggregation.gd")
const REGISTER_IDS := ["VRF-19.16-stocks-scope-staleness",
	"VRF-19.16-stocks-staleness-trust",
	"VRF-19.16-wealth-appraisal-scope"]
const OPEN_IDS := REGISTER_IDS
# class, counted(white/red/none), zoom, event that changes row
const SCOPE := [
	["fortress_revealed", "white_or_red_by_flags", true, "creation/forbid"],
	["unrevealed_cavern_ruin", "none", false, "reveal/breach"],
	["sealed_revealed", "red", false, "opening a path"],
	["contained_closed", "white_or_red_by_flags", true, "container opened/moved"],
	["worn_carried_citizen", "red", true, "dropped/removed"],
	["merchant_trade_goods", "red", false, "trade completes"],
	["visitor_invader_equipment", "none", false, "death/drop on map"],
	["artifact_known", "white_or_red_by_flags", true, "discovery"],
	["artifact_unknown", "none", false, "discovery"],
	["corpse_body_part", "white_or_red_by_flags", true, "butchery/rot"],
	["liquid_powder_in_container", "white_or_red_by_flags", true, "emptied"],
	["off_map_in_transit", "none", false, "arrival on map"],
]
# consumer, reads, zero-true outcome
const CONSUMER_TRUST := [
	["kitchen_permissions", "true_stock", "job cancels, no negative stock"],
	["trade_offers", "true_stock", "offer refused at depot"],
	["manager_conditions", "displayed_precision_count",
		"order may over/under-produce until precision restored"],
	["stocks_screen", "live_count_at_current_precision", "None"],
	["wealth_appraisal", "appraisal_scope_live", "broker message if no broker"],
]
const QUIRK_ROW := {"stale_count_exploit": "no stale snapshot exists; " \
	+ "rounded-count manager over-production is classic quirk, " \
	+ "preserved, never silently fixed",
	"refresh_guarantee": "precision only falls with item/wealth " \
	+ "change and only rises via Update Stockpile Records; " \
	+ "bounded below by level 1, never unbounded staleness"}
static func classify(it: Dictionary) -> String:
	if bool(it.get("off_map", false)): return "off_map_in_transit"
	if bool(it.get("artifact", false)) \
			and not bool(it.get("discovered", true)):
		return "artifact_unknown"
	if not bool(it.get("revealed", true)):
		return "unrevealed_cavern_ruin"
	var owner := str(it.get("owner", "fortress"))
	if owner == "merchant": return "merchant_trade_goods"
	if owner in ["visitor", "invader"]:
		return "visitor_invader_equipment"
	if bool(it.get("sealed", false)): return "sealed_revealed"
	if bool(it.get("worn", false)) or bool(it.get("carried", false)):
		return "worn_carried_citizen"
	if bool(it.get("artifact", false)): return "artifact_known"
	var kind := str(it.get("kind", it.get("type", ""))).to_lower()
	if kind in ["corpse", "body_part", "remains"]:
		return "corpse_body_part"
	if kind in ["drink", "liquid", "powder"] \
			and bool(it.get("contained", false)):
		return "liquid_powder_in_container"
	if bool(it.get("contained", false)): return "contained_closed"
	return "fortress_revealed"
static func scope_row(cls: String) -> Array:
	for r in SCOPE:
		if r[0] == cls: return r
	return []
static func counted_items(items: Array) -> Array:
	var out := []
	for it in items:
		if str(scope_row(classify(it))[1]) != "none":
			out.append(it)
	return out
static func zoom_allowed(it: Dictionary) -> bool:
	return bool(scope_row(classify(it))[2])
static func rows(items: Array, level: int) -> Array:
	# Live count, current precision: theft/destruction/creation
	# enter immediately; only rounding hides exactness.
	var out := []
	for r in Agg19.aggregate(counted_items(items))["rows"]:
		out.append({"label": r["label"], "white": r["white"],
			"red": r["red"],
			"display": Stocks19.count_display(int(r["white"]), level),
			"red_display": Stocks19.count_display(int(r["red"]), level) \
				if int(r["red"]) > 0 else "",
			"as_of": "", "stale_marker": ""})
	return out
static func precision_step(level: int, desired: int,
		changed_items: int, records_work: bool) -> Dictionary:
	# Interim deterioration/restore rates behind VRF row: heavy
	# change drops one level (floor 1); records work raises one
	# level toward desired (office required above level 1).
	var next := clampi(level, 1, 5)
	if records_work:
		next = mini(clampi(desired, 1, 5), next + 1)
	elif changed_items >= 100 and next > 1:
		next -= 1
	return {"level": next, "desired": clampi(desired, 1, 5),
		"office_required": clampi(desired, 1, 5) > 1}
static func appraisal_items(items: Array) -> Array:
	# Wealth scope: fortress property on map and revealed only;
	# merchant/visitor/unrevealed/off-map never inflate it.
	var out := []
	for it in items:
		if classify(it) in ["fortress_revealed", "contained_closed",
				"worn_carried_citizen", "artifact_known",
				"corpse_body_part", "liquid_powder_in_container",
				"sealed_revealed"]:
			out.append(it)
	return out
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS}
static func validate() -> Array:
	var e := []
	if SCOPE.size() != 12: e.append("scope12")
	if CONSUMER_TRUST.size() != 5: e.append("consumers5")
	var seen := {}
	for r in SCOPE:
		if seen.has(r[0]): e.append("dup " + str(r[0]))
		seen[r[0]] = true
	return e
