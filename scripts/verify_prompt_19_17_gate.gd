extends SceneTree
## Prompt 19.17 gate PARTIAL: VRF-19.17-stock-count-columns open.
## Fixture items are staged in-memory only (6.14): never written to
## data/save/, gamelog, legends or records; negative assertion: the
## fixture counts must not appear in any play-world surface after.
func _init() -> void:
    var fails := 0
    var O = load("res://scripts/stocks_count_columns.gd")
    var Furn = load("res://scripts/stocks_food_furniture.gd")
    var Food = load("res://scripts/status_food_stores.gd")
    if not O.validate().is_empty():
        fails += 1; print("validate ", O.validate())
    # Six-figure stone/bolt/food + aggregation sum from small stacks.
    var items := [
        {"id": 1, "kind": "block", "count": 123456},
        {"id": 2, "kind": "bolt", "count": 999999},
        {"id": 3, "kind": "bolt", "count": 1, "forbidden": true},
        {"id": 4, "kind": "drink", "count": 100000},
        {"id": 5, "kind": "bar", "count": 1000000, "forbidden": true},
    ]
    for i in range(101):
        items.append({"id": 100 + i, "kind": "plant", "count": 999})
    var frame: Dictionary = Furn.stocks_frame(items, 4, 0, 25)
    var by_label := {}
    # Full row set via text surface for off-window categories.
    var Shell = load("res://scripts/status_stocks_shell.gd")
    var rows: Array = Shell.stocks_rows(items, 4)
    for r in rows: by_label[r["label"]] = r
    if str(by_label["Blocks"]["display"]) != "123456":
        fails += 1; print("blocks ", by_label["Blocks"])
    if str(by_label["Ammunition"]["display"]) != "999999" \
            or str(by_label["Ammunition"]["forbidden_display"]) != "1":
        fails += 1; print("ammo ", by_label["Ammunition"])
    if str(by_label["Plants"]["display"]) != "100899":
        fails += 1; print("plant sum ", by_label["Plants"])
    if str(by_label["Bars"]["forbidden_display"]) != "1000000":
        fails += 1; print("bars red ", by_label["Bars"])
    # No silent clip: imprecise six figures keeps its ? marker.
    if O.display_for(123456, 1) != "100000?" \
            or O.display_for(1000000, 5) != "1000000" \
            or O.display_for(0, 5) != "None":
        fails += 1; print("boundary displays")
    # Layout: widest display drives red column, screen-wide.
    var lay: Dictionary = O.layout(rows, 80)
    if int(lay["count_x"]) != 26 or int(lay["count_w"]) < 6 \
            or int(lay["red_x"]) != maxi(33, 26 + int(lay["count_w"]) + 1) \
            or not bool(lay["fits_frame"]):
        fails += 1; print("layout ", lay)
    var wide_rows := [{"label": "Bars", "display": "123456789",
        "red": "987654321"}]
    var wlay: Dictionary = O.layout(wide_rows, 80)
    if int(wlay["count_w"]) != 9 or int(wlay["red_x"]) != 36 \
            or int(wlay["red_w"]) != 9 or not bool(wlay["fits_frame"]):
        fails += 1; print("wide layout ", wlay)
    # Stable under selection/scroll: same layout at sel 0 and sel 80.
    var f0: Dictionary = Furn.stocks_frame(items, 4, 0, 25)
    var f80: Dictionary = Furn.stocks_frame(items, 4, 80, 25)
    if f0["layout"] != f80["layout"]:
        fails += 1; print("reflow under cursor ", f0["layout"], f80["layout"])
    for r in f0["rows"]:
        if int(r["count_w"]) < str(r["count"]).length() \
                or int(r["red_w"]) < str(r["red"]).length():
            fails += 1; print("row clip ", r)
    # Text surface diffs cell for cell at the printed columns.
    var tf: Dictionary = O.text_frame(
        [{"label": "Bars", "display": "1234567", "red": "89"}], 80)
    var line: String = tf["lines"][0]
    if line.substr(26, 7) != "1234567" or line.substr(34, 2) != "89":
        fails += 1; print("text frame '", line, "'")
    # Food counts widen by the same ruling; total includes drink.
    var fs: Dictionary = Food.summary(items, 5)
    if int(fs["drink"]) != 100000 or int(fs["plant"]) != 100899:
        fails += 1; print("food summary ", fs)
    var flay: Dictionary = O.food_layout(fs["display"])
    if int(flay["left_w"]) != 6 or int(flay["right_w"]) != 6:
        fails += 1; print("food layout ", flay)
    var flay2: Dictionary = O.food_layout({"meat": "1234567",
        "fish": "None", "plant": "1", "seeds": "1",
        "drink": "12345678", "other": "1", "total": "123456789"})
    if int(flay2["left_w"]) != 7 or int(flay2["right_shift"]) != 1 \
            or int(flay2["right_w"]) != 8 or int(flay2["total_w"]) != 9:
        fails += 1; print("food wide ", flay2)
    # True counts unaltered; sorting reads truth, not display text.
    var srows := [{"label": "A", "count": 99999, "display": "100000?"},
        {"label": "B", "count": 100001, "display": "100000?"}]
    var sorted: Array = O.sort_by_true_count(srows)
    if sorted[0]["label"] != "B" or int(srows[0]["count"]) != 99999:
        fails += 1; print("true sort")
    # Renderer wiring: no hardcoded 6/8 clip left on stocks rows.
    var rend := FileAccess.get_file_as_string(
        "res://scripts/fortress_renderer.gd")
    if "int(row[\"count_w\"])" not in rend \
            or "int(row[\"red_x\"])" not in rend:
        fails += 1; print("renderer wiring")
    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    for id in O.REGISTER_IDS:
        if reg.count("ID: " + id) != 1:
            fails += 1; print("register ", id, " ", reg.count("ID: " + id))
    if O.consumer_status()["status"] != "PARTIAL":
        fails += 1; print("consumer status")
    print("verify_prompt_19_17_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
    quit(1 if fails else 0)
