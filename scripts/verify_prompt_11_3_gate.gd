extends SceneTree
func _init() -> void:
	var fails := 0
	var TA = load("res://scripts/tab_arrangements.gd")
	if TA.ARRANGEMENTS.size() != 5: fails += 1
	var cur := 0
	for i in 5: cur = TA.next_arrangement(cur)
	if cur != 0: fails += 1 # wrap
	if TA.SURVIVORS.size() != 5: fails += 1
	var s = TA.survivors({"paused":true,"alert":"SIEGE","fps_on":false})
	if s != ["pause","alerts","idlers","zlevel"]: fails += 1
	var s2 = TA.survivors({"paused":true,"alert":"SIEGE","fps_on":true})
	if s2.size() != 5: fails += 1
	if TA.ANNOUNCEMENT_LINES != 1: fails += 1
	if TA.ANNOUNCEMENT_RESERVED_ROWS != 0: fails += 1
	if TA.MINIMAP_MARKER != "X": fails += 1
	if TA.minimap_tiles_per_cell(192,192,32,16) != Vector2i(6,12): fails += 1
	if TA.minimap_tiles_per_cell(192,192,0,0) != Vector2i.ZERO: fails += 1
	# layout table agrees: 5 arrangements
	var FL = load("res://scripts/fortress_layout_table.gd")
	if FL.ARRANGEMENT_COUNT != 5: fails += 1
	if FL.TAB_ARRANGEMENTS.size() != 5: fails += 1
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-11.3-tab-arrangement-set","VRF-11.3-minimap-placement","VRF-11.3-ban-list","VRF-14.7-fps-counter-position"]:
		if reg.count("ID: " + id) != 1: fails += 1
	print("PROMPT_11_3_GATE %s fails=%d arrangements=5 survivors=5" % ["PASS PARTIAL" if fails==0 else "FAIL", fails])
	quit(1 if fails else 0)
