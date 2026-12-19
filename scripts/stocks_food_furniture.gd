extends RefCounted
## Prompt 19.11 sole owner: stocks + food screen furniture.
## Exact evidence overrides spec interim mocks (struck, not shipped):
## genuine 0.47.05 ref49-status-stocks 80x25 and live stocks-capture
## crop-20 200x75, cell-measured both sizes: title "The Wealth of
## <fort>" on top frame, NO header/grouping state/headings, 91 labels
## (19.7 owner) at x2 from y2, usable count LEFT-aligned x26, red
## unusable x33, zero prints "None" dark grey (never 0), exact count
## light grey, imprecise ? olive, red dark red; selection brightens
## label to white, None to light grey, red to bright red (measured);
## exact/? selected brightening interim inference, VRF open.
## Footer fixed columns both sizes: Tab: Mode x2 (label white),
## z: Zoom x40, v: View x53, m: Melt/f: Forbid/d: Dump x64 rows
## ph-4/ph-3/ph-3... d row ph-2 with h: Hide x72; keys bright green,
## grouped z/v/m/f/d/h labels dark grey. Rows y2..ph-5, footer
## ph-4..ph-2, frame ph-1. Tab toggles grouped/single (19.10
## precedence cited, never re-ruled); single replaces list, no inline
## expansion. Food: NO z-J screen (19.8 ref45); Food Stores block on
## [z] main, rows cited from status_food_stores, empty = None rows,
## no forecast/verdict. CHR-LIST-selector, CHR-LIST-indicator,
## CHR-LIST-reservation, CHR-LIST-paging, CHR-LIST-truncation cited
## from Prompt 8.7, never redefined. Bookkeeper precision cited
## 19.7/99.11/354.10 under 102.2 count-display contract;
## VRF-102.2-count-display open, exact-at-low-precision forbidden.
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const Shell19 = preload("res://scripts/status_stocks_shell.gd")
const Food19 = preload("res://scripts/status_food_stores.gd")
const Cols19 = preload("res://scripts/stocks_count_columns.gd")
const LABEL_X := 2
const COUNT_X := 26
const RED_X := 33
const FIRST_ROW_Y := 2
const LABEL_MAX_W := 23
const FOOTER := [
	["Tab", "Mode", 2, -3, "white"],
	["z", "Zoom", 40, -3, "grouped_dark_grey"],
	["v", "View", 53, -3, "grouped_dark_grey"],
	["m", "Melt", 64, -4, "grouped_dark_grey"],
	["f", "Forbid", 64, -3, "grouped_dark_grey"],
	["d", "Dump", 64, -2, "grouped_dark_grey"],
	["h", "Hide", 72, -2, "grouped_dark_grey"],
]
const STRUCK_MOCKS := ["Grouped", "Ungrouped", "Category", "Usable",
	"Unusable", "(none)", "Meals", "Esc: Back"]
const REGISTER_IDS := ["VRF-19.11-stocks-labels",
	"VRF-19.11-stocks-count-columns", "VRF-19.11-stocks-header-footer",
	"VRF-19.11-stocks-expanded-zero", "VRF-19.11-food-title-rows",
	"VRF-19.11-food-count-empty"]
const DISCHARGED := ["VRF-19.11-stocks-labels",
	"VRF-19.11-stocks-header-footer", "VRF-19.11-food-title-rows"]
const OPEN_IDS := ["VRF-19.11-stocks-count-columns",
	"VRF-19.11-stocks-expanded-zero", "VRF-19.11-food-count-empty",
	"VRF-102.2-count-display"]
static func visible_rows(ph: int) -> int:
	return maxi(1, ph - 6)
static func count_colour(display: String, selected: bool, red: bool) -> String:
	if red: return "bright_red" if selected else "dark_red"
	if display == "None": return "light_grey" if selected else "dark_grey"
	if display.ends_with("?"): return "yellow" if selected else "olive"
	return "white" if selected else "light_grey"
static func stocks_frame(items: Array, precision: int, sel: int, ph: int) -> Dictionary:
	var rows := Shell19.stocks_rows(items, precision)
	# 19.17: exact-widen layout from full row set.
	var lay: Dictionary = Cols19.layout(rows)
	var vis := visible_rows(ph)
	sel = clampi(sel, 0, maxi(0, rows.size() - 1))
	var off := maxi(0, sel - vis + 1) if sel >= vis else 0
	var out := []
	for i in range(off, mini(rows.size(), off + vis)):
		var r: Dictionary = rows[i]
		out.append({"index": i, "y": FIRST_ROW_Y + i - off,
			"label": str(r["label"]).substr(0, LABEL_MAX_W),
			"label_x": LABEL_X, "selected": i == sel,
			"count": str(r["display"]), "count_x": int(lay["count_x"]),
			"count_w": int(lay["count_w"]),
			"count_colour": count_colour(str(r["display"]), i == sel, false),
			"red": str(r["forbidden_display"]), "red_x": int(lay["red_x"]),
			"red_w": int(lay["red_w"]),
			"red_colour": count_colour(str(r["forbidden_display"]), i == sel, true)})
	return {"title_form": "The Wealth of %s", "rows": out, "layout": lay,
		"total_rows": rows.size(), "offset": off, "footer": FOOTER}
static func single_frame(items: Array, category_label: String, sel: int, ph: int) -> Dictionary:
	const Anat = preload("res://scripts/status_anatomy_stocks.gd")
	var singles := Anat.single_rows(items, category_label)
	var vis := visible_rows(ph)
	sel = clampi(sel, 0, maxi(0, singles.size() - 1))
	var off := maxi(0, sel - vis + 1) if sel >= vis else 0
	var out := []
	for i in range(off, mini(singles.size(), off + vis)):
		var s: Dictionary = singles[i]
		var flags := ""
		for f in ["forbidden", "dump", "melt", "hide"]:
			if bool(s[f]): flags += " {%s}" % ("hidden" if f == "hide" else f)
		out.append({"index": i, "y": FIRST_ROW_Y + i - off, "x": LABEL_X,
			"label": (str(s["label"]) + flags), "selected": i == sel})
	return {"rows": out, "empty_label": "None" if singles.is_empty() else "",
		"total_rows": singles.size(), "footer": FOOTER}
static func food_frame(items: Array, level: int) -> Dictionary:
	var s := Food19.summary(items, level)
	var rows := []
	for r in Food19.ROWS:
		rows.append({"label": r[0], "key": r[1],
			"display": str(s["display"][r[1]]),
			"colour": r[3]})
	return {"rows": rows, "screen": "z_main_food_stores",
		"forecast": "", "verdict": ""}
static func validate() -> Array:
	var e := []
	if Stocks19.CATEGORIES.size() != 91: e.append("labels")
	if FOOTER.size() != 7: e.append("footer")
	if Food19.ROWS.size() != 7: e.append("food rows")
	if visible_rows(25) != 19 or visible_rows(75) != 69: e.append("vis")
	return e
