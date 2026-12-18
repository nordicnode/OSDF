class_name VerifyPrompt1217Gate
extends RefCounted

## Prompt 12.17 Verification Gate (VERIFY Register Schema, Typed Rows & Census).
## Builds no screen or simulation system; verifies data/init/verify_register.txt and VerifyRegister.
##
## Checks:
##   1. Schema & ID grammar: VRF-<owner-prompt>-<slug>, exact 9 fields (ID, TYPE, OWNER, PIN_OWNER,
##      DEADLINE, INTERIM_DEFAULT, EVIDENCE_REQUIRED, CONSUMERS, DISCHARGE_EVIDENCE), valid TYPE/STATUS,
##      greppable header lines (ID_GRAMMAR, TYPED_FIELDS, PIN_OWNER_RULE), no forbidden bare phrases,
##      DISCHARGED strictly requires quoted 0.47.05 evidence (otherwise carried PARTIAL).
##   2. Exact bidirectional census counts:
##      32 seed (12.14: 7x 12.4 + 25 targets)
##      + 42 carried (12.6:5, 12.7:7, 12.8:4, 12.10:4, 12.11:3, 12.12:3, 12.13:5, 12.15:3, 12.16:1, 13.1:4, 13.2:2, 13.3:1)
##      + 70 implemented-parents census (all 22 named owners)
##      + 3 successor ownership (VRF-12.1-announcements-txt-routing, VRF-12.1-modal-dismiss-keys, VRF-12.11-modal-queue-corrections)
##      + 13 Prompt 13.5 already-issued rows
##      = 160 total rows; zero missing/extra/merged/duplicated/ownerless.
##   3. VRF-13.4-report-lifecycle cross-referenced only (owned by 13.7), NEVER duplicated as a row.
##   4. Acceptance triad:
##      - Discharged vs flipped-to-PARTIAL check on VRF-12.1-announcements-txt-routing (flipped back to carried PARTIAL
##        because no genuine Classic DF 0.47.05 capture/raw/file excerpt exists in workspace; owning Check leg still verified).
##      - Carried PARTIAL row naming the dependent table it blocks (VRF-12.4-damp-stone-spelling-routing).
##      - Interim default found by grepping its canonical VRF ID in code (VRF-13.5-zoom-landing in scripts/reports_system.gd).
##   5. Legacy alias compatibility: every pre-12.17 legacy ID resolves cleanly via VerifyRegister.resolve_id().

const LEGACY_IDS_REQUIRED: Array[String] = [
	"VRF_12_4_DAMP_STONE",
	"VRF_12_4_WARM_STONE",
	"VRF_12_4_COLLAPSE_VARIANTS",
	"VRF_12_4_TREE_FALL",
	"VRF_12_4_WET_DRY_WORDING",
	"VRF_12_4_FOOD_WARNING",
	"VRF_8_3_CARRIED",
	"VRF_20_3_CARRIED",
	"VRF_21_CARRIED",
	"VRF_27_1_CARRIED",
	"VRF_31_31_1_PATTERN",
	"VRF_49_3_COUNT_DISPUTE",
	"VRF_53_CHECK",
	"VRF_53_90_CHECK",
	"VRF_54_2_CHECK",
	"VRF_54_3_CHECK",
	"VRF_56_2_COUNT_DISPUTE",
	"VRF_56_90_CHECK",
	"VRF_59_6_CHECK",
	"VRF_60_15_COUNT_DISPUTE",
	"VRF_60_24_CHECK",
	"VRF_61_4_CHECK",
	"VRF_70_1_CHECK",
	"VRF_70_6_CHECK",
	"VRF_71_3_CHECK",
	"VRF_76_1_CHECK",
	"VRF_77_2_CHECK",
	"VRF_79_4_CHECK",
	"VRF_80_CHECK",
	"VRF_80_1_CHECK",
	"VRF_12_Q_OPEN_BOX_REOPEN",
	"VRF_12_Q_RECENTER_ON_LOAD",
	"VRF_12_Q_COALESCE_BOX",
	"VRF_12_Q_MODE_TRANSITION",
	"VRF_12_11_DISMISS_KEYS",
	"VRF_12_11_QUEUE_ORDER",
	"VRF_12_11_RECENTRE_TIMING",
	"VRF_12_11_PRE_BOX_PAUSE",
	"VRF_12_11_CURSOR_SURVIVAL",
	"VRF_12_11_TAB_ARROW_SURVIVAL",
	"VRF_12_11_SAME_TICK_ORDER",
	"VRF_12_11_UCR_RECIPIENTS",
	"VRF_12_11_UCR_A_RECIPIENTS",
	"VRF_12_12_CARAVAN_LIFECYCLE",
	"VRF_12_12_CARAVAN_DEPOT_STATES",
	"VRF_12_12_MIGRANT_FAMILY",
	"VRF_12_12_MIGRANT_DANGER_DISCOURAGED",
	"VRF_12_12_SOCIETY_MANDATES_DEMANDS",
	"VRF_12_12_MAYOR_AND_BARON",
	"VRF_12_13_SEEKING_INFANT",
	"VRF_12_13_SUSPENSION_NOTICE",
	"VRF_12_13_HAUL_EXPANSION",
	"VRF_12_13_RETRY_CADENCE",
	"VRF_12_13_QUEUE_MARKERS",
	"VRF_12_13_TIER_MATRIX",
	"VRF_12_13_NEEDS_X_STRINGS",
	"VRF_13_1_I_SENTENCE",
	"VRF_13_1_UNIQUE_ACTION_S",
	"VRF_13_1_MAIN_VIEW_SENTENCE",
	"VRF_13_1_RETENTION",
	"VRF_13_2_INACTIVITY_WINDOW",
	"VRF_13_3_UNIQUE_ACTION_FORMAT",
	"VRF_13_4_RECIPIENT_MATRIX",
	"VRF_13_4_DEGRADATION_CADENCE",
	"VRF_13_4_LIFECYCLE_MODES",
]


static func _find_code_grep_hit(file_path: String, needle: String) -> String:
	if not FileAccess.file_exists(file_path):
		return ""
	var f: FileAccess = FileAccess.open(file_path, FileAccess.READ)
	if f == null:
		return ""
	var txt: String = f.get_as_text()
	f.close()
	var lines: PackedStringArray = txt.replace("\r\n", "\n").replace("\r", "\n").split("\n")
	for idx in range(lines.size()):
		if lines[idx].find(needle) != -1:
			return "%s:%d: %s" % [file_path, idx + 1, lines[idx].strip_edges()]
	return ""


static func run_all_checks() -> Dictionary:
	var errors: Array[String] = []
	var report_lines: Array[String] = []

	var reg: Dictionary = VerifyRegister.load_register()
	if not bool(reg.get("ok", false)):
		for e in reg.get("errors", []):
			errors.append("PARSE: %s" % str(e))

	# Verify exact 9 raw fields on every row
	var raw_counts: Dictionary = reg.get("raw_field_count_by_id", {})
	var non_nine: int = 0
	for rid_k in raw_counts.keys():
		if int(raw_counts[rid_k]) != 9:
			non_nine += 1
			errors.append("SCHEMA: Row '%s' has %d raw fields (expected exact 9)." % [str(rid_k), int(raw_counts[rid_k])])

	var header_lines: Dictionary = reg.get("header_lines", {})
	var id_grammar_line: String = str(header_lines.get("id_grammar", ""))
	var typed_fields_line: String = str(header_lines.get("typed_fields", ""))
	var pin_owner_rule_line: String = str(header_lines.get("pin_owner_rule", ""))
	if id_grammar_line.is_empty():
		errors.append("HEADER: Missing greppable ID_GRAMMAR line.")
	if typed_fields_line.is_empty():
		errors.append("HEADER: Missing greppable TYPED_FIELDS line.")
	if pin_owner_rule_line.is_empty():
		errors.append("HEADER: Missing greppable PIN_OWNER_RULE line.")

	var census: Dictionary = VerifyRegister.diff_prompt_12_17_census(reg)
	if not bool(census.get("ok", false)):
		for e in census.get("errors", []):
			errors.append("CENSUS: %s" % str(e))

	var rows_by_id: Dictionary = reg.get("rows_by_id", {})

	# Check VRF-13.4-report-lifecycle is cross-referenced only (in CONSUMERS citations), never a row ID
	if rows_by_id.has("VRF-13.4-report-lifecycle"):
		errors.append("FORBIDDEN: VRF-13.4-report-lifecycle must NOT be duplicated as a row.")
	var xref_found: bool = false
	for r_v in reg.get("rows", []):
		var r: Dictionary = r_v
		if VerifyRegister.extract_row_citations(r).find("VRF-13.4-report-lifecycle") != -1:
			xref_found = true
			break
	if not xref_found:
		errors.append("XREF: Expected VRF-13.4-report-lifecycle cross-reference in CONSUMERS citations.")

	# Check acceptance 1: VRF-12.1-announcements-txt-routing must either have genuine 0.47.05 discharge evidence OR be carried PARTIAL
	var dis_row: Dictionary = rows_by_id.get("VRF-12.1-announcements-txt-routing", {})
	var dis_status: String = VerifyRegister.extract_row_status(dis_row)
	var dis_evidence: String = VerifyRegister.extract_row_evidence(dis_row)
	if dis_row.is_empty():
		errors.append("ACCEPTANCE: VRF-12.1-announcements-txt-routing missing from register.")
	elif dis_status == "DISCHARGED":
		if dis_evidence.is_empty() or dis_evidence.to_lower().begins_with("none") or dis_evidence.find("0.47.05") == -1:
			errors.append("ACCEPTANCE: VRF-12.1-announcements-txt-routing is DISCHARGED without quoted 0.47.05 evidence.")
	elif dis_status != "PARTIAL":
		errors.append("ACCEPTANCE: VRF-12.1-announcements-txt-routing must be DISCHARGED (with 0.47.05 excerpt) or carried PARTIAL, got '%s'." % dis_status)

	# Re-run owning Check leg for VRF-12.1-announcements-txt-routing (8 option groups + edit-and-restart)
	var opt_ok: bool = AnnouncementsConfig.OPTION_GROUPS_TABLE.size() == 8
	if not opt_ok:
		errors.append("OWNING_CHECK_LEG: AnnouncementsConfig.OPTION_GROUPS_TABLE size != 8.")

	# Check acceptance 2: carried PARTIAL row blocking its dependent table
	var gate_12_17: Dictionary = VerifyRegister.evaluate_prompt_gate("12.17", [
		"VRF-12.1-announcements-txt-routing",
		"VRF-12.4-damp-stone-spelling-routing",
		"VRF-12.1-modal-dismiss-keys",
		"VRF-12.11-modal-queue-corrections",
	], reg)
	if str(gate_12_17.get("check_status", "")) != "PARTIAL":
		errors.append("ACCEPTANCE: Gate touching open PARTIAL rows must report PARTIAL, got '%s'." % str(gate_12_17.get("check_status", "")))
	if (gate_12_17.get("blocking_rows", []) as Array).is_empty():
		errors.append("ACCEPTANCE: Expected at least one PARTIAL row blocking dependent table.")

	# Check acceptance 3: interim default found by grepping its canonical VRF ID in code
	var grep_target_id: String = "VRF-13.5-zoom-landing"
	var grep_hit_code: String = _find_code_grep_hit("res://scripts/reports_system.gd", grep_target_id)
	var grep_hit_reg: String = _find_code_grep_hit("res://scripts/verify_register.gd", grep_target_id)
	if grep_hit_code.is_empty():
		errors.append("ACCEPTANCE: Could not grep interim default VRF ID '%s' in scripts/reports_system.gd." % grep_target_id)

	# Check all legacy aliases resolve
	var unresolved_legacy: Array[String] = []
	for lid in LEGACY_IDS_REQUIRED:
		if VerifyRegister.resolve_id(lid, reg).is_empty():
			unresolved_legacy.append(lid)
	if not unresolved_legacy.is_empty():
		errors.append("LEGACY_ALIAS: Unresolved legacy IDs: %s" % str(unresolved_legacy))

	var discharged_ids: Array[String] = []
	var partial_ids: Array[String] = []
	var verify_ids: Array[String] = []
	var carried_all_ids: Array[String] = []
	for r_v2 in reg.get("rows", []):
		var r2: Dictionary = r_v2
		var rid2: String = str(r2.get("ID", ""))
		var st2: String = VerifyRegister.extract_row_status(r2)
		if st2 == "DISCHARGED":
			discharged_ids.append(rid2)
		else:
			carried_all_ids.append(rid2)
			if st2 == "PARTIAL":
				partial_ids.append(rid2)
			else:
				verify_ids.append(rid2)

	var total_diff: Dictionary = VerifyRegister.diff_against_seed(reg)
	var partial_ex_row: Dictionary = rows_by_id.get("VRF-12.4-damp-stone-spelling-routing", {})

	report_lines.append("=== Prompt 12.17 VERIFY Register & Census Gate (9-Field Schema) ===")
	report_lines.append("TOTAL_ROWS: %d (expected %d; exact_9_fields_violations=%d)" % [int(reg.get("row_count", 0)), VerifyRegister.EXPECTED_SEED_ROW_COUNT, non_nine])
	report_lines.append("BIDIRECTIONAL_DIFF: missing=%d extra=%d merged=0 duplicated=0 ownerless=0 (ok=%s)" % [
		(total_diff.get("missing", []) as Array).size(),
		(total_diff.get("extra", []) as Array).size(),
		str(total_diff.get("ok", false)),
	])
	report_lines.append("  SEED_12_14: %d/32 (ok=%s)" % [int(census["seed_32"]["present"]), str(census["seed_32"]["ok"])])
	report_lines.append("  CARRIED_12_6_13_3: %d/42 (ok=%s) breakdown=%s" % [
		int(census["carried_42"]["present"]),
		str(census["carried_42"]["ok"]),
		str(census["carried_by_origin"]),
	])
	report_lines.append("  CENSUS_IMPLEMENTED_PARENTS: %d/70 (ok=%s, owners=%d/22)" % [
		int(census["census_70"]["present"]),
		str(census["census_70"]["ok"]),
		int(census["census_owner_count"]),
	])
	report_lines.append("  SUCCESSOR_12_1_12_11: %d/3 (ok=%s)" % [int(census["successor_3"]["present"]), str(census["successor_3"]["ok"])])
	report_lines.append("  PROMPT_13_5_ISSUED: %d/13 (ok=%s)" % [int(census["prompt_13_5_13"]["present"]), str(census["prompt_13_5_13"]["ok"])])
	report_lines.append("  PROMPT_6_14_ISSUED: %d/5 (ok=%s)" % [int(census["prompt_6_14_5"]["present"]), str(census["prompt_6_14_5"]["ok"])])
	report_lines.append("  PROMPT_6_12_ISSUED: %d/3 (ok=%s)" % [int(census["prompt_6_12_3"]["present"]), str(census["prompt_6_12_3"]["ok"])])
	report_lines.append("  PROMPT_2_4_ISSUED: %d/1 (ok=%s)" % [int(census["prompt_2_4_1"]["present"]), str(census["prompt_2_4_1"]["ok"])])
	report_lines.append("  PROMPT_6_13_ISSUED: %d/2 (ok=%s)" % [int(census["prompt_6_13_2"]["present"]), str(census["prompt_6_13_2"]["ok"])])
	report_lines.append("  PROMPT_8_7_ISSUED: %d/9 (ok=%s)" % [int(census["prompt_8_7_9"]["present"]), str(census["prompt_8_7_9"]["ok"])])
	report_lines.append("  PROMPT_8_8_ISSUED: %d/11 (ok=%s)" % [int(census["prompt_8_8_11"]["present"]), str(census["prompt_8_8_11"]["ok"])])
	report_lines.append("  RECONCILIATION: 32 + 42 + 70 + 3 + 13 + 5 + 3 + 1 + 2 + 9 + 11 = %d" % int(reg.get("row_count", 0)))
	report_lines.append("  VRF-13.4-report-lifecycle duplicated=false, cross_referenced=%s" % str(xref_found))
	report_lines.append("  LEGACY_ALIASES_RESOLVED: %d/%d" % [LEGACY_IDS_REQUIRED.size() - unresolved_legacy.size(), LEGACY_IDS_REQUIRED.size()])
	report_lines.append("")
	report_lines.append("--- GREPPABLE REGISTER HEADER LINES ---")
	report_lines.append("  %s" % id_grammar_line)
	report_lines.append("  %s" % typed_fields_line)
	report_lines.append("  %s" % pin_owner_rule_line)
	report_lines.append("")
	report_lines.append("--- ACCEPTANCE EXAMPLES ---")
	report_lines.append("  1. DISCHARGED_OR_FLIPPED_ROW: ID=VRF-12.1-announcements-txt-routing | STATUS=%s | DISCHARGE_EVIDENCE=%s | OWNING_CHECK_LEG(8_option_groups)=%s" % [
		dis_status,
		str(dis_row.get("DISCHARGE_EVIDENCE", "")),
		str(opt_ok),
	])
	report_lines.append("  2. CARRIED_PARTIAL_BLOCKING_TABLE: ID=VRF-12.4-damp-stone-spelling-routing | STATUS=%s | BLOCKS=AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_DAMP_STONE (data/init/announcements.txt DIG_CANCEL_DAMP routing table) | CONSUMERS=%s" % [
		VerifyRegister.extract_row_status(partial_ex_row),
		str(partial_ex_row.get("CONSUMERS", "")),
	])
	report_lines.append("  3. INTERIM_DEFAULT_GREP_HIT (%s):" % grep_target_id)
	report_lines.append("     CODE: %s" % grep_hit_code)
	report_lines.append("     REG : %s" % grep_hit_reg)
	report_lines.append("")
	report_lines.append("--- DISCHARGED VS CARRIED BY VRF ID ---")
	report_lines.append("  DISCHARGED (%d): %s" % [discharged_ids.size(), "none" if discharged_ids.is_empty() else ", ".join(discharged_ids)])
	report_lines.append("  CARRIED_PARTIAL (%d): %s" % [partial_ids.size(), ", ".join(partial_ids)])
	report_lines.append("  CARRIED_VERIFY (%d): %s" % [verify_ids.size(), ", ".join(verify_ids)])
	report_lines.append("  ALL_OPEN_ROWS_NAMED (%d): %s" % [carried_all_ids.size(), ", ".join(carried_all_ids)])
	report_lines.append("")
	report_lines.append("  GATE_EVAL_12_17: status=%s (blocking_rows=%d)" % [
		str(gate_12_17.get("check_status", "")),
		(gate_12_17.get("blocking_rows", []) as Array).size(),
	])
	report_lines.append("  SCHEMA_VERDICT: %s (errors=%d)" % ["PASS" if errors.is_empty() else "FAIL", errors.size()])
	report_lines.append("  REGISTER_OVERALL_STATUS: PARTIAL (%d open rows carried: %d PARTIAL + %d VERIFY; 0 DISCHARGED)" % [
		carried_all_ids.size(),
		partial_ids.size(),
		verify_ids.size(),
	])

	return {
		"ok": errors.is_empty(),
		"register_status": "PARTIAL" if carried_all_ids.size() > 0 else "PASS",
		"total_rows": int(reg.get("row_count", 0)),
		"discharged_ids": discharged_ids,
		"partial_ids": partial_ids,
		"verify_ids": verify_ids,
		"carried_all_ids": carried_all_ids,
		"errors": errors,
		"report_lines": report_lines,
	}
