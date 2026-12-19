extends SceneTree
## Prompt 18.3 gate PARTIAL: three lists, reaction verbatim,
## unknown report-and-skip, register rows.
func _init() -> void:
	var fails := 0
	var C = load("res://scripts/job_name_catalogue.gd")
	var errs: Array = C.validate()
	if not errs.is_empty():
		fails += 1; print("validate ", errs)
	for line in C.print_lines(): print(line)
	var fixed_names: Array = []
	for r in C.fixed_rows(): fixed_names.append(r["name"])
	if fixed_names != ["Store Item in Stockpile",
			"Construct Building", "Dig Channel"]:
		fails += 1; print("fixed ", fixed_names)
	if C.idle_rows() != ["Sleep", "Eat", "Drink", "On Break",
			"No Job"]:
		fails += 1; print("idle ", C.idle_rows())
	# reaction fixture: raw NAME verbatim, lowercase kept
	var rn: String = C.resolve({"id": 1, "type": "reaction",
		"reaction": "MAKE_WOODEN_CHAIR",
		"reaction_name": "make wooden chair"})
	if rn != "make wooden chair":
		fails += 1; print("reaction name ", rn)
	# two reactions sharing a NAME display identically, two jobs
	if C.resolve({"id": 2, "reaction": "OTHER",
			"reaction_name": "make wooden chair"}) != rn:
		fails += 1; print("shared reaction name")
	# leads + idle resolve from own lists
	if C.resolve({"id": 3, "type": "channel"}) != "Dig Channel":
		fails += 1; print("channel lead")
	if C.resolve({"id": 4, "idle_status": "On Break"}) != "On Break":
		fails += 1; print("idle resolve")
	# unknown: candidate string, exactly 1 log line, continues
	C.reset_error_log()
	var u1: String = C.resolve({"id": 99, "type": "no_such_job"})
	var u2: String = C.resolve({"id": 99, "type": "no_such_job"})
	if u1 != "Unknown job" or u2 != "Unknown job":
		fails += 1; print("unknown ", u1, " ", u2)
	if C.error_log.size() != 1:
		fails += 1; print("error log ", C.error_log)
	# reaction with no NAME also report-and-skip
	C.reset_error_log()
	if C.resolve({"id": 100, "reaction": "NAMELESS"}) != "Unknown job":
		fails += 1; print("nameless reaction")
	if C.error_log.size() != 1:
		fails += 1; print("nameless log ", C.error_log)
	# anatomy consumer wired to owner
	var anat := FileAccess.get_file_as_string(
		"res://scripts/jobs_list_anatomy.gd")
	if not anat.contains("JobNameCatalogueOwner.resolve"):
		fails += 1; print("anatomy not wired")
	# register rows once each
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in [C.VRF_FIXED, C.VRF_REACTION, C.VRF_IDLE,
			C.VRF_UNKNOWN]:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id)
	print("verify_prompt_18_3_gate ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
