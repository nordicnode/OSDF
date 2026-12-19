extends SceneTree
## FULL paydown batch 0b gate: VERIFY register parser truthfulness.
## Asserts both schemas parse, TOTAL_ROWS (1166 block rows) passes,
## pipe rows are surfaced not dropped, duplicates named not merged,
## every line accounted, violation classes reported with counts.
const Reg := preload("res://scripts/verify_register.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func _init() -> void:
	var r: Dictionary = Reg.load_register()
	print("declared=", r["declared_total"], " block_rows=", r["block_row_count"],
		" rows=", r["row_count"], " unique=", r["unique_id_count"],
		" schemas=", r["schema_counts"])
	print("line_accounting=", r["line_accounting"])
	print("violation_counts=", r["violation_counts"])
	print("duplicate_ids=", r["duplicate_ids"])
	print("errors=", r["errors"])
	check(bool(r["ok"]), "parse integrity ok")
	check(int(r["declared_total"]) == 1166, "header TOTAL_ROWS 1166")
	check(int(r["block_row_count"]) == 1166, "block rows match header")
	check(int(r["row_count"]) == 1169, "all rows incl pipe")
	check(int(r["unique_id_count"]) == 1166, "unique ids incl pipe")
	check(int(r["schema_counts"]["id_block"]) == 1076, "id_block 1076")
	check(int(r["schema_counts"]["bare_id"]) == 90, "bare_id 90")
	check(int(r["schema_counts"]["pipe"]) == 3, "pipe 3")
	check((r["duplicate_ids"] as Array).size() == 3, "3 duplicate ids named")
	for rid in ["VRF-12.18-retention-cap", "VRF-12.18-food-warning-threshold",
			"VRF-2.2-diagonal-multiplier"]:
		check(rid in r["duplicate_ids"], "dup named " + rid)
		check((r["rows_all_by_id"][rid] as Array).size() == 2, "both rows kept " + rid)
	var la: Dictionary = r["line_accounting"]
	check(int(la["unparsed"]) == 0, "no unparsed lines")
	check(int(la["total"]) == int(la["blank"]) + int(la["comment"])
		+ int(la["separator"]) + int(la["row_start"]) + int(la["field"])
		+ int(la["pipe_row"]) + int(la["unparsed"]), "every line accounted")
	check(not bool(r["schema_ok"]), "schema violations exist and are reported")
	var vc: Dictionary = r["violation_counts"]
	for cls in ["alias_field:DISCHARGE", "alias_field:EVIDENCE", "alias_field:INTERIM",
			"missing_field:PIN_OWNER", "missing_field:TYPE", "extra_field:STATUS",
			"bare_id_row", "pipe_row", "header_excludes_pipe_rows", "duplicate_id", "forbidden_cross_reference_row"]:
		check(int(vc.get(cls, 0)) > 0, "violation class surfaced " + cls)
	check(int(vc.get("header_excludes_pipe_rows", 0)) == 3, "pipe header gap = 3")
	# Pipe rows parsed into canonical fields, not dropped.
	var pipe_row: Dictionary = r["rows_by_id"].get("VRF-5.4-carried-verify-1", {})
	check(str(pipe_row.get("OWNER", "")) == "5.4", "pipe owner parsed")
	check(str(pipe_row.get("STATUS", "")) == "VERIFY", "pipe status parsed")
	# Alias fields canonicalised for consumers.
	var alias_row: Dictionary = r["rows_by_id"].get("VRF-12.18-retention-cap", {})
	check(not str(alias_row.get("INTERIM_DEFAULT", "")).is_empty(), "INTERIM canonicalised")
	check(not str(alias_row.get("DISCHARGE_EVIDENCE", "")).is_empty(), "DISCHARGE canonicalised")
	# Synthetic: duplicate field + orphan line are never silently merged/dropped.
	var syn: Dictionary = Reg.parse_register_text(
		"# ID_GRAMMAR: x\n# TYPED_FIELDS x\n# PIN_OWNER_RULE: x\n# TOTAL_ROWS: 1\n"
		+ "ID: VRF-1.1-test\nOWNER: 1.1\nOWNER: 9.9\nstray line here\n")
	check(int(syn["block_row_count"]) == 1, "synthetic block count")
	check(int(syn["violation_counts"].get("duplicate_field:OWNER", 0)) == 1,
		"duplicate field surfaced")
	check(str(syn["rows"][0].get("OWNER", "")) == "1.1", "first field kept")
	check(int(syn["line_accounting"]["unparsed"]) == 1, "stray line unparsed, not dropped")
	check(not bool(syn["ok"]), "stray line fails parse integrity")
	if fails == 0:
		print("verify_register_parser_gate PASS PARTIAL (schema violations reported, not hidden)")
	else:
		print("verify_register_parser_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
