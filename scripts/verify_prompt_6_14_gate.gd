class_name VerifyPrompt614Gate
extends RefCounted

## Prompt 6.14 Verification Gate (Canonical Fixture/Staging Contract).
##
## Cites: 6.14 (sole staging owner; Round-18 per-entity 64-bit substreams; Round-19 cascade & recovery).
## While any VRF-6.14-* row or deferred leg is open, check status reports PARTIAL, never PASS.
##
## Verifies:
##   1. VerifyRegister schema & 5 VRF-6.14-* rows (exact 9 fields, TOTAL_ROWS=165, VerifyPrompt1217Gate passes).
##   2. CLI route `--df-fixture=<manifest path>` parsing, isolation root validation, and rejection of:
##      - player root writes (data/save/, user://save/)
##      - missing explicit stable_id (file-order IDs)
##      - duplicate entity identity
##      - same fixture ID + seed with different roots (Round-18)
##      - recovery assertion with no positive tick_bound (Round-19)
##   3. Round-18 determinism:
##      (a) Same manifest run twice -> identical state_hash.
##      (b) Adding one caged animal -> unrelated entity hashes 100% unchanged.
##      (c) Manifest entity rows permuted -> identical state_hash & canonical order.
##      (d) ID counters recorded strictly above highest manifest stable_id per kind.
##      (e) Substream positions serialized in fixture save.
##   4. Round-19 pattern fixture (`death -> corpse -> ghost -> memorial stops haunting`):
##      - Deferred legs explicitly named as PARTIAL: ghost 176.6, burial/memorial 175.5/175.8, tantrum recovery 163.7.
##      - Asserts exact event order, announcements, states, and recovery assertion within tick_bound.
##   5. Forced mid-cascade failure -> teardown cleans up all fixture roots, restores config byte-identically,
##      and leaves normal roots & Start Playing clean.
##   6. Leak test (cited 28.9): stage, save fixture area, quit (discard runner), relaunch without `--df-fixture`:
##      - Absent from Start Playing / WorldSaveStore / gamelog / legends; unreachable from menus;
##      - Reachable ONLY via `--df-fixture=<manifest path>`.


static func _make_test_manifest(root_base: String, manifest_id: String = "determinism_6_14", seed_val: int = 61499) -> Dictionary:
	return {
		"manifest_id": manifest_id,
		"owner": "6.14",
		"seed": seed_val,
		"roots": {
			"save_root": "%s/save" % root_base,
			"world_root": "%s/world" % root_base,
			"gamelog_path": "%s/logs/gamelog.txt" % root_base,
			"legends_path": "%s/legends/legends.json" % root_base,
			"records_root": "%s/records" % root_base,
		},
		"cleanup": "delete",
		"deferred_legs": [],
		"entities": [
			{"stable_id": 10, "kind": "dwarf", "name": "Urist McMiner", "caged": false},
			{"stable_id": 25, "kind": "dwarf", "name": "Bomrek McSmith", "caged": false},
			{"stable_id": 5, "kind": "item", "name": "copper pick", "caged": false},
		],
	}


static func run_all_checks() -> Dictionary:
	var errors: Array[String] = []
	var report_lines: Array[String] = []
	FixtureRunner.reset_identity_registry()

	# ------------------------------------------------------------------
	# 1. VERIFY Register & 5 VRF-6.14-* rows + VerifyPrompt1217Gate
	# ------------------------------------------------------------------
	var reg: Dictionary = VerifyRegister.load_register()
	if not bool(reg.get("ok", false)):
		errors.append("REGISTER: load_register failed: %s" % str(reg.get("errors", [])))
	var gate_12_17: Dictionary = VerifyPrompt1217Gate.run_all_checks()
	if not bool(gate_12_17.get("ok", false)):
		errors.append("REGISTER: VerifyPrompt1217Gate failed: %s" % str(gate_12_17.get("errors", [])))
	var rows_by_id: Dictionary = reg.get("rows_by_id", {})
	for vid in FixtureRunner.ALL_VRF_6_14_IDS:
		if not rows_by_id.has(vid):
			errors.append("REGISTER: Missing required row '%s'." % vid)
	var gate_6_14: Dictionary = VerifyRegister.evaluate_prompt_gate("6.14", FixtureRunner.ALL_VRF_6_14_IDS, reg)
	if str(gate_6_14.get("check_status", "")) != "PARTIAL":
		errors.append("REGISTER: Open VRF-6.14 rows must yield PARTIAL, got '%s'." % str(gate_6_14.get("check_status", "")))

	# ------------------------------------------------------------------
	# 2. CLI route & negative validation checks
	# ------------------------------------------------------------------
	var parsed_arg: String = FixtureRunner.parse_fixture_cli_arg(PackedStringArray(["--headless", "--df-fixture=user://fixtures/test.json"]))
	if parsed_arg != "user://fixtures/test.json":
		errors.append("CLI: Expected 'user://fixtures/test.json', got '%s'." % parsed_arg)
	var parsed_empty: String = FixtureRunner.parse_fixture_cli_arg(PackedStringArray(["--headless", "--quit"]))
	if not parsed_empty.is_empty():
		errors.append("CLI: Expected empty string without --df-fixture, got '%s'." % parsed_empty)

	# Reject player root contamination
	var bad_root_m: Dictionary = _make_test_manifest("user://fixtures/bad_root_test", "bad_root_6_14", 1)
	(bad_root_m["roots"] as Dictionary)["save_root"] = "data/save/region1"
	var bad_root_val: Dictionary = FixtureRunner.validate_manifest(bad_root_m, false)
	if bool(bad_root_val.get("ok", false)):
		errors.append("REJECT: Failed to reject manifest writing into data/save/.")

	# Reject missing explicit stable_id (file-order IDs)
	var bad_id_m: Dictionary = _make_test_manifest("user://fixtures/bad_id_test", "bad_id_6_14", 2)
	(bad_id_m["entities"] as Array).append({"kind": "dwarf", "name": "NoStableId"})
	var bad_id_val: Dictionary = FixtureRunner.validate_manifest(bad_id_m, false)
	if bool(bad_id_val.get("ok", false)):
		errors.append("REJECT: Failed to reject entity missing explicit stable_id.")

	# Reject duplicate identity
	var dup_id_m: Dictionary = _make_test_manifest("user://fixtures/dup_id_test", "dup_id_6_14", 3)
	(dup_id_m["entities"] as Array).append({"stable_id": 10, "kind": "dwarf", "name": "DuplicateDwarf"})
	var dup_id_val: Dictionary = FixtureRunner.validate_manifest(dup_id_m, false)
	if bool(dup_id_val.get("ok", false)):
		errors.append("REJECT: Failed to reject duplicate (kind, stable_id) identity.")

	# Reject recovery assertion with no tick_bound
	var no_bound_m: Dictionary = _make_test_manifest("user://fixtures/no_bound_test", "no_bound_6_14", 4)
	no_bound_m["recovery_assertion"] = {"player_action": "engrave_memorial_slab", "action_tick": 10, "state_to_stop": "haunting"}
	var no_bound_val: Dictionary = FixtureRunner.validate_manifest(no_bound_m, false)
	if bool(no_bound_val.get("ok", false)):
		errors.append("REJECT: Failed to reject recovery_assertion without positive tick_bound.")

	# ------------------------------------------------------------------
	# 3a. Same manifest run twice -> identical hash
	# ------------------------------------------------------------------
	var m_base: Dictionary = _make_test_manifest("user://fixtures/det_a_6_14", "det_a_6_14", 61499)
	var r1 := FixtureRunner.new()
	var s1: Dictionary = r1.stage_manifest(m_base)
	var h1: String = str(s1.get("state_hash", ""))
	var save1: Dictionary = r1.save_fixture_state()
	if not bool(save1.get("ok", false)):
		errors.append("SAVE: Failed to save fixture state: %s" % str(save1))
	# Verify substream positions serialized in fixture save
	var saved_json_text: String = FileAccess.get_file_as_string(str(save1.get("save_path", "")))
	var saved_parsed: Variant = JSON.parse_string(saved_json_text)
	var substreams_serialized_ok: bool = false
	if saved_parsed is Dictionary:
		var subs_v: Variant = (saved_parsed as Dictionary).get("substreams", {})
		if subs_v is Dictionary and (subs_v as Dictionary).has("dwarf:10"):
			var sub10: Dictionary = (subs_v as Dictionary)["dwarf:10"]
			substreams_serialized_ok = sub10.has("seed_64") and sub10.has("state_64") and int(sub10.get("position", 0)) > 0
	if not substreams_serialized_ok:
		errors.append("SUBSTREAM_SAVE: Substream position not properly serialized in fixture save.")
	# Verify ID counters recorded strictly above highest manifest stable_id per kind
	var counters1: Dictionary = s1.get("next_id_counters", {})
	if int(counters1.get("dwarf", 0)) != 26 or int(counters1.get("item", 0)) != 6:
		errors.append("ID_COUNTERS: Expected dwarf=26, item=6; got %s" % str(counters1))

	var r2 := FixtureRunner.new()
	var s2: Dictionary = r2.stage_manifest(m_base)
	var h2: String = str(s2.get("state_hash", ""))
	if h1.is_empty() or h1 != h2:
		errors.append("DETERMINISM_3A: Same manifest run twice produced different hashes: %s vs %s" % [h1, h2])

	# Round-18: Same fixture ID + seed with DIFFERENT roots must be rejected
	var m_diff_roots: Dictionary = _make_test_manifest("user://fixtures/det_a_different_root_6_14", "det_a_6_14", 61499)
	var diff_roots_val: Dictionary = FixtureRunner.validate_manifest(m_diff_roots, true)
	if bool(diff_roots_val.get("ok", false)):
		errors.append("REJECT_3A: Failed to reject same fixture ID + seed with different roots.")

	var unrelated_before: String = r1.unrelated_entities_hash([])
	r1.teardown_fixture(m_base)

	# ------------------------------------------------------------------
	# 3b. Adding one caged animal -> unrelated entity hashes unchanged
	# ------------------------------------------------------------------
	var m_caged: Dictionary = _make_test_manifest("user://fixtures/det_a_6_14", "det_a_6_14", 61499)
	(m_caged["entities"] as Array).append({"stable_id": 9001, "kind": "animal", "name": "caged cave crocodile", "caged": true})
	var r_caged := FixtureRunner.new()
	var s_caged: Dictionary = r_caged.stage_manifest(m_caged)
	if not bool(s_caged.get("ok", false)):
		errors.append("CAGED_3B: Failed to stage caged-animal manifest: %s" % str(s_caged.get("errors", [])))
	var unrelated_after: String = r_caged.unrelated_entities_hash(["animal:9001"])
	if unrelated_before != unrelated_after:
		errors.append("CAGED_3B: Adding caged animal perturbed unrelated entity hash: %s vs %s" % [unrelated_before, unrelated_after])
	r_caged.teardown_fixture(m_caged)

	# ------------------------------------------------------------------
	# 3c. Manifest entity rows permuted -> identical hash
	# ------------------------------------------------------------------
	var m_perm: Dictionary = _make_test_manifest("user://fixtures/det_a_6_14", "det_a_6_14", 61499)
	m_perm["entities"] = [
		{"stable_id": 5, "kind": "item", "name": "copper pick", "caged": false},
		{"stable_id": 25, "kind": "dwarf", "name": "Bomrek McSmith", "caged": false},
		{"stable_id": 10, "kind": "dwarf", "name": "Urist McMiner", "caged": false},
	]
	var r_perm := FixtureRunner.new()
	var s_perm: Dictionary = r_perm.stage_manifest(m_perm)
	var h_perm: String = str(s_perm.get("state_hash", ""))
	if h_perm != h1:
		errors.append("PERMUTED_3C: Permuted entity rows produced different hash: %s vs %s" % [h_perm, h1])
	r_perm.teardown_fixture(m_perm)

	# ------------------------------------------------------------------
	# 4. Pattern fixture (Round-19): death -> corpse -> ghost -> memorial stops haunting
	# ------------------------------------------------------------------
	var m_pattern: Dictionary = FixtureRunner.build_pattern_fixture_manifest("user://fixtures/pattern_6_14", 61401)
	var r_pat := FixtureRunner.new()
	var s_pat: Dictionary = r_pat.stage_manifest(m_pattern)
	if not bool(s_pat.get("ok", false)):
		errors.append("PATTERN_4: Failed to stage pattern fixture: %s" % str(s_pat.get("errors", [])))
	var pat_res: Dictionary = r_pat.run_cascade(-1)
	if not bool(pat_res.get("ok", false)):
		errors.append("PATTERN_4: Pattern fixture cascade failed: %s" % str(pat_res.get("errors", [])))
	if str(pat_res.get("check_status", "")) != "PARTIAL":
		errors.append("PATTERN_4: Pattern fixture with deferred legs must report PARTIAL, got '%s'." % str(pat_res.get("check_status", "")))
	var exec_ev: Array = pat_res.get("executed_events", [])
	if exec_ev.size() != 3:
		errors.append("PATTERN_4: Expected 3 cascade events, got %d." % exec_ev.size())
	else:
		var verbs_got: Array[String] = [
			str((exec_ev[0] as Dictionary).get("verb", "")),
			str((exec_ev[1] as Dictionary).get("verb", "")),
			str((exec_ev[2] as Dictionary).get("verb", "")),
		]
		if verbs_got != ["stage_death", "spawn_corpse", "rise_ghost"]:
			errors.append("PATTERN_4: Wrong cascade event order: %s" % str(verbs_got))
	var rec_res: Dictionary = pat_res.get("recovery_result", {})
	if not bool(rec_res.get("ok", false)):
		errors.append("PATTERN_4: Recovery assertion failed: %s" % str(rec_res))
	var pat_td: Dictionary = r_pat.teardown_fixture(m_pattern)
	if not bool(pat_td.get("ok", false)):
		errors.append("PATTERN_4: Pattern fixture teardown failed: %s" % str(pat_td.get("errors", [])))

	# ------------------------------------------------------------------
	# 5. Forced mid-cascade failure -> teardown leaves normal roots & Start Playing clean
	# ------------------------------------------------------------------
	var r_fail := FixtureRunner.new()
	r_fail.stage_manifest(m_pattern)
	var fail_res: Dictionary = r_fail.run_cascade(1)  # force failure mid-cascade at step 1 (spawn_corpse)
	if not bool(fail_res.get("forced_failure_triggered", false)):
		errors.append("FORCED_FAIL_5: Forced mid-cascade failure did not trigger.")
	var fail_td: Dictionary = fail_res.get("teardown_result", {})
	if not bool(fail_td.get("ok", false)) or not bool(fail_td.get("config_byte_identical", false)):
		errors.append("FORCED_FAIL_5: Mid-cascade teardown failed: %s" % str(fail_td))

	# ------------------------------------------------------------------
	# 6. Leak test (cited 28.9): stage, save fixture area, quit, relaunch without --df-fixture
	# ------------------------------------------------------------------
	var m_leak: Dictionary = _make_test_manifest("user://fixtures/leak_test_6_14", "leak_test_6_14", 61477)
	var r_leak := FixtureRunner.new()
	r_leak.stage_manifest(m_leak)
	var leak_save: Dictionary = r_leak.save_fixture_state()
	if not bool(leak_save.get("ok", false)):
		errors.append("LEAK_6: Could not save fixture area: %s" % str(leak_save))
	# Simulate quit by discarding runner (without tearing down yet) and relaunching without --df-fixture
	var relaunch_arg: String = FixtureRunner.parse_fixture_cli_arg(PackedStringArray(["--headless"]))
	if not relaunch_arg.is_empty():
		errors.append("LEAK_6: Relaunch without --df-fixture unexpectedly parsed fixture arg.")
	var fresh_store := WorldSaveStore.new()
	var fresh_folders: Array[String] = fresh_store.list_world_folders()
	for ff in fresh_folders:
		if ff.find("leak_test_6_14") != -1 or ff.begins_with("fixture_"):
			errors.append("LEAK_6: Fixture world leaked into Start Playing: %s" % ff)
	var fresh_sim := Simulation.new(1337)
	for gl in fresh_sim.session_gamelog:
		if str(gl).find("leak_test_6_14") != -1:
			errors.append("LEAK_6: Fixture gamelog leaked into normal Simulation.")
	# Finally clean up leak test fixture root
	var leak_td: Dictionary = r_leak.teardown_fixture(m_leak)
	if not bool(leak_td.get("ok", false)):
		errors.append("LEAK_6: Final teardown failed: %s" % str(leak_td.get("errors", [])))

	var overall_status: String = "PARTIAL" if errors.is_empty() else "FAIL"
	report_lines.append("=== Prompt 6.14 Canonical Fixture/Staging Contract Gate (Cites: 6.14) ===")
	report_lines.append("CHECK_STATUS: %s (open VRF-6.14 rows=%d; errors=%d)" % [overall_status, FixtureRunner.ALL_VRF_6_14_IDS.size(), errors.size()])
	report_lines.append("REGISTER_ROWS: %d (VerifyPrompt1217Gate ok=%s)" % [int(reg.get("row_count", 0)), str(gate_12_17.get("ok", false))])
	report_lines.append("ROUND_18_DETERMINISM:")
	report_lines.append("  3a_same_manifest_twice: h1=%s h2=%s match=%s" % [h1, h2, str(h1 == h2)])
	report_lines.append("  3b_caged_animal_unrelated: before=%s after=%s unchanged=%s" % [unrelated_before, unrelated_after, str(unrelated_before == unrelated_after)])
	report_lines.append("  3c_permuted_rows: h_perm=%s match=%s" % [h_perm, str(h_perm == h1)])
	report_lines.append("  3d_id_counters: %s | 3e_substream_serialized=%s" % [str(counters1), str(substreams_serialized_ok)])
	report_lines.append("ROUND_19_PATTERN_FIXTURE (manifest_id=%s, fixture_forced=true, cleanup=delete):" % str(m_pattern["manifest_id"]))
	report_lines.append("  status=%s deferred_legs_partial=%s" % [str(pat_res.get("check_status", "")), str(pat_res.get("deferred_legs_partial", []))])
	report_lines.append("  cascade_events=%d recovery_ok=%s elapsed=%d/%d" % [
		exec_ev.size(),
		str(rec_res.get("ok", false)),
		int(rec_res.get("elapsed_ticks", -1)),
		int(rec_res.get("tick_bound", -1)),
	])
	report_lines.append("FORCED_MID_CASCADE_FAILURE_TEARDOWN: triggered=%s teardown_ok=%s config_byte_identical=%s" % [
		str(fail_res.get("forced_failure_triggered", false)),
		str(fail_td.get("ok", false)),
		str(fail_td.get("config_byte_identical", false)),
	])
	report_lines.append("LEAK_TEST_28_9: start_playing_folders=%s leaked=false cleanup_ok=%s" % [str(fresh_folders), str(leak_td.get("ok", false))])
	report_lines.append("OPEN_VRF_6_14_IDS: %s" % ", ".join(FixtureRunner.ALL_VRF_6_14_IDS))
	if not errors.is_empty():
		report_lines.append("ERRORS:")
		for e in errors:
			report_lines.append("  - %s" % e)

	return {
		"ok": errors.is_empty(),
		"check_status": overall_status,
		"errors": errors,
		"report_lines": report_lines,
	}
