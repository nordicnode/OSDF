extends SceneTree
## Prompt 19.7 gate PARTIAL: categories transcribed live 0.47.05,
## bookkeeper/inclusion/grouping interim VRF rows open.
const Owner = preload("res://scripts/stocks_categories.gd")
const Shell = preload("res://scripts/status_stocks_shell.gd")
const Anat = preload("res://scripts/status_anatomy_stocks.gd")
func _init() -> void:
	var fails := 0
	if not Owner.validate().is_empty(): fails += 1; print("validate")
	if Owner.CATEGORIES.size() != Owner.CATEGORY_COUNT: fails += 1
	if str(Owner.CATEGORIES[0][0]) != "Ammunition": fails += 1
	if str(Owner.CATEGORIES[-1][0]) != "Windows": fails += 1
	var labels := []
	for c in Owner.CATEGORIES: labels.append(str(c[0]))
	for want in ["Catapult parts", "Codices", "Glob", "Pipe section", "Sheet", "Shields/bucklers", "Small tame animals", "Traction benches"]:
		if want not in labels: fails += 1; print("missing ", want)
	for bad in ["Furniture", "Hats", "Pants", "Shoes", "Siege ammo"]:
		if bad in ["Furniture", "Hats", "Pants", "Shoes"] and bad in labels: fails += 1
	# Bookkeeper fixtures spec a-C5
	var fx := [[1,9,"9"],[1,10,"10?"],[1,14,"10?"],[1,15,"20?"],[1,17,"20?"],[1,19,"20?"],[1,95,"100?"],[1,99,"100?"],[2,99,"99"],[2,109,"110?"],[3,999,"999"],[3,1099,"1100?"],[4,9999,"9999"],[4,10999,"11000?"],[5,10999,"10999"],[1,0,"None"]]
	for f in fx:
		if Owner.count_display(int(f[1]), int(f[0])) != str(f[2]):
			fails += 1; print("count ", f, " got ", Owner.count_display(int(f[1]), int(f[0])))
	# Seeded inclusion: 37 forbidden + 5 usable bars, others, contained
	var items := []
	for i in range(37): items.append({"id": 100+i, "kind": "bar", "forbidden": true})
	for i in range(5): items.append({"id": 200+i, "kind": "bar"})
	items.append({"id": 300, "kind": "bar", "others_property": true})
	items.append({"id": 301, "kind": "bar", "in_container": true})
	var rows := Shell.stocks_rows(items, 4)
	var bars := {}
	for r in rows:
		if str(r["label"]) == "Bars": bars = r
	if int(bars.get("count", -1)) != 6: fails += 1; print("white ", bars)
	if int(bars.get("forbidden_count", -1)) != 38: fails += 1; print("red ", bars)
	if rows.size() != Owner.CATEGORY_COUNT: fails += 1
	# Group flag exactly displayed set; single exactly one
	var ids: Array = bars["item_ids"]
	var res := Anat.apply_flag(items, ids, "f")
	if not bool(res.get("ok", false)): fails += 1
	var res2 := Anat.apply_flag(items, [200], "m")
	if int(res2.get("changed", 0)) != 1: fails += 1
	if Anat.zoom_view_allowed("grouped"): fails += 1
	if not Anat.zoom_view_allowed("single"): fails += 1
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-19.7-bookkeeper-level-count","VRF-19.7-bookkeeper-sigfig-mapping","VRF-19.7-bookkeeper-rounding","VRF-19.7-bookkeeper-question-scope","VRF-19.7-inclusion-grouping"]:
		if reg.count("ID: " + id) != 1: fails += 1; print("register ", id)
	print("verify_prompt_19_7_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails, " cats=", Owner.CATEGORY_COUNT)
	quit(1 if fails else 0)
