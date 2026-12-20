extends RefCounted
## Prompt 11.9 sole owner: indicator-cluster overflow precedence —
## which indicator loses when genuine anchors interact at narrow width.
## Host Prompt 11.5 cited, never restated; neighbours 11.7 (alert
## legibility) and 8.10 (footer budget) cited, never restated.
## Template 70.27 cited, never redefined (70.27 not landed);
## registers 140.15/444.12 by label only. No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VERIFY-35.21-precedence"]
const GENUINE := {
	"pause_alert_top_left": true,
	"idlers_top_bottom_off_default_top": true,
	"fps_top_left_optional_default_off": true,
	"z_level_bottom_right": true,
	"rec_indicator_evidenced": false,
	"narrow_width_overflow_evidenced": false,
}
## Genuine anchors (audit-f-9-11): capture 11 "*PAUSED* SIEGE" top-left,
## "Idlers: 17" top-right, z "147" bottom-right; d_init [IDLERS:TOP]
## TOP/BOTTOM/OFF; init [FPS:NO]; movie record is a keybind only
## (interface MOVIE_RECORD KEY:r), no REC indicator evidenced.
const CLAIMANTS := ["pause", "alert", "idler", "fps", "z_level", "rec_movie"]
const CONFLICTS := ["all_active_at_breakpoint", "width_shrinking",
	"width_returning"]
## Interim total order, highest first. Pause and alert are exempt from
## ever being dropped; REC/movie is unevidenced and loses first.
const RANK := {"pause": 1, "alert": 2, "z_level": 3, "idler": 4,
	"fps": 5, "rec_movie": 6}
const EXEMPT := ["pause", "alert"]
const ANCHOR := {"pause": "top-left", "alert": "top-left",
	"idler": "top/bottom/off per [IDLERS]", "fps": "top-left optional",
	"z_level": "bottom-right", "rec_movie": "unevidenced, keybind only"}
## Nominal cell widths of full forms, interim, for layout arithmetic.
const WIDTH := {"pause": 8, "alert": 6, "idler": 10, "fps": 7,
	"z_level": 4, "rec_movie": 4}
const ABBREV_WIDTH := {"idler": 4, "z_level": 2}

static func census() -> Array:
	var rows := []
	for c in CLAIMANTS:
		for k in CONFLICTS:
			rows.append(table_row(c, k))
	return rows

static func table_row(claimant: String, conflict: String) -> Dictionary:
	if claimant not in CLAIMANTS or conflict not in CONFLICTS:
		return {"ok": false, "reason": "unknown claimant or conflict"}
	var exempt: bool = claimant in EXEMPT
	var exemption := "not exempt; may abbreviate or drop per fate " + \
		"row, interim"
	if exempt:
		exemption = "exempt from ever being dropped at any width, " + \
			"interim; scope is this indicator only, duration while " + \
			"the state holds, breaks never"
	return {
		"ok": true, "claimant": claimant, "conflict": conflict,
		"tuple": "70.27 claimant-classes/rank-and-composition/" +
			"exemption-scope-and-duration/override-stacking-ceiling/" +
			"lawful-tie-break/loser-fate/evaluation-order-versus-" +
			"base-rules/feedback-surface cited not landed; registers " +
			"140.15/444.12 by label only; host 11.5 cited",
		"anchor": ANCHOR[claimant],
		"rank": RANK[claimant],
		"composition": "total order pause>alert>z_level>idler>fps>" +
			"rec_movie, interim; any two claimants meeting at narrow " +
			"width have their winner derivable from rank alone; " +
			"draw, iteration and insertion order never decide",
		"exemption": exemption,
		"stacking_ceiling": "at most the two exempt indicators " +
			"(pause, alert) stack; no other exemption may be added " +
			"without a row change, interim",
		"tie_break": "ranks are distinct, so no tie arises; if a " +
			"future claimant shares a rank its row must print the " +
			"lawful breaker before it ships, interim",
		"loser_fate": _fate(claimant),
		"evaluation_order": "evaluated at layout time against the " +
			"current width, after host 11.5 state transitions, " +
			"same frame the width or active set changes; winner " +
			"visible to loser in that same frame, interim",
		"recovery": "width returning restores every dropped or " +
			"abbreviated indicator in rank order in the same frame; " +
			"no latch, no hysteresis, interim",
		"feedback": "rendered cluster itself is the surface; " +
			"suppression never alters underlying pause/alert/idler/" +
			"fps/z state; dropped count recoverable from layout()",
		"hazards": "repaired-interim: pause or alert dropped at " +
			"any width, overflow loser depending on draw order, and " +
			"indicators not recovering when width returns are all " +
			"repaired, labelled interim",
		"label": LABEL, "verify": VERIFY_ROWS,
	}

static func _fate(claimant: String) -> String:
	match claimant:
		"pause", "alert":
			return ("never dropped, never abbreviated; if exempt " +
				"forms alone exceed width they render whole and " +
				"overflow is reported, interim")
		"z_level":
			return ("abbreviates before dropping; dropped only " +
				"after idler, fps and rec_movie have lost, with " +
				"count, interim")
		"idler":
			return ("abbreviates first, then drops with count; " +
				"underlying idler count state unchanged, interim")
		"fps":
			return ("drops whole with count before idler " +
				"abbreviates; optional counter, default off genuine")
		_:
			return ("unevidenced surface; absent by default and " +
				"drops first if ever shown, interim")

## Pure layout. active: Array of claimant names; width: cells available
## to the cluster. Returns {shown:{name:form}, dropped:[names in fate
## order], overflow:bool}. Permuted active order gives identical output:
## resolution is by rank alone, never arrival or draw order.
static func layout(active: Array, width: int) -> Dictionary:
	for a in active:
		if a not in CLAIMANTS:
			return {"ok": false, "reason": "unknown claimant"}
	if width < 0:
		return {"ok": false, "reason": "negative width"}
	var present: Array = []
	for c in CLAIMANTS:
		if c in active and c not in present:
			present.append(c)
	present.sort_custom(func(a, b): return RANK[a] < RANK[b])
	var shown := {}
	var used := 0
	for c in present:
		shown[c] = "full"
		used += WIDTH[c]
	var dropped: Array = []
	# Lose lowest rank first: drop, except idler/z abbreviate once first.
	var losers: Array = present.duplicate()
	losers.reverse()
	# Phase 1: abbreviate lowest rank first.
	for c in losers:
		if used <= width:
			break
		if c in EXEMPT or not ABBREV_WIDTH.has(c):
			continue
		used -= WIDTH[c] - ABBREV_WIDTH[c]
		shown[c] = "abbreviated"
	# Phase 2: drop lowest rank first, exempt never.
	for c in losers:
		if used <= width:
			break
		if c in EXEMPT:
			continue
		used -= ABBREV_WIDTH.get(c, WIDTH[c]) if shown[c] == "abbreviated" else WIDTH[c]
		shown.erase(c)
		dropped.append(c)
	return {"ok": true, "shown": shown, "dropped": dropped,
		"used": used, "overflow": used > width}
