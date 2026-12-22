extends SceneTree
## Prompt 17.82 gate PARTIAL: genuine citizen petitions only,
## rewritten 2026-12-22. Pending notice and blinking P, mayor
## meeting or abstract delivery, 8 kinds, citizen petitioner
## classes, status changes on accept, citizen thoughts on
## temple/guild/grand-priest decisions, accept/reject/fulfil/
## abandon, duplicates refused, save/reload preserved, and no
## classic review of decided petitions. Host Prompt 16.85
## cited and delegated to, never double-counted. No generic
## form or display table. Exact wording and timing interim
## behind the 1 open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_petitions.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["kinds"]) != 8 or int(c["states"]) != 5 \
			or int(c["surfaces"]) != 5 \
			or int(c["citizen_petitioner_kinds"]) != 3 \
			or int(c["status_changing_kinds"]) != 3 \
			or int(c["citizen_thought_kinds"]) != 3 \
			or int(c["mayor_meeting_kinds"]) != 4 \
			or int(c["abstract_kinds"]) != 4 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 8 \
			or bool(c["review_of_decided"]) or bool(c["generic_form"]) \
			or str(c["host_owner"]) != "16.85":
		fails += 1; lines.append("census %s" % str(c))
	for kind in ["residency", "citizenship", "sanctuary", "artifact",
			"parley", "temple", "guild", "grand_priest"]:
		var r: Dictionary = M.citizen_rule(kind)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != ["VERIFY-105-01-F23-17-82-petition"] \
				or (r["host_rule"] as Dictionary).is_empty():
			fails += 1; lines.append("rule " + kind)
	if not M.citizen_rule("protest").is_empty():
		fails += 1; lines.append("unknown kind rule")
	var owner = M.new()
	if bool(owner.pending_notice()["blinking_p"]) \
			or bool(owner.pending_notice()["screen_consultable"]):
		fails += 1; lines.append("notice with none pending")
	var ids := {}
	for kind in ["residency", "citizenship", "sanctuary", "artifact",
			"parley", "temple", "guild", "grand_priest"]:
		var rec: Dictionary = owner.lodge(kind, "petitioner-" + kind, "subject-" + kind, 100)
		if str(rec.get("state", "")) != "pending":
			fails += 1; lines.append("lodge " + kind)
		ids[kind] = int(rec.get("id", -1))
	if int(owner.pending_notice()["pending"]) != 8 \
			or not bool(owner.pending_notice()["blinking_p"]) \
			or not bool(owner.pending_notice()["screen_consultable"]):
		fails += 1; lines.append("pending notice")
	if str(owner.lodge("temple", "petitioner-temple", "subject-temple", 101).get("standing", "")) != "rejected_duplicate_pending" \
			or str(owner.lodge("protest", "x", "y", 101).get("standing", "")) != "rejected_unknown_kind" \
			or str(owner.lodge("temple", "", "y", 101).get("standing", "")) != "rejected_no_petitioner":
		fails += 1; lines.append("refusals")
	# Status ladder: residency is not citizenship; citizenship is.
	if str(owner.accept(ids["residency"], 102).get("state", "")) != "accepted" \
			or owner.status_of("petitioner-residency") != "long_term_resident":
		fails += 1; lines.append("residency status")
	if str(owner.accept(ids["citizenship"], 103).get("state", "")) != "accepted" \
			or owner.status_of("petitioner-citizenship") != "citizen":
		fails += 1; lines.append("citizenship status")
	# Rejection grants nothing and is terminal.
	if str(owner.reject(ids["sanctuary"], 104).get("state", "")) != "rejected" \
			or owner.status_of("petitioner-sanctuary") != "rescued_non_citizen" \
			or str(owner.accept(ids["sanctuary"], 105).get("standing", "")) != "rejected_wrong_state" \
			or str(owner.fulfil(ids["sanctuary"], 105).get("standing", "")) != "rejected_wrong_state":
		fails += 1; lines.append("reject sanctuary")
	# Citizen thoughts: temple accept + fulfil positive, guild
	# reject negative, grand priest abandon negative; foreign
	# kinds record no citizen thoughts.
	if str(owner.fulfil(ids["temple"], 106).get("standing", "")) != "rejected_wrong_state":
		fails += 1; lines.append("fulfil from pending")
	owner.accept(ids["temple"], 107)
	if str(owner.fulfil(ids["temple"], 108).get("state", "")) != "fulfilled":
		fails += 1; lines.append("temple fulfil")
	owner.reject(ids["guild"], 109)
	if str(owner.abandon(ids["grand_priest"], 110).get("state", "")) != "abandoned":
		fails += 1; lines.append("grand priest abandon")
	owner.reject(ids["artifact"], 111)
	if str(owner.abandon(ids["parley"], 112).get("state", "")) != "abandoned":
		fails += 1; lines.append("parley abandon")
	var pos := 0
	var neg := 0
	for t in owner.thought_ledger:
		if str(t["valence"]) == "positive":
			pos += 1
		elif str(t["valence"]) == "negative":
			neg += 1
		if str(t["kind"]) in ["artifact", "parley", "residency", "citizenship", "sanctuary"]:
			fails += 1; lines.append("foreign thought " + str(t["kind"]))
	if pos != 2 or neg != 2 or owner.thought_ledger.size() != 4:
		fails += 1; lines.append("thoughts pos=%d neg=%d" % [pos, neg])
	if not owner.review_decided().is_empty() \
			or int(owner.pending_notice()["pending"]) != 0 \
			or bool(owner.pending_notice()["blinking_p"]):
		fails += 1; lines.append("decided review/notice")
	# Save/reload preserves statuses, thoughts and id sequence.
	var restored = M.new()
	restored.load_state(owner.save_state())
	if restored.status_of("petitioner-citizenship") != "citizen" \
			or restored.status_of("petitioner-residency") != "long_term_resident" \
			or restored.thought_ledger.size() != 4 \
			or not restored.review_decided().is_empty():
		fails += 1; lines.append("save/reload")
	var again: Dictionary = restored.lodge("temple", "sect-2", "deity-2", 200)
	if int(again.get("id", -1)) <= 8 \
			or int(restored.pending_notice()["pending"]) != 1:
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
		"res://scripts/citizen_petitions.gd")
	for tok in ["display_table", "petition_form", "70.100",
			"subject, petitioner, beneficiary"]:
		if src.contains(tok):
			fails += 1; lines.append("synthetic token " + tok)
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("blinking 'P'") \
			or not src.contains("PetitionsGenuine"):
		fails += 1; lines.append("interim/notice/host unlabelled")
	# Neighbours preserved: host 16.85 and previous 17.30 validate.
	if not load("res://scripts/petitions_genuine.gd").validate().is_empty():
		fails += 1; lines.append("host 16.85 validate")
	if not load("res://scripts/citizen_obligation.gd").validate().is_empty():
		fails += 1; lines.append("neighbour 17.30 validate")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-105-01-F23-17-82-petition") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-105-01-F23-17-82-petition"))
	if fails == 0:
		print("Prompt 17.82 gate PASS PARTIAL fails=0 kinds=8 states=5 surfaces=5 citizen_kinds=3 status_kinds=3 thought_kinds=3 pending_notice=blinking-P decided_review=none")
	else:
		print("Prompt 17.82 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
