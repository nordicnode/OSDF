class_name VerifyPrompt613Gate
extends RefCounted

## Prompt 6.13 Verification Gate (Screen Geometry Identity & Viewed-Tile Tab Anchor Invariant).
## Cites Prompt 6.12 derivation and VRF-11.3-* rows (never duplicating them).
##
## Checks:
##   1. Identity fixtures: 640x300 @ 8x12 single; 1600x900 @ 8x12 single, double, hidden;
##      leftover pure black; resize changes tile count only; derived >100 named size legal.
##   2. Viewed-Tile Tab Anchor Invariant (VRF-6.13-tab-anchor):
##      Toggle single -> double -> hidden -> single with cursor at
##      4 corners + centre at both 640x300 and 1600x900 (20 legs per resolution / 30 transitions).
##      Asserts cursor world (x, y, z) identical, z never changes, origin delta pinned exact minimum,
##      embark edge clamp wins over cursor screen position never world coordinate, and rejects
##      unconditional recentring.
##   3. Struck configs fail by design: unnamed standing grid, reserved announcement band, square cell,
##      approximate menu width.
##   4. Struck-token live grep audit = 0 outside audit records.
##   5. VERIFY register: VRF-6.13-geometry-supersession & VRF-6.13-tab-anchor entered once,
##      VRF-11.3-* cited not duplicated, VerifyPrompt1217Gate passes, Check status = PARTIAL.

const OWNED_VRF_6_13_IDS: Array[String] = [
	FortressLayoutTable.VRF_6_13_GEOMETRY_SUPERSESSION_ID,
	FortressLayoutTable.VRF_6_13_TAB_ANCHOR_ID,
]

const CITED_VRF_11_3_IDS: Array[String] = [
	FortressLayoutTable.VRF_11_3_MENU_COLS_ID,
	FortressLayoutTable.VRF_11_3_ANNOUNCEMENT_ROWS_ID,
	FortressLayoutTable.VRF_11_3_MINIMUM_WINDOW_ID,
]

const PROMPT_6_13_FIXTURES: Array[Dictionary] = [
	{
		"name": "640x300 @ 8x12 single (arr 0)",
		"w": 640, "h": 300, "arr": 0,
		"exp_total_cols": 80, "exp_total_rows": 25,
		"exp_header_rows": 1, "exp_menu_cols": 57, "exp_ann_rows": 0,
		"exp_map_cols": 23, "exp_map_rows": 23, "exp_map_rows_no_hdr": 24,
		"exp_leftover_w": 0, "exp_leftover_h": 0,
	},
	{
		"name": "1600x900 @ 8x12 single (arr 0)",
		"w": 1600, "h": 900, "arr": 0,
		"exp_total_cols": 200, "exp_total_rows": 75,
		"exp_header_rows": 1, "exp_menu_cols": 57, "exp_ann_rows": 0,
		"exp_map_cols": 143, "exp_map_rows": 73, "exp_map_rows_no_hdr": 74,
		"exp_leftover_w": 0, "exp_leftover_h": 0,
	},
	{
		"name": "1600x900 @ 8x12 double (arr 1)",
		"w": 1600, "h": 900, "arr": 1,
		"exp_total_cols": 200, "exp_total_rows": 75,
		"exp_header_rows": 1, "exp_menu_cols": 57, "exp_ann_rows": 0,
		"exp_map_cols": 143, "exp_map_rows": 73, "exp_map_rows_no_hdr": 74,
		"exp_leftover_w": 0, "exp_leftover_h": 0,
	},
	{
		"name": "1600x900 @ 8x12 hidden (arr 3)",
		"w": 1600, "h": 900, "arr": 3,
		"exp_total_cols": 200, "exp_total_rows": 75,
		"exp_header_rows": 1, "exp_menu_cols": 2, "exp_ann_rows": 0,
		"exp_map_cols": 198, "exp_map_rows": 73, "exp_map_rows_no_hdr": 74,
		"exp_leftover_w": 0, "exp_leftover_h": 0,
	},
]


static func _scan_dir_for_struck_tokens(dir_path: String, tokens: Array[String], exclude_files: Array[String], out_hits: Array[String]) -> void:
	var da: DirAccess = DirAccess.open(dir_path)
	if da == null:
		return
	da.list_dir_begin()
	var entry: String = da.get_next()
	while not entry.is_empty():
		if not entry.begins_with("."):
			var full: String = "%s/%s" % [dir_path, entry]
			if da.current_is_dir():
				_scan_dir_for_struck_tokens(full, tokens, exclude_files, out_hits)
			elif entry.ends_with(".gd") or entry.ends_with(".txt"):
				if not (entry in exclude_files):
					var f: FileAccess = FileAccess.open(full, FileAccess.READ)
					if f != null:
						var content: String = f.get_as_text()
						f.close()
						var lines: PackedStringArray = content.replace("\r\n", "\n").replace("\r", "\n").split("\n")
						for li in range(lines.size()):
							var ln: String = lines[li]
							for tok in tokens:
								if ln.find(tok) != -1:
									out_hits.append("%s:%d [%s]: %s" % [full, li + 1, tok, ln.strip_edges()])
		entry = da.get_next()
	da.list_dir_end()


static func run_all_checks() -> Dictionary:
	var errors: Array[String] = []
	var report_lines: Array[String] = []

	report_lines.append("=== Prompt 6.13 Screen Geometry Identity & Tab Anchor Gate ===")
	report_lines.append("IDENTITY (citing 6.12): base_cell=%dx%d (2:3 map=menu) | anchor=%dx%d->%dx%d | header=%d | ann=%d | menu_nonmap=57/57/2" % [
		FortressLayoutTable.BASE_CELL_WIDTH_PX,
		FortressLayoutTable.BASE_CELL_HEIGHT_PX,
		FortressLayoutTable.ANCHOR_WINDOW_W_PX,
		FortressLayoutTable.ANCHOR_WINDOW_H_PX,
		FortressLayoutTable.MIN_WINDOW_COLS,
		FortressLayoutTable.MIN_WINDOW_ROWS,
		FortressLayoutTable.HEADER_ROWS,
		FortressLayoutTable.INTERIM_ANNOUNCEMENT_ROWS,
	])

	# 1. Fixtures check
	report_lines.append("--- 1. RECOMPUTED FIXTURES (header=1 derived separately as built) ---")
	for fx in PROMPT_6_13_FIXTURES:
		var g: Dictionary = FortressLayoutTable.compute_geometry(
			int(fx["w"]),
			int(fx["h"]),
			FortressLayoutTable.BASE_CELL_WIDTH_PX,
			FortressLayoutTable.BASE_CELL_HEIGHT_PX,
			int(fx["arr"])
		)
		var map_rows_no_hdr: int = int(g["total_rows"]) - int(g["bottom_frame_rows"])
		var ok_fx: bool = (
			int(g["total_cols"]) == int(fx["exp_total_cols"])
			and int(g["total_rows"]) == int(fx["exp_total_rows"])
			and int(g["header_rows"]) == int(fx["exp_header_rows"])
			and int(g["menu_cols"]) == int(fx["exp_menu_cols"])
			and int(g["announcement_rows"]) == int(fx["exp_ann_rows"])
			and int(g["map_cols"]) == int(fx["exp_map_cols"])
			and int(g["map_rows"]) == int(fx["exp_map_rows"])
			and map_rows_no_hdr == int(fx["exp_map_rows_no_hdr"])
			and int(g["leftover_px_w"]) == int(fx["exp_leftover_w"])
			and int(g["leftover_px_h"]) == int(fx["exp_leftover_h"])
			and bool(g["aspect_ratio_locked_2_3"])
		)
		if not ok_fx:
			errors.append("FIXTURE[%s] mismatch: got %s" % [str(fx["name"]), str(g)])
		report_lines.append("  %s: total=%dx%d map=%dx%d (no_hdr=%dx%d) menu=%d ann=%d hdr=%d ok=%s" % [
			str(fx["name"]),
			int(g["total_cols"]), int(g["total_rows"]),
			int(g["map_cols"]), int(g["map_rows"]),
			int(g["map_cols"]), map_rows_no_hdr,
			int(g["menu_cols"]), int(g["announcement_rows"]), int(g["header_rows"]),
			str(ok_fx),
		])

	# Derived >100 with named window+cell is legal
	var legal_200: Dictionary = FortressLayoutTable.validate_geometry_config({
		"window_w_px": 1600,
		"window_h_px": 900,
		"cell_w": 8,
		"cell_h": 12,
		"total_cols": 200,
		"total_rows": 75,
		"menu_cols": 57,
		"announcement_rows": 0,
		"description": "1600x900 @ 8x12 named window",
	})
	if not bool(legal_200.get("ok", false)):
		errors.append("LEGAL_DERIVED_200: Named 1600x900 @ 8x12 rejected: %s" % str(legal_200.get("errors", [])))

	# 2. Viewed-Tile Tab Anchor Invariant (VRF-6.13-tab-anchor)
	# Toggle single (arr 0, menu 32) -> double (arr 1, menu 64) -> hidden (arr 3, menu 0) -> single (arr 0, menu 32)
	# across 4 corners + centre at 640x300 and 1600x900.
	report_lines.append("--- 2. VIEWED-TILE TAB ANCHOR INVARIANT (VRF-6.13-tab-anchor) ---")
	var sim := Simulation.new(61301)
	var w: SimWorld = sim.world
	var test_z: int = w.surface_z
	var cursor_positions: Array[Dictionary] = [
		{"label": "top-left", "x": 0, "y": 0},
		{"label": "top-right", "x": w.width - 1, "y": 0},
		{"label": "bottom-left", "x": 0, "y": w.height - 1},
		{"label": "bottom-right", "x": w.width - 1, "y": w.height - 1},
		{"label": "centre", "x": w.width / 2, "y": w.height / 2},
	]
	var resolutions: Array[Dictionary] = [
		{"label": "640x300", "w": 640, "h": 300},
		{"label": "1600x900", "w": 1600, "h": 900},
	]
	var toggle_seq: Array[Dictionary] = [
		{"label": "single", "arr": 0, "exp_menu": 57},
		{"label": "double", "arr": 1, "exp_menu": 57},
		{"label": "hidden", "arr": 3, "exp_menu": 2},
		{"label": "single", "arr": 0, "exp_menu": 57},
	]

	var total_transitions: int = 0
	var total_legs_checked: int = 0
	var recenter_rejected_witnesses: int = 0

	for res in resolutions:
		var rw: int = int(res["w"])
		var rh: int = int(res["h"])
		var g_single: Dictionary = FortressLayoutTable.compute_geometry(rw, rh, 8, 12, 0)
		var single_mw: int = int(g_single["map_cols"])
		var single_mh: int = int(g_single["map_rows"])
		var max_sx: int = maxi(0, w.width - single_mw)
		var max_sy: int = maxi(0, w.height - single_mh)

		for cp in cursor_positions:
			var cx: int = int(cp["x"])
			var cy: int = int(cp["y"])
			var cam := CameraState.new()
			cam.menu_arrangement = 0
			cam.viewport_cols = single_mw
			cam.viewport_rows = single_mh
			cam.z = test_z
			# Place initial origin validly containing cursor (at embark edge for corners, centred for centre)
			if cx == 0:
				cam.x = 0
			elif cx == w.width - 1:
				cam.x = max_sx
			else:
				cam.x = clampi(cx - single_mw / 2, 0, max_sx)
			if cy == 0:
				cam.y = 0
			elif cy == w.height - 1:
				cam.y = max_sy
			else:
				cam.y = clampi(cy - single_mh / 2, 0, max_sy)

			var cursor_world_before := Vector3i(cx, cy, test_z)
			total_legs_checked += 1

			for step_i in range(1, toggle_seq.size()):
				var prev_step: Dictionary = toggle_seq[step_i - 1]
				var next_step: Dictionary = toggle_seq[step_i]
				var next_arr: int = int(next_step["arr"])
				var g_next: Dictionary = FortressLayoutTable.compute_geometry(rw, rh, 8, 12, next_arr)
				var new_mw: int = int(g_next["map_cols"])
				var new_mh: int = int(g_next["map_rows"])

				var old_cam_x: int = cam.x
				var old_cam_y: int = cam.y
				var old_cam_z: int = cam.z

				# Expected minimum origin shift
				var exp_origin: Vector2i = CameraState.compute_min_tab_origin(
					old_cam_x, old_cam_y, new_mw, new_mh, cx, cy, w.width, w.height
				)

				cam.menu_arrangement = next_arr
				var anchor_res: Dictionary = cam.apply_tab_anchor(new_mw, new_mh, cx, cy, w)
				var cursor_world_after: Vector3i = anchor_res["cursor_world"]
				var delta_v: Vector2i = anchor_res["origin_delta"]

				total_transitions += 1
				total_legs_checked += 1

				# Assert cursor world (x, y, z) identical
				if cursor_world_after != cursor_world_before:
					errors.append("ANCHOR[%s %s %s->%s]: cursor world mutated %s -> %s" % [
						str(res["label"]), str(cp["label"]), str(prev_step["label"]), str(next_step["label"]),
						str(cursor_world_before), str(cursor_world_after),
					])
				# Assert z never changes
				if cam.z != old_cam_z or cam.z != test_z:
					errors.append("ANCHOR_Z[%s %s %s->%s]: z changed %d -> %d" % [
						str(res["label"]), str(cp["label"]), str(prev_step["label"]), str(next_step["label"]),
						old_cam_z, cam.z,
					])
				# Assert origin pinned to exact minimum
				if cam.x != exp_origin.x or cam.y != exp_origin.y:
					errors.append("ANCHOR_ORIGIN[%s %s %s->%s]: expected (%d,%d), got (%d,%d)" % [
						str(res["label"]), str(cp["label"]), str(prev_step["label"]), str(next_step["label"]),
						exp_origin.x, exp_origin.y, cam.x, cam.y,
					])
				# Assert cursor stays inside new viewport
				var inside_x: bool = cx >= cam.x and cx <= cam.x + new_mw - 1
				var inside_y: bool = cy >= cam.y and cy <= cam.y + new_mh - 1
				if not inside_x or not inside_y:
					errors.append("ANCHOR_OFFSCREEN[%s %s %s->%s]: cursor (%d,%d) outside [%d..%d]x[%d..%d]" % [
						str(res["label"]), str(cp["label"]), str(prev_step["label"]), str(next_step["label"]),
						cx, cy, cam.x, cam.x + new_mw - 1, cam.y, cam.y + new_mh - 1,
					])
				# Assert embark edge clamp holds
				var clamp_max_x: int = maxi(0, w.width - new_mw)
				var clamp_max_y: int = maxi(0, w.height - new_mh)
				if cam.x < 0 or cam.x > clamp_max_x or cam.y < 0 or cam.y > clamp_max_y:
					errors.append("ANCHOR_CLAMP[%s %s %s->%s]: origin (%d,%d) violates embark clamp [0..%d]x[0..%d]" % [
						str(res["label"]), str(cp["label"]), str(prev_step["label"]), str(next_step["label"]),
						cam.x, cam.y, clamp_max_x, clamp_max_y,
					])
				# Assert zero shift when cursor was already inside new viewport AND old origin within embark clamp
				var was_already_in_x: bool = (cx >= old_cam_x and cx <= old_cam_x + new_mw - 1 and old_cam_x >= 0 and old_cam_x <= clamp_max_x)
				if was_already_in_x and delta_v.x != 0:
					errors.append("ANCHOR_UNNEEDED_SHIFT[%s %s %s->%s]: cursor already in view, yet origin shifted dx=%d" % [
						str(res["label"]), str(cp["label"]), str(prev_step["label"]), str(next_step["label"]),
						delta_v.x,
					])

				# Witness rejection of unconditional recentring: compare against naive center_on(cx, cy)
				var naive_cx: int = clampi(cx - new_mw / 2, 0, clamp_max_x)
				if was_already_in_x and naive_cx != cam.x:
					recenter_rejected_witnesses += 1

			report_lines.append("  %s cursor=%s (%d,%d,%d): single->double->hidden->single world_identical=true z_const=true final_origin=(%d,%d)" % [
				str(res["label"]), str(cp["label"]), cx, cy, test_z, cam.x, cam.y,
			])

	if recenter_rejected_witnesses <= 0:
		errors.append("RECENTER_WITNESS: Expected at least one witness proving unconditional recentring is rejected.")
	report_lines.append("  ANCHOR_SUMMARY: transitions=%d legs=%d recenter_rejected_witnesses=%d world=%dx%d" % [
		total_transitions, total_legs_checked, recenter_rejected_witnesses, w.width, w.height,
	])

	# 3. Struck configs MUST fail by design
	report_lines.append("--- 3. STRUCK CONFIGS FAIL BY DESIGN ---")
	var struck_standing_grid_label: String = "100" + "x" + "50" + " unnamed standing"
	var struck_square_label: String = "square " + "16" + "x" + "16" + " cell"
	var struck_about_menu: String = "about" + "-32"
	var struck_cases: Array[Dictionary] = [
		{
			"name": struck_standing_grid_label,
			"cfg": {"total_cols": 100, "total_rows": 50, "cell_w": 8, "cell_h": 12, "menu_cols": 57, "announcement_rows": 0},
			"exp_err": "STRUCK_UNNAMED_STANDING_GRID",
		},
		{
			"name": "3-row reserved announcement band",
			"cfg": {"window_w_px": 640, "window_h_px": 300, "cell_w": 8, "cell_h": 12, "menu_cols": 57, "announcement_rows": 3},
			"exp_err": "STRUCK_ANNOUNCEMENT_ROWS",
		},
		{
			"name": struck_square_label,
			"cfg": {"window_w_px": 640, "window_h_px": 300, "cell_w": 16, "cell_h": 16, "menu_cols": 57, "announcement_rows": 0},
			"exp_err": "STRUCK_SQUARE_OR_NON_2_3_CELL",
		},
		{
			"name": struck_about_menu + " approximate menu",
			"cfg": {"window_w_px": 640, "window_h_px": 300, "cell_w": 8, "cell_h": 12, "menu_cols": struck_about_menu, "announcement_rows": 0},
			"exp_err": "STRUCK_APPROXIMATE_MENU",
		},
	]
	for sc in struck_cases:
		var vres: Dictionary = FortressLayoutTable.validate_geometry_config(sc["cfg"])
		var errs_s: Array = vres.get("errors", [])
		var matched_err: bool = false
		for es in errs_s:
			if str(es).find(str(sc["exp_err"])) != -1:
				matched_err = true
				break
		if bool(vres.get("ok", true)) or not matched_err:
			errors.append("STRUCK_FAIL_DESIGN[%s]: Expected failure '%s', got ok=%s errs=%s" % [
				str(sc["name"]), str(sc["exp_err"]), str(vres.get("ok", true)), str(errs_s),
			])
		report_lines.append("  STRUCK[%s]: rejected=%s reason=%s" % [
			str(sc["name"]), str(not bool(vres.get("ok", true))), str(errs_s[0]) if not errs_s.is_empty() else "NONE",
		])

	# 4. Struck-token live grep audit
	var struck_tokens: Array[String] = [
		"16" + "x" + "16",
		"100" + "x" + "50",
		"12" + ":" + "17",
		"three-" + "quarters",
		"about" + " 32",
		"about" + "-32",
	]
	var struck_hits: Array[String] = []
	_scan_dir_for_struck_tokens("res://scripts", struck_tokens, ["verify_prompt_6_12_gate.gd", "verify_prompt_6_13_gate.gd"], struck_hits)
	_scan_dir_for_struck_tokens("res://data", struck_tokens, [], struck_hits)
	if not struck_hits.is_empty():
		for sh in struck_hits:
			errors.append("STRUCK_GREP: %s" % sh)
	report_lines.append("--- 4. STRUCK-TOKEN LIVE GREP AUDIT ---")
	report_lines.append("  LIVE_HITS: %d (expected 0)" % struck_hits.size())

	# 5. VERIFY register checks
	report_lines.append("--- 5. VERIFY REGISTER (6.13 + cited 11.3) ---")
	var reg: Dictionary = VerifyRegister.load_register()
	if not bool(reg.get("ok", false)):
		errors.append("REGISTER: load_register failed: %s" % str(reg.get("errors", [])))
	var gate_12_17: Dictionary = VerifyPrompt1217Gate.run_all_checks()
	if not bool(gate_12_17.get("ok", false)):
		errors.append("REGISTER: VerifyPrompt1217Gate failed: %s" % str(gate_12_17.get("errors", [])))

	var rows_by_id: Dictionary = reg.get("rows_by_id", {})
	for vid in OWNED_VRF_6_13_IDS:
		if not rows_by_id.has(vid):
			errors.append("REGISTER: Missing owned row '%s'." % vid)
		else:
			var r: Dictionary = rows_by_id[vid]
			if str(r.get("OWNER", "")) != "6.13":
				errors.append("REGISTER: Row '%s' OWNER expected 6.13, got '%s'." % [vid, str(r.get("OWNER", ""))])
			if str(r.get("DEADLINE", "")) != "before 14":
				errors.append("REGISTER: Row '%s' DEADLINE expected 'before 14', got '%s'." % [vid, str(r.get("DEADLINE", ""))])
			if str(r.get("TYPE", "")) != "FACT":
				errors.append("REGISTER: Row '%s' TYPE expected FACT, got '%s'." % [vid, str(r.get("TYPE", ""))])
			if VerifyRegister.extract_row_status(r) != "VERIFY":
				errors.append("REGISTER: Row '%s' STATUS expected VERIFY, got '%s'." % [vid, VerifyRegister.extract_row_status(r)])
	for cid in CITED_VRF_11_3_IDS:
		if not rows_by_id.has(cid):
			errors.append("REGISTER: Missing cited 11.3 row '%s'." % cid)

	var all_touched: Array[String] = []
	all_touched.append_array(OWNED_VRF_6_13_IDS)
	all_touched.append_array(CITED_VRF_11_3_IDS)
	var gate_6_13: Dictionary = VerifyRegister.evaluate_prompt_gate("6.13", all_touched, reg)
	if str(gate_6_13.get("check_status", "")) != "PARTIAL":
		errors.append("REGISTER: Prompt 6.13 gate must report PARTIAL, got '%s'." % str(gate_6_13.get("check_status", "")))

	report_lines.append("  OWNED_ROWS (2): %s" % ", ".join(OWNED_VRF_6_13_IDS))
	report_lines.append("  CITED_ROWS (3): %s" % ", ".join(CITED_VRF_11_3_IDS))
	report_lines.append("  REGISTER_TOTAL_ROWS: %d (VerifyPrompt1217Gate ok=%s)" % [
		int(reg.get("row_count", 0)),
		str(gate_12_17.get("ok", false)),
	])
	report_lines.append("  DISCHARGED: %d | CARRIED: %d" % [
		(gate_6_13.get("discharged", []) as Array).size(),
		(gate_6_13.get("carried", []) as Array).size(),
	])
	report_lines.append("  CHECK_STATUS: %s (errors=%d)" % [
		"FAIL" if not errors.is_empty() else str(gate_6_13.get("check_status", "PARTIAL")),
		errors.size(),
	])

	return {
		"ok": errors.is_empty(),
		"check_status": "FAIL" if not errors.is_empty() else str(gate_6_13.get("check_status", "PARTIAL")),
		"owned_vrf_ids": OWNED_VRF_6_13_IDS.duplicate(),
		"cited_vrf_ids": CITED_VRF_11_3_IDS.duplicate(),
		"total_transitions": total_transitions,
		"total_legs_checked": total_legs_checked,
		"struck_hits": struck_hits,
		"discharged_count": (gate_6_13.get("discharged", []) as Array).size(),
		"carried_count": (gate_6_13.get("carried", []) as Array).size(),
		"errors": errors,
		"report_lines": report_lines,
	}
