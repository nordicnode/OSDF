extends SceneTree
## Prompt 17.12 gate PARTIAL VERIFY-33.9-listed-unit-custody-rights open.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var C = load("res://scripts/listed_unit_custody.gd")
	if not C.validate().is_empty():
		fails += 1; lines.append("validate " + str(C.validate()))
	# Census complete: 8 classes x 6 events, full tuple each.
	var census := 0
	for cls in C.CLASSES:
		for event in C.EVENTS:
			var r: Dictionary = C.row(cls, event)
			census += 1
			if r.is_empty() or r["rights_bundle"].size() != 3 \
					or str(r["surface"]["tab"]).is_empty():
				fails += 1; lines.append("census " + cls + "|" + event)
	if census != 48:
		fails += 1; lines.append("census count " + str(census))
	# Rights: refused orders refused, granted orders granted.
	if C.attempt_order("long_term_visitor", "fortress",
			"assign_labour")["ok"]:
		fails += 1; lines.append("visitor labour granted")
	if C.attempt_order("merchant", "fortress", "confiscate")["ok"]:
		fails += 1; lines.append("merchant confiscate granted")
	if not C.attempt_order("citizen", "fortress",
			"assign_labour")["ok"]:
		fails += 1; lines.append("citizen labour refused")
	if C.attempt_order("citizen", "fortress", "confiscate")["ok"]:
		fails += 1; lines.append("citizen confiscate granted")
	if not C.attempt_order("prisoner", "fortress", "release")["ok"] \
			or C.attempt_order("prisoner", "fortress",
				"slaughter")["ok"]:
		fails += 1; lines.append("prisoner rights")
	if C.attempt_order("pet", "fortress", "slaughter")["ok"] \
			or not C.attempt_order("livestock", "fortress",
				"slaughter")["ok"]:
		fails += 1; lines.append("pet/livestock slaughter")
	if C.attempt_order("wild_animal", "fortress",
			"assign_room")["ok"]:
		fails += 1; lines.append("wild room granted")
	# Marked property: owner differs from possessor; capture moves
	# custody only, title stays with the marked owner.
	var rec := {"unit_class": "invader", "owner_kind": "foreign",
		"owner_id": 77, "possessor_id": 5,
		"custodian_kind": "foreign", "claimants": [],
		"dispute_state": "none", "transfer_history": []}
	var res: Dictionary = C.apply_event(rec, "capture")
	if not res["ok"] or rec["unit_class"] != "prisoner" \
			or rec["owner_id"] != 77 \
			or rec["custodian_kind"] != "fortress" \
			or rec["dispute_state"] == "none":
		fails += 1; lines.append("capture " + str(rec))
	# Custody/possession change alone never moves title.
	C.set_custody(rec, "fortress", 99)
	if rec["owner_id"] != 77 or rec["possessor_id"] != 99:
		fails += 1; lines.append("custody moved title")
	# Petition: visitor becomes citizen, property title unchanged.
	rec = {"unit_class": "long_term_visitor", "owner_kind": "self",
		"owner_id": 12, "possessor_id": 3, "custodian_kind": "self",
		"claimants": [], "dispute_state": "none",
		"transfer_history": []}
	res = C.apply_event(rec, "petition")
	if not res["ok"] or rec["unit_class"] != "citizen" \
			or rec["owner_id"] != 12:
		fails += 1; lines.append("petition " + str(rec))
	# Taming: wild none -> fortress title at taming commit.
	rec = {"unit_class": "wild_animal", "owner_kind": "none",
		"owner_id": 0, "possessor_id": 0, "custodian_kind": "none",
		"claimants": [], "dispute_state": "none",
		"transfer_history": []}
	res = C.apply_event(rec, "taming")
	if not res["ok"] or rec["unit_class"] != "livestock" \
			or rec["owner_kind"] != "fortress":
		fails += 1; lines.append("taming " + str(rec))
	# Emancipation releases livestock to wild, title none.
	res = C.apply_event(rec, "emancipation")
	if not res["ok"] or rec["unit_class"] != "wild_animal" \
			or rec["owner_kind"] != "none":
		fails += 1; lines.append("emancipation " + str(rec))
	# Death: title to estate with dispute + resolution trigger.
	rec = {"unit_class": "citizen", "owner_kind": "self",
		"owner_id": 4, "possessor_id": 8, "custodian_kind": "self",
		"claimants": [], "dispute_state": "none",
		"transfer_history": []}
	res = C.apply_event(rec, "death")
	if not res["ok"] or rec["owner_kind"] != "estate" \
			or str(res["row"]["resolution_trigger"]).is_empty():
		fails += 1; lines.append("death " + str(rec))
	# No transfer row: refused, record unchanged.
	rec = {"unit_class": "citizen", "owner_kind": "self",
		"owner_id": 4, "possessor_id": 4, "custodian_kind": "self",
		"claimants": [], "dispute_state": "none",
		"transfer_history": []}
	res = C.apply_event(rec, "taming")
	if res["ok"] or rec["unit_class"] != "citizen" \
			or not rec["transfer_history"].is_empty():
		fails += 1; lines.append("inapplicable applied")
	res = C.apply_event(rec, "unknown_event")
	if res["ok"]:
		fails += 1; lines.append("unknown event applied")
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/listed_unit_custody.gd")
	for tok in ["hover_card", "usable_flag", "private_owner"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: " + C.VRF) != 1:
		fails += 1; lines.append("register once")
	print("verify_prompt_17_12_gate %s fails=%d VERIFY-33.9-listed-unit-custody-rights open" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
