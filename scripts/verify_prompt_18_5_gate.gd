extends SceneTree
## Prompt 18.5 gate PARTIAL: staged hidden hauling, covert
## agent, hidden-blocker cancellation; negative assertions;
## discovery flips exactly pinned rows; cleanup unchanged.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/job_disclosure.gd")
	var errs: Array = O.validate()
	if not errs.is_empty():
		fails += 1; print("validate ", errs)
	if O.ROWS.size() != 13:
		fails += 1; print("rows ", O.ROWS.size())
	# Staged fixture jobs (6.14 knowledge block form: plain
	# dictionaries, no play-world writes).
	var hidden_haul := {"id": 1, "job_class": "hauling",
		"target_discovered": false, "x": 40, "y": 40, "z": 2,
		"target_name": "Hidden Artifact"}
	var covert := {"id": 2,
		"job_class": "villain_agent_covert",
		"target_discovered": false, "exposed": false,
		"x": 41, "y": 41, "z": 2}
	var fortress := {"id": 3,
		"job_class": "fortress_work_manager",
		"target_discovered": true, "x": 5, "y": 5, "z": 10}
	var jobs := [hidden_haul, covert, fortress]
	var before := jobs.duplicate(true)
	# Negative: [j], every side surface, counts, zoom.
	if O.visible_count(jobs) != 1:
		fails += 1; print("count ", O.visible_count(jobs))
	for surface in O.SURFACES:
		if O.surface_visible(hidden_haul, surface):
			fails += 1; print("haul leak ", surface)
		if O.surface_visible(covert, surface):
			fails += 1; print("covert leak ", surface)
		if not O.surface_visible(fortress, surface):
			fails += 1; print("fortress hidden ", surface)
	if not O.zoom_target(hidden_haul).is_empty():
		fails += 1; print("haul zoom leak")
	if not O.zoom_target(covert).is_empty():
		fails += 1; print("covert zoom leak")
	var n: Dictionary = O.naming(hidden_haul)
	if str(n["target"]) != "unknown":
		fails += 1; print("naming leak ", n)
	# Cancellation specificity: hidden creature blocker.
	var rung: String = O.specificity(
		"INTERRUPTED_BY_CREATURE", false)
	if rung != "generic interrupted wording":
		fails += 1; print("rung ", rung)
	var later: String = O.specificity(
		"INTERRUPTED_BY_CREATURE", true, false)
	if later != "original generic retained":
		fails += 1; print("retroactive upgrade ", later)
	var known: String = O.specificity(
		"INTERRUPTED_BY_CREATURE", true, true)
	if known != "exact blocker named":
		fails += 1; print("known rung ", known)
	# Repeated cancellations identical wording.
	if O.specificity("NO_PATH", false) \
			!= O.specificity("NO_PATH", true, false) \
			and O.specificity("NO_PATH", false) \
			!= "generic unreachable wording":
		fails += 1; print("triangulation wording")
	# Discovery flips exactly pinned rows.
	hidden_haul["target_discovered"] = true
	if not O.is_listed(hidden_haul):
		fails += 1; print("haul not flipped")
	if O.zoom_target(hidden_haul).is_empty():
		fails += 1; print("haul zoom not flipped")
	if O.is_listed(covert):
		fails += 1; print("covert flipped by cavern")
	covert["exposed"] = true
	if not O.is_listed(covert):
		fails += 1; print("covert not flipped on expose")
	if O.visible_count(jobs) != 3:
		fails += 1; print("count after ", O.visible_count(jobs))
	# Cleanup: staged data only, play world untouched shape.
	hidden_haul["target_discovered"] = false
	covert["exposed"] = false
	if jobs != before:
		fails += 1; print("cleanup changed staged jobs")
	# Register once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VRF-18.5-job-disclosure") != 1:
		fails += 1; print("register count ",
			reg.count("ID: VRF-18.5-job-disclosure"))
	print("verify_prompt_18_5_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(0 if fails == 0 else 1)
