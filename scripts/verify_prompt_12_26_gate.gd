extends SceneTree
## Prompt 12.26 gate PASS PARTIAL.
const Owner := preload("res://scripts/mood_failure.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 18: fails.append("census %d" % rows.size())
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or not str(r["verify"]).contains("VRF-12.26") \
				or not str(r["hazards"]).contains("repaired-interim"):
			fails.append("row " + str(r.get("class", "?")))
	if not Owner.GENUINE["berserk_token_pause_recenter"] \
			or Owner.GENUINE["stark_raving_token"] \
			or Owner.GENUINE["melancholy_token"] \
			or Owner.GENUINE["failure_clock_evidenced"]:
		fails.append("genuine pin")
	# waiting: no outcome, clock counts down, partial delivery no extend
	var w := Owner.evaluate({"claim_tick": 1000, "now_tick": 1000,
		"unit_id": "u1"})
	if w["mood_outcome"] or w["ticks_remaining"] != Owner.CLOCK_TICKS:
		fails.append("waiting")
	# expiry: exactly one outcome, deterministic, no generic row
	var e1 := Owner.evaluate({"claim_tick": 0, "now_tick": Owner.CLOCK_TICKS,
		"unit_id": "u1"})
	var e2 := Owner.evaluate({"claim_tick": 0, "now_tick": Owner.CLOCK_TICKS + 5000,
		"unit_id": "u1"})
	if not e1["mood_outcome"] or e1["outcome"] != e2["outcome"] \
			or e1["rows"].size() > 1 or e1["generic_insanity_row"]:
		fails.append("expiry exactly-one")
	# death while waiting: death rows only, even past expiry
	var d := Owner.evaluate({"claim_tick": 0, "now_tick": Owner.CLOCK_TICKS + 9,
		"unit_id": "u1", "dead": true})
	if d["mood_outcome"] or d["rows"] != ["death"]:
		fails.append("death leg")
	# player errors: deconstruct fails now, forbid continues, consumed waits
	var f := Owner.evaluate({"claim_tick": 0, "now_tick": 10, "unit_id": "u2",
		"error_case": "workshop_deconstructed"})
	if not f["mood_outcome"]: fails.append("deconstruct fail-now")
	var c := Owner.evaluate({"claim_tick": 0, "now_tick": 10, "unit_id": "u2",
		"error_case": "workshop_forbidden"})
	if c["mood_outcome"]: fails.append("forbid continues")
	var m := Owner.evaluate({"claim_tick": 0, "now_tick": 10, "unit_id": "u2",
		"error_case": "material_consumed_elsewhere"})
	if m["mood_outcome"]: fails.append("consumed waits for expiry")
	# late delivery before expiry resumes; complete never outcomes
	var r := Owner.evaluate({"claim_tick": 0, "now_tick": Owner.CLOCK_TICKS - 1,
		"unit_id": "u3", "materials_complete": true,
		"error_case": "late_delivery_before_expiry"})
	if r["mood_outcome"] or not r["resumed"]: fails.append("recovery")
	# refusals
	if Owner.evaluate({"claim_tick": 0, "now_tick": 1, "unit_id": "u",
		"error_case": "bogus"})["ok"]: fails.append("unknown case")
	if Owner.evaluate({"claim_tick": 10, "now_tick": 1,
		"unit_id": "u"})["ok"]: fails.append("time travel")
	if fails.is_empty():
		print("verify_prompt_12_26_gate PASS PARTIAL census 18 clock 33600 expiry exactly-one death-rows-only deconstruct-fail-now forbid-continues recovery")
	else:
		print("verify_prompt_12_26_gate FAIL ", fails)
	quit(0 if fails.is_empty() else 1)
