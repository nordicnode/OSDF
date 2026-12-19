extends SceneTree
## Prompt 18.2 gate PARTIAL: jobs geometry vs ref26 census.
func _init() -> void:
	var fails := 0
	var G = load("res://scripts/jobs_screen_geometry.gd")
	var errs: Array = G.validate()
	if not errs.is_empty():
		fails += 1; print("validate ", errs)
	# exact 80x25 column map, hard-cut widths derived
	if G.worker_x(80) - G.CONTENT_X - 1 != 27: fails += 1
	if G.target_x(80) - G.worker_x(80) - 1 != 29: fails += 1
	if 79 - G.target_x(80) != 19: fails += 1
	# footer exact strings/order/positions
	var labels: Array = []
	for e in G.FOOTER: labels.append(e[0] + ": " + e[1])
	if labels != ["v: View Unit", "z: Go to Unit", "b: Go to Bld",
			"m: Manager", "x: Remove Worker", "r: Set Job Repeat",
			"j: View Job", "s: Suspend Job", "c: Cancel Job"]:
		fails += 1; print(labels)
	if G.FOOTER_X != [[2, 15, 32, 47, 62], [2, 32, 47, 62]]:
		fails += 1
	# no header/marker interim forms in renderer jobs overlay
	var rend := FileAccess.get_file_as_string(
		"res://scripts/fortress_renderer.gd")
	var seg := rend.substr(rend.find("func _render_jobs_overlay"),
		6000)
	for bad in ["\"Jobs\"", "\"SRI\"", "z: Zoom"]:
		if seg.contains(bad):
			fails += 1; print("struck interim present ", bad)
	if not seg.contains("JobsScreenGeometryOwner"):
		fails += 1; print("owner not wired")
	# register rows once each
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in [G.VRF_HEADER, G.VRF_COLUMN, G.VRF_MARKERS,
			G.VRF_EMPTY, G.VRF_FOOTER]:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id)
	print("verify_prompt_18_2_gate ", "PASS PARTIAL" if fails == 0
		else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
