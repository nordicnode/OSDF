extends SceneTree
## Prompt 19.25 gate PARTIAL naming
## VERIFY-31.12-livestock-arbitration. Fixture herd, one
## animal per competing claim, designated handler
## unavailable; per-animal outcomes asserted exactly.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/livestock_order_arbitration.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Bulk slaughter: mood/military/prior defer, need-hunt
	# and animal intent lose, ineligible refused, clean
	# applied -- partial failure blocks nobody.
	var herd := [
		{"id": 1},
		{"id": 2, "claim": "mood_demand"},
		{"id": 3, "claim": "military_assignment"},
		{"id": 4, "claim": "need_hunt"},
		{"id": 5, "claim": "prior_order", "prior_cls": "geld"},
		{"id": 6, "claim": "animal_intent"},
		{"id": 7, "eligible": false,
			"refusal_reason": "pet"},
		{"id": 8, "claim": "prior_order",
			"prior_cls": "slaughter"},
	]
	var r: Dictionary = O.bulk_mark("slaughter", herd, 1000)
	var want := ["applied", "deferred", "deferred", "applied",
		"deferred", "applied", "refused", "cancelled"]
	if not r["ok"] or str(r["atomicity"]) != "per_animal" \
			or r["confirm_partial"]:
		fails += 1; print("bulk shape ", r)
	for i in want.size():
		var o: Dictionary = r["outcomes"][i]
		if str(o["outcome"]) != want[i] \
				or int(o["binding_tick"]) != 1000:
			fails += 1; print("outcome ", i, o)
	# Deferred stays marked/revives; refused/cancelled not.
	if not r["outcomes"][1]["marked"] \
			or not r["outcomes"][1]["revive"] \
			or r["outcomes"][6]["marked"] \
			or r["outcomes"][7]["marked"] \
			or r["outcomes"][7]["revive"]:
		fails += 1; print("marked/revive ", r["outcomes"])
	# Order of herd never arbitrates: reversed herd, same
	# per-id outcomes.
	var rev: Array = herd.duplicate()
	rev.reverse()
	var r2: Dictionary = O.bulk_mark("slaughter", rev, 1000)
	for o in r2["outcomes"]:
		if str(o["outcome"]) != want[int(o["id"]) - 1]:
			fails += 1; print("order arbitrated ", o)
	# Exceptions: adoption loses to military/intent refused;
	# war training beats military assignment deferred.
	if str(O.precedence("adoption", "animal_intent")["loser"]) \
			!= "refused":
		fails += 1; print("adoption intent")
	if str(O.precedence("train_war",
			"military_assignment")["winner"]) != "order":
		fails += 1; print("train military")
	if not O.precedence("nope", "mood_demand").is_empty() \
			or O.bulk_mark("nope", herd, 1)["ok"]:
		fails += 1; print("unknown accepted")
	# Handler unavailable: slaughter re-offers, substitute
	# re-checked (asleep/no-labour/burrow skipped, lowest
	# eligible id wins regardless of pool order).
	var designated := {"id": 10, "labour_butchery": true,
		"asleep": true}
	var pool := [
		{"id": 14, "labour_butchery": true, "in_mood": true},
		{"id": 12, "labour_butchery": false},
		{"id": 13, "labour_butchery": true,
			"burrow_restricted": true},
		{"id": 15, "labour_butchery": true},
		{"id": 11, "labour_butchery": true,
			"military_orders": true},
		{"id": 16, "labour_butchery": true},
	]
	var s: Dictionary = O.substitute("slaughter", designated,
		pool)
	if int(s["handler_id"]) != 15 \
			or str(s["verdict"]) != "substituted_rechecked":
		fails += 1; print("substitute ", s)
	# No eligible: waits, never bypasses gate.
	var s2: Dictionary = O.substitute("geld",
		{"id": 10, "labour_farming": true, "in_mood": true},
		[{"id": 11, "labour_farming": false}])
	if int(s2["handler_id"]) != 0 \
			or str(s2["verdict"]) != "waits_no_eligible":
		fails += 1; print("wait ", s2)
	# Assigned trainer unavailable: training waits for them.
	var s3: Dictionary = O.substitute("train_war",
		{"id": 10, "labour_animal_training": true,
			"asleep": true},
		[{"id": 11, "labour_animal_training": true}])
	if str(s3["verdict"]) != "waits" \
			or int(s3["handler_id"]) != 0:
		fails += 1; print("trainer wait ", s3)
	# Retraction stages: clean, travelling releases both,
	# slaughter/geld irreversible once begun, training
	# reversible, adoption complete irreversible.
	if not O.retract("slaughter", "marked_unclaimed")["ok"]:
		fails += 1; print("retract clean")
	var tr: Dictionary = O.retract("geld", "claimed_travelling")
	if not tr["ok"] or not tr["handler_released"] \
			or not tr["animal_released"]:
		fails += 1; print("retract travelling ", tr)
	for cls in ["slaughter", "geld"]:
		if O.retract(cls, "work_begun")["ok"] \
				or O.retract(cls, "complete")["ok"]:
			fails += 1; print("irreversible ", cls)
	if not O.retract("train_war", "complete")["ok"] \
			or O.retract("adoption", "complete")["ok"]:
		fails += 1; print("reversible rows")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-31.12-livestock-arbitration") != 1:
		fails += 1; print("register count")
	print("PROMPT19_25_GATE ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails)
	quit(1 if fails > 0 else 0)
