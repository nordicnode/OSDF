extends SceneTree
func _init() -> void:
	var fails := 0
	var chk := func(c: bool, m: String) -> void:
		if not c: fails += 1; print("FAIL ", m)
	chk.call(ScrollSteps.step_for(Vector2i(1,0), false) == Vector2i(1,0), "normal 1")
	chk.call(ScrollSteps.step_for(Vector2i(1,1), false) == Vector2i(1,1), "diagonal 1x1")
	chk.call(ScrollSteps.step_for(Vector2i(1,0), true) == Vector2i(10,0), "fast x interim 10")
	chk.call(ScrollSteps.step_for(Vector2i(0,1), true) == Vector2i(0,10), "fast y interim 10")
	chk.call(ScrollSteps.z_step(false) == 1 and ScrollSteps.z_step(true) == 1, "z 1/1")
	chk.call(ScrollSteps.clamp_pos(Vector2i(-5,99), Vector2i.ZERO, Vector2i(10,10)) == Vector2i(0,10), "clamp overshoot discarded")
	var name32 := "A".repeat(32)
	chk.call(ScrollSteps.rename_accept_char(name32.left(31), "B") == name32.left(31) + "B", "32 accepted whole")
	chk.call(ScrollSteps.rename_accept_char(name32, "C") == name32, "33rd ignored")
	chk.call(ScrollSteps.rename_confirm("Old", "") == "Old", "empty keeps previous")
	chk.call(ScrollSteps.rename_accept_char("Ab", char(31)) == "Ab", "code31 rejected")
	chk.call(ScrollSteps.rename_accept_char("Ab", char(127)) == "Ab", "code127 rejected")
	chk.call(ScrollSteps.rename_accept_char("Ab", " ") == "Ab ", "space allowed")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-7.4-fast-scroll-step-x","VRF-7.4-fast-scroll-step-y","VRF-7.4-fast-scroll-step-z","VRF-7.4-hotkey-rename-max","VRF-7.4-hotkey-rename-charset"]:
		chk.call(reg.count("ID: " + id) == 1, "register once " + id)
	print("PROMPT_7_4_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL carried=422 discharged=8 fails=", fails)
	quit(1 if fails else 0)
