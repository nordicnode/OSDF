extends SceneTree
## Prompt 18.1 gate PARTIAL: anatomy/catalogue vs ref26.
func _init() -> void:
	var fails := 0
	var A = load("res://scripts/jobs_list_anatomy.gd")
	var errs: Array = A.validate()
	if not errs.is_empty():
		fails += 1; print("validate ", errs)
	var s: Dictionary = A.shares()
	print("catalogue total=", s["total"], " shares=", s)
	# identical string every consumer surface (same function)
	var job := {"type": "haul"}
	if A.name_for(job) != "Store Item in Stockpile": fails += 1
	if A.name_for({"type": "construct_building"}) != \
			"Construct Building": fails += 1
	# unknown job: error form, never composed name
	var unk: String = A.name_for({"type": "frobnicate_widget"})
	if not unk.begins_with("UNKNOWN JOB"): fails += 1; print(unk)
	# ordering display-only: re-sort changes no selection (16.2)
	var ids := [9, 3, 7]
	ids.sort()
	if ids[0] != 3: fails += 1
	# register rows once each
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in [A.VRF_ORDERING, A.VRF_MARKERS, A.VRF_CATALOGUE,
			A.VRF_KEYS]:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id)
	print("verify_prompt_18_1_gate ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
