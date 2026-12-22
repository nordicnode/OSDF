extends SceneTree
## Prompt 18.85 gate PARTIAL: genuine job petitions only,
## rewritten 2026-12-22. Pending notice and blinking P, mayor
## meeting or abstract delivery, 8 kinds, purpose-only
## resident labours, assignable citizen and sanctuary work,
## artifact delivery job and parley dispatch on accept,
## temple/guild/grand location obligations, accept/reject/
## fulfil/abandon, duplicates refused, save/reload preserved,
## and no classic review of decided petitions. Host Prompt
## 16.85 cited and delegated to, never double-counted; citizen
## layer Prompt 17.82 cited only. No generic form or display
## table. Exact wording and timing interim behind the 1 open
## verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/job_petitions.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["kinds"]) != 8 or int(c["states"]) != 5 \
			or int(c["surfaces"]) != 5 or int(c["purposes"]) != 4 \
			or int(c["job_creating_kinds"]) != 2 \
			or int(c["labour_changing_kinds"]) != 3 \
			or int(c["obligation_kinds"]) != 3 \
			or int(c["mayor_meeting_kinds"]) != 4 \
			or int(c["abstract_kinds"]) != 4 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 8 \
			or bool(c["review_of_decided"]) or bool(c["generic_form"]) \
			or str(c["host_owner"]) != "16.85":
		fails += 1; lines.append("census %s" % str(c))
	for kind in ["residency", "citizenship", "sanctuary", "artifact",
			"parley", "temple", "guild", "grand_priest"]:
		var r: Dictionary = M.job_rule(kind)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != ["VERIFY-105-01-F24-18-85-petition"] \
				or (r["host_rule"] as Dictionary).is_empty():
			fails += 1; lines.append("rule " + kind)
	if not M.job_rule("protest").is_empty():
		fails += 1; lines.append("unknown kind rule")
	# Labour assignability ladder.
	if M.labour_assignable("residency", "mining", "study") \
			or not M.labour_assignable("residency", "study", "study") \
			or not M.labour_assignable("citizenship", "mining") \
			or M.labour_assignable("sanctuary", "military") \
			or M.labour_assignable("sanctuary", "nobility") \
			or not M.labour_assignable("sanctuary", "hauling") \
			or M.labour_assignable("artifact", "hauling") \
			or M.labour_assignable("temple", "hauling"):
		fails += 1; lines.append("labour assignability")
	var owner = M.new()
	if bool(owner.pending_notice()["blinking_p"]) \
			or bool(owner.pending_notice()["screen_consultable"]):
		fails += 1; lines.append("notice with none pending")
	var ids := {}
	for kind in ["residency", "citizenship", "sanctuary", "artifact",
			"parley", "temple", "guild", "grand_priest"]:
		var rec: Dictionary = owner.lodge(kind, "petitioner-" + kind,
			"subject-" + kind, 100)
		if str(rec.get("state", "")) != "pending":
			fails += 1; lines.append("lodge " + kind)
		ids[kind] = int(rec.get("id", -1))
	if int(owner.pending_notice()["pending"]) != 8 \
			or not bool(owner.pending_notice()["blinking_p"]) \
			or not bool(owner.pending_notice()["screen_consultable"]):
		fails += 1; lines.append("pending notice")
	if not owner.job_ledger.is_empty():
		fails += 1; lines.append("job created while pending")
	if str(owner.lodge("artifact", "petitioner-artifact",
			"subject-artifact", 101).get("standing", "")) \
			!= "rejected_duplicate_pending" \
			or str(owner.lodge("protest", "x", "y", 101)
			.get("standing", "")) != "rejected_unknown_kind" \
			or str(owner.lodge("artifact", "", "y", 101)
			.get("standing", "")) != "rejected_no_petitioner":
		fails += 1; lines.append("refusals")
	# Labour kinds: accept records the labour rule, no job.
	for kind in ["residency", "citizenship", "sanctuary"]:
		if str(owner.accept(ids[kind], 102).get("state", "")) \
				!= "accepted":
			fails += 1; lines.append("accept " + kind)
	if owner.labour_rule_of.get("petitioner-residency", "") \
			!= "purpose_labours_only" \
			or owner.labour_rule_of.get("petitioner-citizenship", "") \
			!= "labour_preferences_assignable" \
			or not owner.job_ledger.is_empty():
		fails += 1; lines.append("labour rules/no job")
	# Artifact accept creates exactly the delivery job.
	if str(owner.fulfil(ids["artifact"], 103).get("standing", "")) \
			!= "rejected_wrong_state":
		fails += 1; lines.append("fulfil from pending")
	owner.accept(ids["artifact"], 104)
	if owner.open_entries().size() != 1 \
			or str(owner.open_entries()[0]["job"]) \
			!= "deliver_artifact_to_visitor" \
			or str(owner.open_entries()[0]["entry"]) != "job":
		fails += 1; lines.append("artifact delivery job")
	owner.fulfil(ids["artifact"], 105)
	if not owner.open_entries().is_empty() \
			or str(owner.job_ledger[0]["state"]) != "completed":
		fails += 1; lines.append("artifact fulfil closes job")
	# Parley accept dispatches a dwarf; abandon cancels it.
	owner.accept(ids["parley"], 106)
	if owner.open_entries().size() != 1 \
			or str(owner.open_entries()[0]["job"]) \
			!= "send_dwarf_to_parley":
		fails += 1; lines.append("parley dispatch")
	owner.abandon(ids["parley"], 107)
	if not owner.open_entries().is_empty():
		fails += 1; lines.append("parley abandon cancels")
	# Location kinds owe value, not a job; reject owes nothing.
	owner.accept(ids["temple"], 108)
	owner.reject(ids["guild"], 109)
	owner.accept(ids["grand_priest"], 110)
	var owed := {}
	for e in owner.open_entries():
		if str(e["entry"]) != "obligation" \
				or not str(e["job"]).is_empty():
			fails += 1; lines.append("obligation as job")
		owed[str(e["kind"])] = int(e["value_owed"])
	if owed != {"temple": 2000, "grand_priest": 10000}:
		fails += 1; lines.append("owed %s" % str(owed))
	if str(owner.accept(ids["guild"], 111).get("standing", "")) \
			!= "rejected_wrong_state":
		fails += 1; lines.append("rejected is terminal")
	owner.fulfil(ids["temple"], 112)
	owner.abandon(ids["grand_priest"], 113)
	if not owner.open_entries().is_empty() \
			or int(owner.pending_notice()["pending"]) != 0 \
			or bool(owner.pending_notice()["blinking_p"]) \
			or not owner.review_decided().is_empty():
		fails += 1; lines.append("decided review/notice/open")
	# Save/reload preserves ledger, labour rules, id sequence.
	var restored = M.new()
	restored.load_state(owner.save_state())
	if restored.job_ledger.size() != owner.job_ledger.size() \
			or restored.labour_rule_of.get(
			"petitioner-citizenship", "") \
			!= "labour_preferences_assignable" \
			or not restored.review_decided().is_empty():
		fails += 1; lines.append("save/reload")
	var again: Dictionary = restored.lodge("artifact", "quester-2",
		"artifact-2", 200)
	if int(again.get("id", -1)) <= 8 \
			or int(restored.pending_notice()["pending"]) != 1 \
			or not restored.open_entries().is_empty():
		fails += 1; lines.append("id reuse after reload")
	var legs: Array = M.fixture_legs()
	if legs.size() != 8:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 8:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/job_petitions.gd")
	for tok in ["display_table", "petition_form", "70.100",
			"subject, petitioner, beneficiary"]:
		if src.contains(tok):
			fails += 1; lines.append("synthetic token " + tok)
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("blinking 'P'") \
			or not src.contains("PetitionsGenuine"):
		fails += 1; lines.append("interim/notice/host unlabelled")
	# Neighbours preserved: host 16.85, citizen 17.82 and
	# previous job prompt 18.23 validate.
	if not load("res://scripts/petitions_genuine.gd") \
			.validate().is_empty():
		fails += 1; lines.append("host 16.85 validate")
	if not load("res://scripts/citizen_petitions.gd") \
			.validate().is_empty():
		fails += 1; lines.append("citizen 17.82 validate")
	if not load("res://scripts/job_absence_forms.gd") \
			.validate().is_empty():
		fails += 1; lines.append("neighbour 18.23 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-105-01-F24-18-85-petition") != 1:
		fails += 1; lines.append("register row count %d"
			% reg.count("VERIFY-105-01-F24-18-85-petition"))
	if fails == 0:
		print("Prompt 18.85 gate PASS PARTIAL fails=0 kinds=8 states=5 surfaces=5 purposes=4 job_kinds=2 labour_kinds=3 obligation_kinds=3 pending_notice=blinking-P decided_review=none")
	else:
		print("Prompt 18.85 gate FAIL PARTIAL fails=%d %s"
			% [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
