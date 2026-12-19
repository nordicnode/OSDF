class_name UnitListScale
extends RefCounted
## Prompt 17.6 sole owner: unit-list counts/identity at scale.
## Exact evidence viewed decent-sized: unitlist-capture
## 06-deadmissing-big.png genuine 0.47.05 -- tab counts exact
## "Citizens (26) Pets/Livestock (18) Others (35)
## Dead/Missing (6)", and two identical "Kea / Deceased" rows.
## Exact DF therefore renders identical rows identically; the
## spec disambiguator display is struck, identity is the stable
## unit id internally (8.9 cited, never reinvented). Count
## width/retention at extreme scale uncaptured: interim exact-
## widen + explicit-none retention behind VRF-17.6-unit-list-scale.
## Categories 17.3, membership 17.5, rows/order 17.2, partition 8.10.
const VRF := "VRF-17.6-unit-list-scale"
const TAB_NAMES := ["Citizens", "Pets/Livestock", "Others", "Dead/Missing"]
const REPORT_FIGURE := 10000 # interim accounting figure, not a bound
const REFRESH := "every_render_from_listed_set"
# tab: [count_width, overflow_trigger, overflow_form, space_from]
const COUNT_ROWS := {
	0: ["exact_digits", "none", "exact_widen", "tab_gap_8.10"],
	1: ["exact_digits", "none", "exact_widen", "tab_gap_8.10"],
	2: ["exact_digits", "none", "exact_widen", "tab_gap_8.10"],
	3: ["exact_digits", "none", "exact_widen", "tab_gap_8.10"],
}
static func count_label(tab: int, count: int) -> String:
	# Exact-widen: full count always, never clipped/capped.
	return "%s (%d)" % [TAB_NAMES[clampi(tab, 0, 3)], maxi(0, count)]
static func count_width(count: int) -> int:
	return str(maxi(0, count)).length()
## Row identity: display unchanged (identical rows exact, Kea/Kea),
## landing/selection by stable unit id, never row text or position.
static func row_identity(units: Array, displays: Array) -> Array:
	var out: Array = []
	for i in range(units.size()):
		out.append({"id": int(units[i].get("id", -1)),
			"display": str(displays[i]) if i < displays.size() else "",
			"index": i})
	return out
static func index_of_id(units: Array, uid: int) -> int:
	for i in range(units.size()):
		if int(units[i].get("id", -2)) == uid: return i
	return -1
## Selection survives count/order changes by id; removed target
## clamps to nearest row, never lands on a same-name twin by text.
static func resolve_selected_id(units: Array, uid: int, fallback_index: int) -> int:
	var idx := index_of_id(units, uid)
	if idx >= 0: return idx
	if units.is_empty(): return -1
	return clampi(fallback_index, 0, units.size() - 1)
## Dead/missing retention: explicit none (interim). No event purges:
## burial/memorialisation/body discovery cite their owners and
## change status only (17.5 transition), entry retained. Past
## REPORT_FIGURE accumulation is reported, never silently dropped.
static func retention_accounting(dead_missing_count: int) -> Dictionary:
	return {"bound": "none", "retained": dead_missing_count,
		"purged": 0, "report": dead_missing_count >= REPORT_FIGURE,
		"report_figure": REPORT_FIGURE}
static func retention_after_event(event: String) -> String:
	if event in ["burial", "memorialisation", "body_discovery", "ghost_manifestation"]:
		return "retained_status_only"
	return "retained"
static func validate() -> Array[String]:
	var errs: Array[String] = []
	if COUNT_ROWS.size() != 4: errs.append("count rows")
	if count_label(0, 123456) != "Citizens (123456)": errs.append("widen")
	if count_label(3, 6) != "Dead/Missing (6)": errs.append("label")
	return errs
