extends SceneTree
## Prompt 19.14 gate PARTIAL: all D-items open until producer re-runs;
## VRF-19.14-register-extension/-scope-lines/-producer-rerun open.
const EXPECTED := ["D-15.1-forbidden-worn-item", "D-15.1-rectangle-forbid",
	"D-15.2-corpse-pile", "D-15.2-fluid-3-of-7", "D-15.2-contaminant",
	"D-15.2-engraving", "D-16.3-contents-workshop", "D-16.3-contents-depot",
	"D-16.3-contents-cage", "D-16.3-contents-stockpile",
	"D-17.2-unit-classes-citizen", "D-17.2-unit-classes-invader",
	"D-17.2-unit-classes-wildlife", "D-17.2-unit-classes-dead-missing",
	"D-17.3-cascade-triage", "D-18.1-job-states", "D-19.4-cascade-triage",
	"D-19.7-item-mixture", "D-19.8-item-mixture",
	"D-19.10-subscreen-fixtures", "D-19.11-stocks-fixtures",
	"D-19.12-aggregation-fixtures", "D-19.13-barrel-stack-counts",
	"D-19.13-broker-absence"]
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/deferred_leg_register_19_14.gd")
	var M = load("res://scripts/deferred_check_register_19.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Both-direction diff: no orphan D-item, no unregistered clause.
	var got := []
	for it in O.items():
		got.append(str(it["id"]))
		if str(it["discharger"]) in ["", "later", "none"]:
			fails += 1; print("unnamed discharger ", it["id"])
		if str(it["reachable"]).is_empty():
			fails += 1; print("reachable not separated ", it["id"])
	for id in EXPECTED:
		if id not in got:
			fails += 1; print("missing ", id)
	for id in got:
		if id not in EXPECTED:
			fails += 1; print("orphan ", id)
	if got.size() != EXPECTED.size():
		fails += 1; print("count ", got.size())
	# 19.9 rows cited, never re-entered: no ID overlap.
	for it in M.items():
		if str(it["id"]) in got:
			fails += 1; print("19.9 row re-entered ", it["id"])
	if O.MODEL_19_9 != "res://scripts/deferred_check_register_19.gd":
		fails += 1; print("model citation")
	# No shell passes with open D-items; PARTIAL names them.
	for src in ["15.1", "15.2", "16.3", "17.2", "17.3", "18.1", "19.4",
			"19.7", "19.8", "19.10", "19.11", "19.12", "19.13"]:
		var st: Dictionary = O.source_status(src)
		if st["status"] != "PARTIAL" or st["open_ids"].is_empty():
			fails += 1; print("source not PARTIAL ", src)
	if O.parent_status()["status"] != "PARTIAL":
		fails += 1; print("parent not PARTIAL")
	# Discharge rehearsal on a copy; original stays open.
	var copy: Array = O.items()
	var bad: Dictionary = O.discharge(copy, "D-15.2-fluid-3-of-7", "later",
		"D-15.2-fluid-3-of-7", "rerun")
	if bad["ok"]:
		fails += 1; print("later discharger accepted")
	var noev: Dictionary = O.discharge(copy, "D-15.2-fluid-3-of-7", "210",
		"D-15.2-fluid-3-of-7", "")
	if noev["ok"]:
		fails += 1; print("evidence-free discharge accepted")
	var wrong: Dictionary = O.discharge(copy, "D-15.2-fluid-3-of-7", "210",
		"fluid leg", "rerun")
	if wrong["ok"]:
		fails += 1; print("non-verbatim citation accepted")
	var ok: Dictionary = O.discharge(copy, "D-15.2-fluid-3-of-7", "210",
		"D-15.2-fluid-3-of-7", "producer rerun retained")
	if not ok["ok"] or not ok["discharged"]:
		fails += 1; print("discharge failed")
	if "D-15.2-fluid-3-of-7" not in O.open_ids():
		fails += 1; print("original mutated")
	# Scope lines print by citation; scope stated, no later-parent rows.
	if "19.14" not in O.SCOPE_LINE_28_11 or "28.11" not in O.SCOPE_LINE_28_11:
		fails += 1; print("scope line 28.11")
	if "19.14" not in O.SCOPE_LINE_56_91 or "56.91" not in O.SCOPE_LINE_56_91:
		fails += 1; print("scope line 56.91")
	if O.SCOPE != "parents 15 to 19.13 only":
		fails += 1; print("scope")
	var mirror := FileAccess.get_file_as_string("res://data/deferred_leg_register_19_14.txt")
	if ("count: " + str(EXPECTED.size())) not in mirror:
		fails += 1; print("mirror count")
	for id in EXPECTED:
		if mirror.count(id) != 1:
			fails += 1; print("mirror ", id)
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-19.14-register-extension", "VRF-19.14-scope-lines",
			"VRF-19.14-producer-rerun"]:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id)
	print("verify_prompt_19_14_gate ", "PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
