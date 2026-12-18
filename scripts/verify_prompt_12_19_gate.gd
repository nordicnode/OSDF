extends SceneTree
func _init() -> void:
	var MB = load("res://scripts/mode_boundary.gd")
	var fails: Array[String] = []
	if MB.TABLE.size() != 9: fails.append("nine rows")
	var names: Array = MB.TABLE.map(func(r): return r[0])
	if names != ["save/load","retire","abandon","fortress death","reclaim","unretire","new fortress","adventure visit","legends"]: fails.append("row names/order")
	var st := {"log":[{"text":"Urist has died.","seq":1}],"reports":[{"seq":2}],"pending":[{"seq":3,"text":"BOX"}],"flags":{"2":"C"},"unread":1}
	var sv: Dictionary = MB.apply_transition(st, "save/load")
	if sv["state"]["log"].size() != 1 or sv["state"]["pending"].size() != 1: fails.append("save/load preserve")
	for tr in ["retire","abandon","fortress death","reclaim","unretire","new fortress","adventure visit","legends"]:
		var r: Dictionary = MB.apply_transition(st, tr)
		if r["state"]["log"].size() != 0 or r["state"]["reports"].size() != 0 or r["state"]["pending"].size() != 0 or not r["state"]["flags"].is_empty() or r["state"]["unread"] != 0: fails.append("clear " + tr)
	# exactly once
	var sess = MB.LoadSession.new([{"seq":3},{"seq":4}])
	if sess.present_next()["seq"] != 3 or sess.ticks_advanced != 0: fails.append("present before ticks")
	if sess.dismiss() != 1 or sess.dismiss() != 0: fails.append("count -1 to 0")
	var sess2 = MB.LoadSession.new([{"seq":3},{"seq":4}], sess.consumed)
	if not sess2.present_next().is_empty(): fails.append("second load refire")
	# queue bound over-cap fail-closed
	var big: Array = []
	for i in 33: big.append({"seq":i})
	if MB.serialise_pending(big)["ok"]: fails.append("over-cap serialise")
	if MB.load_pending({"depth":33,"entries":big})["ok"]: fails.append("over-cap load silent")
	var okq: Dictionary = MB.serialise_pending([{"seq":1}])
	if not okq["ok"] or okq["depth"] != 1 or okq["serialised_bytes"] <= 0: fails.append("bound stated")
	# stored form + frame tag + rename stability
	var sf: Dictionary = MB.stored_form({"text":"Urist has died.","seq":1,"zoom_target_id":7,"location":{"frame":"fortress-embark","site_id":2,"coords":[3,4,5]}})
	if not sf["ok"] or sf["text"] != "Urist has died.": fails.append("stored form")
	if MB.stored_form({"text":"x","location":{"coords":[1,2]}})["ok"]: fails.append("untagged coords accepted")
	# cross-mode ageing freeze: sojourn identical survivor set
	var ents: Array = [{"seq":1,"tick":0},{"seq":2,"tick":90}]
	if MB.age_entries(ents, 100, 999999, 100).size() != 2: fails.append("sojourn mass-expire")
	if MB.age_entries(ents, 101, 0, 100).size() != 1: fails.append("owning age")
	# visibility/inheritance
	if MB.visible_to("fortA","fortB","fortress"): fails.append("cross-fortress visible")
	if MB.visible_to("fortA","fortA","adventure"): fails.append("adventure visible")
	if MB.visible_to("fortA","fortA","legends"): fails.append("legends visible")
	if not MB.visible_to("fortA","fortA","fortress"): fails.append("own invisible")
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in MB.VRF_IDS:
		if reg.count("\n" + id + "\n") != 1: fails.append("register " + id)
	if fails.is_empty(): print("PROMPT_12_19_GATE PASS PARTIAL carried=366 discharged=0")
	else: print("PROMPT_12_19_GATE FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
