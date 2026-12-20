extends SceneTree
## Prompt 12.37 gate. PASS PARTIAL only:
## VERIFY-29.5-damp-stone-knowledge open.
const Owner := preload("res://scripts/hazard_warning_provenance.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 15, "census 3x3 + 5 resets + null model")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled")
	check(Owner.GENUINE["dig_cancel_warm_token"], "warm pin")
	check(Owner.GENUINE["dig_cancel_damp_token"], "damp pin")
	check(Owner.GENUINE["dig_cancel_pause_recenter"], "pause+recenter pin")
	check(not Owner.GENUINE["dig_cancel_box"], "no BOX pin")
	check(not Owner.GENUINE["acknowledgement_surface_evidenced"], "ack surface interim")
	check(not Owner.GENUINE["noticing_act_evidenced"], "noticing interim")
	check(not Owner.GENUINE["dwarf_detection_evidenced"], "detection never baked")
	for h in Owner.HAZARDS:
		for fn in ["noticing", "warning_scope", "acknowledgement"]:
			var r: Dictionary
			match fn:
				"noticing": r = Owner.noticing(h)
				"warning_scope": r = Owner.warning_scope(h)
				_: r = Owner.acknowledgement(h)
			check(r["ok"], fn + " " + h)
			for k in ["source", "channel", "range", "occlusion", "eligible", "delay", "failure"]:
				check(r.has(k), "tuple " + fn + " " + h + " " + k)
		check(Owner.noticing(h)["source"].contains("no in-world noticing evidenced"), "default noticing " + h)
		check(Owner.warning_scope(h)["eligible"].contains("player only"), "scope player only " + h)
		check(Owner.warning_scope(h)["ruling"].contains("player-omniscient"), "omniscience labelled " + h)
		check(Owner.warning_scope(h)["faithful_vs_repaired"].contains("VERIFY-flagged"), "faithful vs repaired " + h)
		check(Owner.acknowledgement(h)["eligible"].contains("already-informed"), "ack audiences named " + h)
		check(Owner.acknowledgement(h)["null_model"].contains("no acknowledgement state"), "null model " + h)
	check(Owner.TOKEN["aquifer"] == "DIG_CANCEL_DAMP", "aquifer damp-mediated")
	# Check leg: warn, acknowledge, redesignate to fresh digger
	check(Owner.reset("new_uninformed_digger", "damp")["verdict"] == "rewarn", "fresh digger re-warns")
	check(Owner.reset("new_uninformed_digger", "damp")["announce"] == "DIG_CANCEL_DAMP", "fresh digger announce")
	check(Owner.reset("original_informed_digger", "damp")["verdict"] == "silent", "original digger silent")
	check(Owner.reset("new_designation_same_digger", "warm")["verdict"] == "silent", "same digger new designation silent")
	check(Owner.reset("changed_hazard_class", "warm")["verdict"] == "rewarn", "changed class re-warns")
	check(Owner.reset("hazard_newly_noticed_after_ack", "aquifer")["verdict"] == "rewarn", "newly noticed re-warns")
	check(Owner.reset("new_uninformed_digger", "damp")["failure"].contains("could not have received"), "no silent knowledge transfer")
	check(not Owner.noticing("bogus")["ok"], "unknown hazard refused")
	check(not Owner.warning_scope("bogus")["ok"], "unknown scope refused")
	check(not Owner.acknowledgement("bogus")["ok"], "unknown ack refused")
	check(not Owner.reset("bogus", "damp")["ok"], "unknown reset refused")
	check(not Owner.reset("new_uninformed_digger", "bogus")["ok"], "unknown reset hazard refused")
	if fails == 0:
		print("verify_prompt_12_37_gate PASS PARTIAL census=15 VERIFY-29.5-damp-stone-knowledge open")
		quit(0)
	else:
		print("verify_prompt_12_37_gate FAIL count=", fails)
		quit(1)
