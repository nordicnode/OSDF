extends SceneTree
## Prompt 18.14 gate PARTIAL naming
## VERIFY-33.11-claim-steal-vs-theft. Marked claimed, carried,
## personal and reserved items, owner 77 distinct from possessor
## 5, taken by each authority; verdict, remedy and report
## surface asserted. Cleanup asserted.
func _marked(cls: String) -> Dictionary:
	return {"id": 714, "name": "marked sword",
		"claim_class": cls, "owner_kind": "citizen",
		"owner_id": 77, "possessor_id": 5, "carrier_id": 5,
		"custodian_kind": "carrier", "claimants": ["job:999"],
		"claimed_by_job_id": 999, "reserved": cls == "reserved",
		"contested": false, "loser_requeued": false,
		"dispute_state": "none", "transfer_history": []}

func _init() -> void:
	var fails := 0
	var O = load("res://scripts/claim_stealing.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	var rows := 0
	for cls in O.CLASSES:
		for event in O.EVENTS:
			rows += 1
			var r: Dictionary = O.row(cls, event)
			if r.is_empty() or r["owner_before"] != r["owner_after"] \
					or not r.has("observable_surface"):
				fails += 1; print("census ", cls, event, r)
	if rows != 20:
		fails += 1; print("census ", rows)
	# Rights never blanket: system takes claimed only, player
	# override distinct, unauthorised take always refused,
	# owner accuse/recover granted.
	if O.rights_bundle("job_claimed")["system"]["take"] != "granted" \
			or O.rights_bundle("personal")["system"]["take"] != "refused" \
			or O.rights_bundle("reserved")["player"]["take"] != "granted" \
			or O.rights_bundle("carried")["unauthorised_taker"]["take"] != "refused" \
			or O.rights_bundle("personal")["owner"]["accuse"] != "granted" \
			or O.rights_bundle("personal")["owner"]["recover"] != "granted":
		fails += 1; print("rights")
	# Lawful preemption: claim moves to winner, loser requeued,
	# title owner 77 and possessor 5 untouched.
	var claimed := _marked("job_claimed")
	var pre: Dictionary = O.apply_event(claimed,
		"system_preemption", "system", 1814)
	if not bool(pre["ok"]) or pre["verdict"] != "lawful_preemption" \
			or int(claimed["claimed_by_job_id"]) != 1814 \
			or not bool(claimed["loser_requeued"]) \
			or int(claimed["owner_id"]) != 77 \
			or int(claimed["possessor_id"]) != 5:
		fails += 1; print("preemption ", pre, claimed)
	# System cannot preempt carried/personal/reserved.
	for cls in ["carried", "personal", "reserved"]:
		var rec := _marked(cls)
		var res: Dictionary = O.apply_event(rec,
			"system_preemption", "system", 1814)
		if bool(res["ok"]) or res["verdict"] != "preemption_refused" \
			or int(rec["claimed_by_job_id"]) != 999 \
			or int(rec["owner_id"]) != 77:
			fails += 1; print(cls, " system ", res, rec)
	# Player override of personal/reserved: custody moves,
	# contested marker/dispute retained, title stays citizen 77.
	for cls in ["personal", "reserved", "carried"]:
		var rec2 := _marked(cls)
		var ov: Dictionary = O.apply_event(rec2,
			"player_ordered_taking", "player", 1814)
		if not bool(ov["ok"]) \
				or ov["verdict"] != "player_override_contested" \
				or not bool(rec2["contested"]) \
				or str(rec2["custodian_kind"]) != "fortress" \
				or int(rec2["owner_id"]) != 77 \
				or not str(ov["row"]["observable_surface"]["marker"]).contains("retained"):
			fails += 1; print(cls, " override ", ov, rec2)
		# Remedy then recovers to owner, dispute cleared.
		var rem: Dictionary = O.apply_event(rec2, "remedy", "owner")
		if not bool(rem["ok"]) or rem["verdict"] != "remedy_recovery" \
				or int(rec2["possessor_id"]) != 77 \
				or bool(rec2["contested"]) \
				or str(rec2["dispute_state"]) != "none":
			fails += 1; print(cls, " remedy ", rem, rec2)
	# Unauthorised taking is theft in every class: refused,
	# nothing moves, accusation surface distinct from preemption.
	for cls in O.CLASSES:
		var rec3 := _marked(cls)
		var th: Dictionary = O.apply_event(rec3,
			"unauthorised_taking", "unauthorised_taker", 1814)
		if bool(th["ok"]) or th["verdict"] != "theft_refused" \
				or int(rec3["claimed_by_job_id"]) != 999 \
				or int(rec3["possessor_id"]) != 5 \
				or str(rec3["dispute_state"]) != "theft_accusation" \
				or not str(th["row"]["observable_surface"]["report"]).contains("theft_refused"):
			fails += 1; print(cls, " theft ", th, rec3)
	# Loser requeue and classify.
	var loser := _marked("job_claimed")
	if not bool(O.apply_event(loser, "loser_requeue",
			"prior_claimant")["ok"]) \
			or not bool(loser["loser_requeued"]):
		fails += 1; print("loser ", loser)
	if O.classify(_marked("reserved")) != "reserved" \
			or O.classify({"owner_kind": "citizen"}) != "personal":
		fails += 1; print("classify")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-33.11-claim-steal-vs-theft") != 1:
		fails += 1; print("register count")
	claimed.clear(); loser.clear()
	if not claimed.is_empty() or not loser.is_empty():
		fails += 1; print("cleanup")
	print("verify_prompt_18_14_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(0 if fails == 0 else 1)
