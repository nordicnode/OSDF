extends SceneTree
## Prompt 15.1 gate PASS PARTIAL VRF-15.1-cursor-blink-period
const Owner = preload("res://scripts/look_action_keys.gd")
func _init() -> void:
	var fails: Array = []
	if Owner.BINDS != {"enter":"k","forbid":"f","dump":"d","melt":"m","hide":"h","follow":"F"}: fails.append("binds")
	for t in [0,49,100]:
		if not Owner.cursor_shown(t): fails.append("blink shown %d" % t)
	for t in [50,99]:
		if Owner.cursor_shown(t): fails.append("blink hidden %d" % t)
	if not Owner.selection_steady(0) or not Owner.selection_steady(50): fails.append("steady")
	if Owner.page_size(25) != 22 or Owner.page_size(3) != 1 or Owner.page_size(0) != 1: fails.append("page size")
	if Owner.page_move(0,"*",100,25) != 22 or Owner.page_move(90,"*",100,25) != 99 or Owner.page_move(5,"/",100,25) != 0: fails.append("paging clamp")
	# Genuine look-precision-identity: single-step wraps both ways.
	if Owner.page_move(0,"+",9,25) != 1 or Owner.page_move(8,"+",9,25) != 0 or Owner.page_move(0,"-",9,25) != 8: fails.append("browse wrap")
	if Owner.move(Vector3i(5,5,5),1,-1,1,false,100,100,20) != Vector3i(6,4,6): fails.append("move diag z")
	if Owner.move(Vector3i(5,5,5),1,0,0,true,100,100,20) != Vector3i(15,5,5): fails.append("shift10")
	if Owner.enter_look(true)["paused"] != true or Owner.enter_look(false)["pause_changed"]: fails.append("enter pause")
	var ex: Dictionary = Owner.exit_look(Vector3i(3,4,5), true)
	if ex["camera_moved"] or ex["pause_changed"] or ex["flags_cleared"] or ex["job_issued"]: fails.append("esc invariants")
	var worn := {"forbidden":true,"dump":false,"melt":false,"hide":false}
	if not Owner.toggle_flag(worn,"f",false) or worn["forbidden"]: fails.append("unforbid worn")
	if Owner.display_name("sock", worn) != "sock": fails.append("braces vanish")
	if not Owner.toggle_flag(worn,"f",false) or Owner.display_name("sock", worn) != "{sock}": fails.append("reforbid braces")
	for k in ["m","d","h"]:
		var it := {"forbidden":false,"dump":false,"melt":false,"hide":false}
		Owner.toggle_flag(it,k,false)
		if not bool(it[Owner.FLAG_KEYS[k]]): fails.append("toggle on "+k)
		Owner.toggle_flag(it,k,false)
		if bool(it[Owner.FLAG_KEYS[k]]): fails.append("toggle off "+k)
	var mixed := [{"forbidden":true},{"forbidden":false},{"forbidden":true}]
	if Owner.rectangle_set(mixed,"f",true) != 1: fails.append("rectangle changed count")
	for it in mixed:
		if not it["forbidden"]: fails.append("rectangle set never toggles off")
	if Owner.rectangle_set(mixed,"f",false) != 3: fails.append("rectangle clear")
	if Owner.action_allowed("f","item",true,false): fails.append("hidden no action")
	if Owner.action_allowed("f","creature",false,false): fails.append("flag creature refused")
	if not Owner.action_allowed("F","creature",false,false): fails.append("follow creature")
	if Owner.action_allowed("c","terrain",false,false): fails.append("arena key fortress refused")
	if not Owner.action_allowed("c","terrain",false,true): fails.append("arena key arena")
	if Owner.action_allowed("n","item",false,false): fails.append("unattested nickname refused")
	if Owner.lifetime("load",false) != "discharged_to_classic_starting_state_never_phantom": fails.append("dead target")
	if Owner.lifetime("detail_return",true) != "same_tile_and_selection_restored": fails.append("detail return")
	var c: Dictionary = Owner.census()
	if c["binds"] != 6 or c["flag_keys"] != 4 or c["blink_cycle"] != 100: fails.append("census")
	if fails.is_empty(): print("verify_prompt_15_1_gate PASS PARTIAL binds k f d m h F blink 100 page reserve 3 VRF-15.1-cursor-blink-period"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
