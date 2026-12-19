extends RefCounted
## Prompt 19.17 sole owner: stock count columns at six figures.
## Exact evidence: genuine 0.47.05 stocks capture (19.7 crop-20,
## 200x75) and ref49 (80x25), cell-measured in 19.11: usable count
## LEFT-aligned x26, red unusable x33, labels x2, zero = "None".
## No genuine capture yet shows a six-figure count, so overflow form
## is interim, project-chosen, non-classic behind
## VRF-19.17-stock-count-columns; consumers report PARTIAL naming it.
## Bug fixed here: renderer clipped usable counts to 6 columns, so
## an imprecise six-figure count "100000?" rendered "100000" and
## read as exact -- the silently-wrong number this prompt forbids.
## Interim ruling, uniform on stocks and food: EXACT-WIDEN, never
## capped, never clipped. Categories cited 19.7, aggregation sums
## 19.12, precision/count-age 19.7/19.16, furniture 19.11, display
## partition 8.10: all cited, never restated.
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const REGISTER_IDS := ["VRF-19.17-stock-count-columns"]
const OPEN_IDS := REGISTER_IDS
const RULING := "exact-widen"
# column, x (or offset), base width, counts, trigger, overflow form,
# space taken from. Widths beyond the measured x26/x33 anchors are
# candidate interim, not baked classic widths.
const COLUMNS := [
    ["stocks_usable", 26, 6, "usable white aggregate (19.12)",
        "display longer than 6", "exact-widen; red column shifts right screen-wide",
        "blank separator column first, then red column position"],
    ["stocks_red", 33, 8, "unusable red aggregate (19.12)",
        "display longer than 8", "exact-widen rightwards",
        "empty row space right of red; frame is the only limit"],
    ["food_total", 16, 8, "Food Stores total incl. seeds (19.8)",
        "display longer than 8", "exact-widen rightwards",
        "empty space right of total row"],
    ["food_left", 8, 6, "Meat/Fish/Plant counts (19.8)",
        "display longer than 6", "exact-widen; right label/count pair shifts right",
        "gap before right pair, then right pair position"],
    ["food_right", 23, 6, "Seeds/Drink/Other counts (19.8)",
        "display longer than 6", "exact-widen rightwards",
        "empty space right of food block"],
    ["single_expanded", 2, 0, "single items, no count column (19.11)",
        "never", "no count to widen; parent category ruling stands alone",
        "label field only, CHR-LIST-truncation cited 8.7"],
]
# Boundary rendering: value, level, display, fits base usable width.
const BOUNDARIES := [
    [0, 5, "None", true],
    [99999, 5, "99999", true],
    [999999, 5, "999999", true],
    [1000000, 5, "1000000", false],
    [123456, 1, "100000?", false],
    [123456789, 5, "123456789", false],
    [123456789, 1, "100000000?", false],
]
const REFLOW_MOMENT := "layout computed from the full 91-row set; " \
    + "selection and scrolling never reflow; fortress menus " \
    + "auto-pause (14.14) so counts cannot change under the cursor; " \
    + "recompute only on screen open, mode toggle or precision change"
static func display_for(n: int, level: int) -> String:
    return Stocks19.count_display(n, level)
static func layout(rows: Array, pw: int = 80) -> Dictionary:
    # rows: dictionaries with display/red strings for ALL categories,
    # so the visible window never decides column positions.
    var count_w := 6
    var red_w := 8
    for r in rows:
        count_w = maxi(count_w, str(r.get("display", "")).length())
        red_w = maxi(red_w, str(r.get("red", r.get("forbidden_display", ""))).length())
    var red_x := maxi(33, 26 + count_w + 1)
    # Frame is the hard limit on the 80-column grid; even a
    # nine-figure pair (26+10+1+10=47) sits well inside it, and
    # exact-widen is never traded for a clip to fit.
    var fits := red_x + red_w <= maxi(79, pw - 1)
    return {"count_x": 26, "count_w": count_w, "red_x": red_x,
        "red_w": red_w, "ruling": RULING, "fits_frame": fits,
        "reflow": REFLOW_MOMENT}
static func food_layout(displays: Dictionary) -> Dictionary:
    var left_w := 6
    for k in ["meat", "fish", "plant"]:
        left_w = maxi(left_w, str(displays.get(k, "")).length())
    var right_w := 6
    for k in ["seeds", "drink", "other"]:
        right_w = maxi(right_w, str(displays.get(k, "")).length())
    var total_w := maxi(8, str(displays.get("total", "")).length())
    return {"left_w": left_w, "right_w": right_w, "total_w": total_w,
        "right_shift": left_w - 6, "ruling": RULING,
        "reflow": REFLOW_MOMENT}
static func sort_by_true_count(rows: Array) -> Array:
    # Sorting/selection read true counts, never display text: a
    # widened or imprecise display cannot reorder categories.
    var out := rows.duplicate()
    out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
        return int(a.get("count", 0)) > int(b.get("count", 0)))
    return out
static func text_frame(rows: Array, pw: int = 80) -> Dictionary:
    # Assertable surface (6.14): rendered stocks rows as text with
    # the per-column widths in force, diffed cell for cell.
    var lay := layout(rows, pw)
    var lines := []
    for r in rows:
        var line := ""
        line = line.rpad(2) + str(r.get("label", "")).substr(0, 23)
        line = line.rpad(int(lay["count_x"])) + str(r.get("display", ""))
        if str(r.get("red", "")) != "":
            line = line.rpad(int(lay["red_x"])) + str(r["red"])
        lines.append(line)
    return {"lines": lines, "layout": lay}
static func consumer_status() -> Dictionary:
    return {"status": "PARTIAL", "open_ids": OPEN_IDS}
static func validate() -> Array:
    var e := []
    if COLUMNS.size() != 6: e.append("columns")
    for c in COLUMNS:
        if "exact-widen" not in str(c[5]) and c[0] != "single_expanded":
            e.append("ruling " + str(c[0]))
    for b in BOUNDARIES:
        if display_for(int(b[0]), int(b[1])) != str(b[2]):
            e.append("boundary " + str(b[0]))
        if (str(b[2]).length() <= 6) != bool(b[3]):
            e.append("boundary fit " + str(b[0]))
    if Stocks19.CATEGORIES.size() != 91: e.append("categories cited 19.7")
    return e
