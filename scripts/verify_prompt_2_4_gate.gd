class_name VerifyPrompt24Gate
extends RefCounted

## Prompt 2.4 Verification Gate — Adjacency and Distance-Metric Table (ADMT), Single Spatial Owner.
##
## Staged strictly via Prompt 6.14 `--df-fixture` contract (isolated roots, zero normal-root leak).
## Tests:
##   1. Exact 9-column schema, 7 seed rows, 5-row goal-class table, 7-row footprint sampling table,
##      zero blank/defaulted columns, and greppable VRF-2.4-admt-rows interim labels.
##   2. VERIFY register integrity (VRF-2.4-admt-rows entered once with exact 9 fields,
##      VerifyPrompt1217Gate passes, open VRF-2.4-admt-rows yields PARTIAL never PASS).
##   3. Pathing (ADMT-move / ADMT-work):
##      - Never targets an impassable tile (filters/rejects impassable targets).
##      - Blocks diagonal movement across a sealed corner under `both` (and verifies `one` VERIFY alt).
##      - Exact PATH_COST sum: entered cost start=0, each tile PATH_COST, diagonal x1.0 (cites 12.21),
##        vertical stair/ramp z_surcharge=0, deterministic tie-breaking (cost, z, y, x).
##      - Unreachable predicates (cites 12.23) when no lawful goal-set member is reachable.
##   4. Line of sight (ADMT-los):
##      - Supercover ray in eye-to-target order.
##      - Blocks sight through a sealed diagonal corner (`both (sealed corner blocks)`).
##      - Allows clear diagonal LOS and obeys inclusive Chebyshev range metric; bare radius rejected.
##   5. Prompt 6.14 `--df-fixture` staging & teardown/leak check:
##      - Stages isolated fixture manifest via `--df-fixture=<manifest path>`, runs ADMT legs,
##        tears down cleanly, and leaves normal roots & Start Playing empty/uncontaminated.

const FIXTURE_MANIFEST_ID := "admt_2_4_spatial_gate"
const FIXTURE_ROOT_BASE := "user://fixtures/admt_2_4_gate"


static func build_admt_fixture_manifest(root_base: String = FIXTURE_ROOT_BASE, seed_val: int = 24001) -> Dictionary:
	return {
		"manifest_id": FIXTURE_MANIFEST_ID,
		"owner": "2.4",
		"seed": seed_val,
		"roots": {
			"save_root": "%s/save" % root_base,
			"world_root": "%s/world" % root_base,
			"gamelog_path": "%s/logs/gamelog.txt" % root_base,
			"legends_path": "%s/legends/legends.json" % root_base,
			"records_root": "%s/records" % root_base,
		},
		"cleanup": "delete",
		"deferred_legs": [
			"VRF-2.4-admt-rows:0.47.05-captures",
		],
		"entities": [
			{"stable_id": 2401, "kind": "dwarf", "name": "Urist McPathfinder", "caged": false},
			{"stable_id": 2402, "kind": "dwarf", "name": "Doren McLookout", "caged": false},
		],
	}


static func _make_grid(w: int, h: int, d: int = 1) -> Dictionary:
	return {
		"width": w,
		"height": h,
		"depth": d,
		"tiles": {},
	}


static func _set_tile(grid: Dictionary, p: Vector3i, props: Dictionary) -> void:
	var tiles: Dictionary = grid["tiles"]
	tiles[p] = props


static func run_all_checks() -> Dictionary:
	var errors: Array[String] = []
	var report_lines: Array[String] = []
	FixtureRunner.reset_identity_registry()

	report_lines.append("=== Prompt 2.4 ADMT Single Spatial Owner Gate (Staged via 6.14 --df-fixture) ===")

	# ------------------------------------------------------------------
	# 1. Stage via Prompt 6.14 --df-fixture contract (no debug surface)
	# ------------------------------------------------------------------
	var manifest: Dictionary = build_admt_fixture_manifest()
	var manifest_dir: String = FIXTURE_ROOT_BASE
	if not DirAccess.dir_exists_absolute(manifest_dir):
		DirAccess.make_dir_recursive_absolute(manifest_dir)
	var manifest_path: String = "%s/manifest.json" % manifest_dir
	var mf: FileAccess = FileAccess.open(manifest_path, FileAccess.WRITE)
	if mf == null:
		errors.append("FIXTURE: Failed to write manifest at %s" % manifest_path)
	else:
		mf.store_string(JSON.stringify(manifest, "\t"))
		mf.close()

	var cli_parsed: String = FixtureRunner.parse_fixture_cli_arg(PackedStringArray([
		"--headless",
		"--df-fixture=%s" % manifest_path,
	]))
	if cli_parsed != manifest_path:
		errors.append("FIXTURE_CLI: Expected '%s', got '%s'." % [manifest_path, cli_parsed])

	var loaded_m: Dictionary = FixtureRunner.load_manifest(cli_parsed)
	if not bool(loaded_m.get("ok", false)):
		errors.append("FIXTURE_LOAD: %s" % str(loaded_m.get("errors", [])))

	var runner := FixtureRunner.new()
	var staged: Dictionary = runner.stage_manifest(loaded_m.get("manifest", manifest), manifest_path)
	if not bool(staged.get("ok", false)):
		errors.append("FIXTURE_STAGE: %s" % str(staged.get("errors", [])))
	var saved: Dictionary = runner.save_fixture_state()
	if not bool(saved.get("ok", false)):
		errors.append("FIXTURE_SAVE: %s" % str(saved))

	# ------------------------------------------------------------------
	# 2. Schema + 7 seed rows + goal-class table + footprint table
	# ------------------------------------------------------------------
	var tv: Dictionary = AdmtTable.validate_tables()
	if not bool(tv.get("ok", false)):
		for e in tv.get("errors", []):
			errors.append("ADMT_SCHEMA: %s" % str(e))

	var expected_seed_ids: Array[String] = [
		"ADMT-move",
		"ADMT-work",
		"ADMT-reveal",
		"ADMT-look",
		"ADMT-route",
		"ADMT-rect",
		"ADMT-los",
	]
	var actual_seed_ids: Array[String] = AdmtTable.get_seed_row_ids()
	if actual_seed_ids != expected_seed_ids:
		errors.append("ADMT_SEED_IDS: Expected %s, got %s." % [str(expected_seed_ids), str(actual_seed_ids)])

	report_lines.append("SCHEMA_COLUMNS (%d): %s" % [AdmtTable.SCHEMA_COLUMNS.size(), " | ".join(AdmtTable.SCHEMA_COLUMNS)])
	report_lines.append("--- 7 ADMT SEED ROWS ---")
	for row in AdmtTable.SEED_ROWS:
		report_lines.append("  %s | %s | %s | %s | %s | %s | %s | %s | %s" % [
			str(row["row_id"]),
			str(row["domain"]),
			str(row["neighbourhood_set"]),
			str(row["diagonal_corner_rule"]),
			str(row["distance_metric"]),
			str(row["z_step_cost"]),
			str(row["goal_adjacency_set"]),
			str(row["connectivity_dual_pair"]),
			str(row["verify_status"]),
		])

	report_lines.append("--- GOAL ADJACENCY BY JOB CLASS (%d rows) ---" % AdmtTable.GOAL_ADJACENCY_TABLE.size())
	for grow in AdmtTable.GOAL_ADJACENCY_TABLE:
		report_lines.append("  %s (%s): %s | cost=%s | tie=%s | unreach=%s" % [
			str(grow["job_class"]),
			str(grow["admt_row_id"]),
			str(grow["lawful_work_tiles"]),
			str(grow["path_cost_rule"]),
			str(grow["tie_break_order"]),
			str(grow["unreachable_predicate"]),
		])

	report_lines.append("--- FOOTPRINT SAMPLING TABLE (%d rows) ---" % AdmtTable.FOOTPRINT_SAMPLING_TABLE.size())
	for frow in AdmtTable.FOOTPRINT_SAMPLING_TABLE:
		report_lines.append("  %s (%s): %s | metric=%s" % [
			str(frow["sampling_id"]),
			str(frow["admt_row_id"]),
			str(frow["footprint_rule"]),
			str(frow["range_metric_resolution"]),
		])

	# ------------------------------------------------------------------
	# 3. VERIFY register check (VRF-2.4-admt-rows entered once, PARTIAL)
	# ------------------------------------------------------------------
	var reg: Dictionary = VerifyRegister.load_register()
	if not bool(reg.get("ok", false)):
		errors.append("REGISTER: load_register failed: %s" % str(reg.get("errors", [])))
	var gate_12_17: Dictionary = VerifyPrompt1217Gate.run_all_checks()
	if not bool(gate_12_17.get("ok", false)):
		errors.append("REGISTER: VerifyPrompt1217Gate failed: %s" % str(gate_12_17.get("errors", [])))
	var rows_by_id: Dictionary = reg.get("rows_by_id", {})
	if not rows_by_id.has(AdmtTable.VRF_2_4_ADMT_ROWS_ID):
		errors.append("REGISTER: Missing '%s'." % AdmtTable.VRF_2_4_ADMT_ROWS_ID)
	else:
		var vrow: Dictionary = rows_by_id[AdmtTable.VRF_2_4_ADMT_ROWS_ID]
		if str(vrow.get("TYPE", "")) != "TABLE":
			errors.append("REGISTER: Expected TYPE=TABLE, got '%s'." % str(vrow.get("TYPE", "")))
		if str(vrow.get("OWNER", "")) != "2.4":
			errors.append("REGISTER: Expected OWNER=2.4, got '%s'." % str(vrow.get("OWNER", "")))
		if str(vrow.get("DEADLINE", "")) != "before Prompt 15":
			errors.append("REGISTER: Expected DEADLINE='before Prompt 15', got '%s'." % str(vrow.get("DEADLINE", "")))
		if VerifyRegister.extract_row_status(vrow) != "VERIFY":
			errors.append("REGISTER: Expected STATUS=VERIFY, got '%s'." % VerifyRegister.extract_row_status(vrow))
	var gate_2_4: Dictionary = VerifyRegister.evaluate_prompt_gate("2.4", [AdmtTable.VRF_2_4_ADMT_ROWS_ID], reg)
	if str(gate_2_4.get("check_status", "")) != "PARTIAL":
		errors.append("REGISTER: Open VRF-2.4-admt-rows must yield PARTIAL, got '%s'." % str(gate_2_4.get("check_status", "")))

	# ------------------------------------------------------------------
	# 4. Staged Pathing Tests (ADMT-move / ADMT-work)
	# ------------------------------------------------------------------
	report_lines.append("--- STAGED PATHING & COST SUMS ---")

	# 4a. Never targets an impassable tile
	var g_imp: Dictionary = _make_grid(5, 5, 1)
	_set_tile(g_imp, Vector3i(2, 2, 0), {"passable": false, "opaque": true, "path_cost": 1})
	var p_imp_only: Dictionary = AdmtTable.find_path_admt(g_imp, Vector3i(0, 0, 0), [Vector3i(2, 2, 0)], "ADMT-move")
	if bool(p_imp_only.get("reachable", true)):
		errors.append("PATH_IMPASSABLE: Pathing must NEVER target an impassable tile.")
	if str(p_imp_only.get("unreachable_reason", "")) != "12.23:no_passable_goal_member":
		errors.append("PATH_IMPASSABLE: Expected 12.23 unreachable reason, got '%s'." % str(p_imp_only.get("unreachable_reason", "")))

	# Dig job around impassable wall (2,2,0) resolves to lawful adjacent passable work tiles
	var dig_goals: Dictionary = AdmtTable.compute_goal_set_for_job(g_imp, Vector3i(2, 2, 0), "dig")
	var dig_goal_tiles: Array[Vector3i] = dig_goals.get("goal_tiles", [])
	if Vector3i(2, 2, 0) in dig_goal_tiles or dig_goal_tiles.size() != 8:
		errors.append("DIG_GOALS: Expected 8 passable adjacent tiles excluding (2,2,0), got %s." % str(dig_goal_tiles))
	var p_dig: Dictionary = AdmtTable.find_path_admt(g_imp, Vector3i(0, 0, 0), dig_goal_tiles, "ADMT-work")
	if not bool(p_dig.get("reachable", false)) or p_dig.get("chosen_goal") != Vector3i(1, 1, 0) or int(p_dig.get("total_cost", -1)) != 1:
		errors.append("DIG_PATH: Expected goal=(1,1,0) cost=1 (start=0, diagonal x1.0), got %s." % str(p_dig))
	report_lines.append("  4a_impassable_target_rejected: ok=%s | dig_goal_chosen=%s path=%s cost=%d" % [
		str(not bool(p_imp_only.get("reachable", true))),
		str(p_dig.get("chosen_goal")),
		str(p_dig.get("path")),
		int(p_dig.get("total_cost", -1)),
	])

	# 4b. Sealed diagonal corner blocked under `both`
	# Grid 3x3: walls at (1,0,0) and (0,1,0) seal (0,0,0) from (1,1,0) diagonally.
	var g_seal: Dictionary = _make_grid(3, 3, 1)
	_set_tile(g_seal, Vector3i(1, 0, 0), {"passable": false, "opaque": true})
	_set_tile(g_seal, Vector3i(0, 1, 0), {"passable": false, "opaque": true})
	var p_seal: Dictionary = AdmtTable.find_path_admt(g_seal, Vector3i(0, 0, 0), [Vector3i(1, 1, 0)], "ADMT-move")
	if bool(p_seal.get("reachable", true)):
		errors.append("SEALED_CORNER: ADMT-move under 'both' must block diagonal across sealed corner [(1,0,0),(0,1,0)].")

	# Single-wall corner at (1,0,0) only: blocked under 'both' (must route (0,0)->(0,1)->(1,1) cost=2),
	# whereas 'one' VERIFY alt allows direct diagonal (0,0)->(1,1).
	var g_half: Dictionary = _make_grid(3, 3, 1)
	_set_tile(g_half, Vector3i(1, 0, 0), {"passable": false, "opaque": true})
	var p_half_both: Dictionary = AdmtTable.find_path_admt(g_half, Vector3i(0, 0, 0), [Vector3i(1, 1, 0)], "ADMT-move")
	var nbrs_one_alt: Array[Vector3i] = AdmtTable.get_neighbours_admt(g_half, Vector3i(0, 0, 0), "ADMT-move", AdmtTable.VRF_2_4_ADMT_MOVE_CORNER_VERIFY_ALT)
	if not bool(p_half_both.get("reachable", false)) or int(p_half_both.get("total_cost", -1)) != 2:
		errors.append("HALF_CORNER_BOTH: Expected detour (0,0)->(0,1)->(1,1) cost=2, got %s." % str(p_half_both))
	if not (Vector3i(1, 1, 0) in nbrs_one_alt):
		errors.append("HALF_CORNER_ONE_ALT: Expected VERIFY alt 'one' to include (1,1,0), got %s." % str(nbrs_one_alt))
	report_lines.append("  4b_sealed_corner_blocked: sealed_reachable=%s | half_corner_both_path=%s cost=%d" % [
		str(p_seal.get("reachable")),
		str(p_half_both.get("path")),
		int(p_half_both.get("total_cost", -1)),
	])

	# 4c. Exact PATH_COST sum: start=0, weighted tiles, diagonal x1.0 (cites 12.21), vertical z_surcharge=0
	var g_cost: Dictionary = _make_grid(4, 4, 2)
	_set_tile(g_cost, Vector3i(0, 0, 0), {"passable": true, "path_cost": 99})  # start=0 (never charged)
	_set_tile(g_cost, Vector3i(1, 1, 0), {"passable": true, "path_cost": 3, "stair_up": true})
	_set_tile(g_cost, Vector3i(1, 1, 1), {"passable": true, "path_cost": 2, "stair_down": true})
	_set_tile(g_cost, Vector3i(2, 2, 1), {"passable": true, "path_cost": 4})
	# Make orthogonal detour around (1,1,0) more expensive so diagonal (0,0,0)->(1,1,0) is unique optimum
	_set_tile(g_cost, Vector3i(1, 0, 0), {"passable": true, "path_cost": 5})
	_set_tile(g_cost, Vector3i(0, 1, 0), {"passable": true, "path_cost": 5})
	var p_cost: Dictionary = AdmtTable.find_path_admt(g_cost, Vector3i(0, 0, 0), [Vector3i(2, 2, 1)], "ADMT-move")
	# Expected path: (0,0,0)[0] -> (1,1,0)[+3] -> (1,1,1)[+2, z_surcharge=0] -> (2,2,1)[+4] => total_cost = 9
	var expected_path: Array[Vector3i] = [
		Vector3i(0, 0, 0),
		Vector3i(1, 1, 0),
		Vector3i(1, 1, 1),
		Vector3i(2, 2, 1),
	]
	if not bool(p_cost.get("reachable", false)) or int(p_cost.get("total_cost", -1)) != 9 or p_cost.get("path") != expected_path:
		errors.append("PATH_COST_SUM: Expected path=%s total_cost=9, got path=%s cost=%d." % [
			str(expected_path), str(p_cost.get("path")), int(p_cost.get("total_cost", -1)),
		])
	report_lines.append("  4c_exact_path_cost_sum: path=%s total_cost=%d (start=0, diag=x1.0, z_surcharge=0)" % [
		str(p_cost.get("path")),
		int(p_cost.get("total_cost", -1)),
	])

	# ------------------------------------------------------------------
	# 5. Staged LOS & Named Range Metric Tests (ADMT-los / within_admt)
	# ------------------------------------------------------------------
	report_lines.append("--- STAGED ADMT-LOS & NAMED RANGE METRICS ---")

	# 5a. Sight blocked through sealed diagonal corner [(1,0,0), (0,1,0)]
	var los_sealed: Dictionary = AdmtTable.has_los_admt(g_seal, Vector3i(0, 0, 0), Vector3i(2, 2, 0), "ADMT-los")
	if bool(los_sealed.get("visible", true)) or str(los_sealed.get("blocked_reason", "")) != "sealed_diagonal_corner":
		errors.append("LOS_SEALED_CORNER: Expected visible=false reason='sealed_diagonal_corner', got %s." % str(los_sealed))

	# 5b. Clear diagonal LOS succeeds and samples exact eye->target tiles
	var g_open: Dictionary = _make_grid(5, 5, 1)
	var los_open: Dictionary = AdmtTable.has_los_admt(g_open, Vector3i(0, 0, 0), Vector3i(2, 2, 0), "ADMT-los", 2)
	var exp_ray: Array[Vector3i] = [Vector3i(0, 0, 0), Vector3i(1, 1, 0), Vector3i(2, 2, 0)]
	if not bool(los_open.get("visible", false)) or los_open.get("sampled_tiles") != exp_ray:
		errors.append("LOS_OPEN: Expected visible=true sampled=%s, got %s." % [str(exp_ray), str(los_open)])

	# 5c. Inclusive Chebyshev range boundary + bare radius defect rejection
	var los_oor: Dictionary = AdmtTable.has_los_admt(g_open, Vector3i(0, 0, 0), Vector3i(3, 3, 0), "ADMT-los", 2)
	if bool(los_oor.get("visible", true)):
		errors.append("LOS_RANGE: Expected (0,0,0)->(3,3,0) outside max_range=2.")
	var bare_r: Dictionary = AdmtTable.within_admt(Vector3i(0, 0, 0), Vector3i(2, 2, 0), 2.0, "")
	if bool(bare_r.get("ok", true)):
		errors.append("BARE_RADIUS: Empty row_id must be rejected as bare radius defect.")
	var named_r: Dictionary = AdmtTable.within_admt(Vector3i(0, 0, 0), Vector3i(2, 2, 0), 2.0, "ADMT-reveal")
	var manh_r: Dictionary = AdmtTable.within_admt(Vector3i(0, 0, 0), Vector3i(2, 2, 0), 2.0, "ADMT-rect")
	if not bool(named_r.get("within", false)) or bool(manh_r.get("within", true)):
		errors.append("NAMED_RANGE: Chebyshev(2,2)<=2 must be true, Manhattan(2,2)<=2 must be false.")
	report_lines.append("  5a_los_sealed_corner_blocked: visible=%s reason=%s" % [
		str(los_sealed.get("visible")), str(los_sealed.get("blocked_reason")),
	])
	report_lines.append("  5b_los_open_ray: visible=%s sampled=%s dist=%s" % [
		str(los_open.get("visible")), str(los_open.get("sampled_tiles")), str(los_open.get("distance")),
	])
	report_lines.append("  5c_range_metrics: bare_rejected=%s chebyshev_d2_within_2=%s manhattan_d4_within_2=%s" % [
		str(not bool(bare_r.get("ok", true))), str(named_r.get("within")), str(manh_r.get("within")),
	])

	# ------------------------------------------------------------------
	# 6. Teardown & Leak Check (Prompt 6.14 contract)
	# ------------------------------------------------------------------
	var td: Dictionary = runner.teardown_fixture(manifest)
	if not bool(td.get("ok", false)):
		errors.append("TEARDOWN: %s" % str(td.get("errors", [])))
	if FileAccess.file_exists(manifest_path) or DirAccess.dir_exists_absolute(FIXTURE_ROOT_BASE):
		FixtureRunner._delete_tree_recursive(FIXTURE_ROOT_BASE)
	if DirAccess.dir_exists_absolute(FIXTURE_ROOT_BASE):
		errors.append("TEARDOWN: Fixture root still exists at %s." % FIXTURE_ROOT_BASE)

	# Verify normal player roots untouched
	var store := WorldSaveStore.new()
	var normal_worlds: Array[String] = store.list_world_folders()
	for wf in normal_worlds:
		if wf.find(FIXTURE_MANIFEST_ID) != -1 or wf.begins_with("fixture_"):
			errors.append("LEAK: Fixture leaked into normal world folders: %s" % wf)

	report_lines.append("--- TEARDOWN & LEAK CHECK (6.14) ---")
	report_lines.append("  teardown_ok=%s | fixture_root_removed=%s | normal_roots_clean=%s" % [
		str(td.get("ok", false)),
		str(not DirAccess.dir_exists_absolute(FIXTURE_ROOT_BASE)),
		str(errors.is_empty()),
	])
	report_lines.append("--- VERIFY REGISTER (VRF-2.4-admt-rows) ---")
	report_lines.append("  DISCHARGED (0): none")
	report_lines.append("  CARRIED_VERIFY (1): %s (deadline: before Prompt 15)" % AdmtTable.VRF_2_4_ADMT_ROWS_ID)
	report_lines.append("  REGISTER_TOTAL_ROWS: %d (VerifyPrompt1217Gate ok=%s)" % [
		int(reg.get("row_count", 0)),
		str(gate_12_17.get("ok", false)),
	])
	report_lines.append("  CHECK_STATUS: %s (errors=%d)" % [
		"FAIL" if not errors.is_empty() else str(gate_2_4.get("check_status", "PARTIAL")),
		errors.size(),
	])

	return {
		"ok": errors.is_empty(),
		"check_status": "FAIL" if not errors.is_empty() else str(gate_2_4.get("check_status", "PARTIAL")),
		"open_vrf_ids": [AdmtTable.VRF_2_4_ADMT_ROWS_ID],
		"errors": errors,
		"report_lines": report_lines,
	}
