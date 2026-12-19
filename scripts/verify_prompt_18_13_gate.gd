extends SceneTree
## Prompt 18.13 gate PARTIAL naming
## VERIFY-33.10-job-input-title-eligibility. Fixture-only
## staged jobs (6.14 contract cited) whose only inputs are
## marked personal, foreign, forbidden, estate, dump, melt
## and already-claimed items, owner 77 distinct from
## possessor 5; claim, substitution, cancellation, consumption
## and owner recovery asserted per row. Cleanup asserted.
func _marked(cls: String) -> Dictionary:
	var rec := {"id": 710, "name": "marked cloth",
		"input_class": cls, "owner_kind": "citizen",
		"owner_id": 77, "possessor_id": 5,
		"custodian_kind": "stockpile", "claimants": [],
		"claimed_by_job_id": 0, "dispute_state": "none",
		"transfer_history": [], "forbidden": false,
		"dump": false, "melt": false, "consumed": false}
	match cls:
		"communal":
			rec["owner_kind"] = "fortress"; rec["owner_id"] = 0
		"foreign":
			rec["owner_kind"] = "foreign"
		"estate":
			rec["owner_kind"] = "estate"
		"forbidden":
			rec["forbidden"] = true
		"dump_designated":
			rec["dump"] = true
		"melt_designated":
			rec["melt"] = true
		"already_claimed":
			rec["claimed_by_job_id"] = 999
			rec["claimants"] = ["job:999"]
	return rec

func _init() -> void:
	var fails := 0
	var O = load("res://scripts/job_input_rights.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	# Census completeness: 8 classes x 5 families x 5 events,
	# every row a full tuple, no event silently omitted.
	var rows := 0
	for cls in O.CLASSES:
		for family in O.FAMILIES:
			for event in O.EVENTS:
				rows += 1
				var r: Dictionary = O.row(cls, event, family)
				if r.is_empty() or not r.has("owner_after") \
						or not r.has("rights_bundle") \
						or not r.has("observable_surface"):
					fails += 1; print("census gap ", cls, family, event)
	if rows != 200:
		fails += 1; print("census ", rows)
	# No blanket usable flag: personal fortress claim refused
	# while cancel granted; owner recover granted, consume not.
	var bundle: Dictionary = O.rights_bundle("personal", "workshop")
	if bundle["fortress"]["claim"] != "refused" \
			or bundle["fortress"]["cancel"] != "granted" \
			or bundle["owner"]["recover"] != "granted" \
			or bundle["owner"]["consume"] != "refused" \
			or bundle["other_job"]["claim"] != "refused":
		fails += 1; print("rights bundle ", bundle)
	# Ineligible classes: claim and consumption refused with
	# title, possessor and claim state untouched; substitution
	# to communal crosses the boundary and refuses; fortress
	# cancellation and owner recovery then succeed.
	for cls in ["personal", "foreign", "estate", "forbidden"]:
		var rec := _marked(cls)
		var claim: Dictionary = O.apply_event(rec, "job_claim",
			"fortress", "workshop", 1813)
		if bool(claim["ok"]) or int(rec["owner_id"]) != 77 \
				or int(rec["possessor_id"]) != 5 \
				or int(rec["claimed_by_job_id"]) != 0:
			fails += 1; print(cls, " claim ", claim, rec)
		var eat: Dictionary = O.apply_event(rec, "consumption",
			"claimant_job", "workshop", 1813)
		if bool(eat["ok"]) or bool(rec["consumed"]):
			fails += 1; print(cls, " consumption ", eat)
		var sub: Dictionary = O.apply_event(rec, "substitution",
			"fortress", "workshop", 1813, _marked("communal"))
		if bool(sub["ok"]):
			fails += 1; print(cls, " substitution crossing ", sub)
		var cancel: Dictionary = O.apply_event(rec,
			"cancellation", "fortress", "workshop", 1813)
		if not bool(cancel["ok"]) or int(rec["owner_id"]) != 77:
			fails += 1; print(cls, " cancellation ", cancel, rec)
		var recover: Dictionary = O.apply_event(rec,
			"owner_recovery", "owner", "workshop", 1813)
		if not bool(recover["ok"]) \
				or int(rec["possessor_id"]) != 77 \
				or int(rec["claimed_by_job_id"]) != 0:
			fails += 1; print(cls, " recovery ", recover, rec)
	# Communal: claim moves custody/claim only, same-class
	# substitution lawful, consumption transforms to product.
	var com := _marked("communal")
	if not O.is_eligible_input(com,
			{"id": 1813, "type": "make_crafts"}):
		fails += 1; print("communal eligibility")
	var cclaim: Dictionary = O.apply_event(com, "job_claim",
		"fortress", "workshop", 1813)
	if not bool(cclaim["ok"]) \
			or int(com["claimed_by_job_id"]) != 1813 \
			or str(com["owner_kind"]) != "fortress" \
			or int(com["possessor_id"]) != 5:
		fails += 1; print("communal claim ", cclaim, com)
	var csub: Dictionary = O.apply_event(com, "substitution",
		"fortress", "workshop", 1813, _marked("communal"))
	if not bool(csub["ok"]):
		fails += 1; print("communal substitution ", csub)
	var ceat: Dictionary = O.apply_event(com, "consumption",
		"claimant_job", "workshop", 1813)
	if not bool(ceat["ok"]) or not bool(com["consumed"]) \
			or str(com["owner_kind"]) != "fortress":
		fails += 1; print("communal consumption ", ceat, com)
	# Dump route: workshop refused, hauling claim + disposal.
	var dump := _marked("dump_designated")
	if bool(O.apply_event(dump, "job_claim", "fortress",
			"workshop", 1813)["ok"]):
		fails += 1; print("dump workshop claim allowed")
	if not bool(O.apply_event(dump, "job_claim", "fortress",
			"hauling", 1813)["ok"]):
		fails += 1; print("dump hauling claim refused")
	if not bool(O.apply_event(dump, "consumption",
			"claimant_job", "hauling", 1813)["ok"]) \
			or str(dump["owner_kind"]) != "none":
		fails += 1; print("dump disposal ", dump)
	# Melt route: workshop refused, melting claim + transform.
	var melt := _marked("melt_designated")
	if bool(O.apply_event(melt, "job_claim", "fortress",
			"workshop", 1813)["ok"]):
		fails += 1; print("melt workshop claim allowed")
	if not bool(O.apply_event(melt, "job_claim", "fortress",
			"melting", 1813)["ok"]):
		fails += 1; print("melt melting claim refused")
	if not bool(O.apply_event(melt, "consumption",
			"claimant_job", "melting", 1813)["ok"]) \
			or str(melt["owner_kind"]) != "fortress":
		fails += 1; print("melt consumption ", melt)
	# Already claimed: a second job can neither claim nor
	# consume; fortress cancellation releases, owner recovers.
	var held := _marked("already_claimed")
	if O.is_eligible_input(held, {"id": 1813, "type": "make_crafts"}):
		fails += 1; print("already-claimed eligible to second job")
	if bool(O.apply_event(held, "job_claim", "other_job",
			"workshop", 1813)["ok"]) \
			or int(held["claimed_by_job_id"]) != 999:
		fails += 1; print("second claim ", held)
	if bool(O.apply_event(held, "consumption", "other_job",
			"workshop", 1813)["ok"]) or bool(held["consumed"]):
		fails += 1; print("second consumption ", held)
	if not bool(O.apply_event(held, "cancellation", "fortress",
			"workshop", 1813)["ok"]) \
			or int(held["claimed_by_job_id"]) != 0:
		fails += 1; print("claimed cancellation ", held)
	if not bool(O.apply_event(held, "owner_recovery", "owner",
			"workshop", 1813)["ok"]) \
			or int(held["possessor_id"]) != 77:
		fails += 1; print("claimed recovery ", held)
	# Classification precedence and family mapping.
	if O.classify(_marked("forbidden"), 1813) != "forbidden" \
			or O.classify(_marked("already_claimed"), 1813) \
				!= "already_claimed" \
			or O.family_for_job({"type": "haul_item"}) != "hauling" \
			or O.family_for_job({"type": "melt_item"}) != "melting":
		fails += 1; print("classify/family")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-33.10-job-input-title-eligibility") != 1:
		fails += 1; print("register count")
	held.clear(); com.clear(); dump.clear(); melt.clear()
	if not held.is_empty() or not com.is_empty():
		fails += 1; print("cleanup")
	print("verify_prompt_18_13_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(0 if fails == 0 else 1)
