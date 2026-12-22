extends SceneTree
## Prompt 16.85 gate PARTIAL: genuine petitions only, rewritten
## 2026-12-22. Pending notice and blinking P, petitioner/mayor
## meeting or abstract delivery, 8 kinds (residency, citizenship,
## sanctuary, artifact, parley, temple, guild, grand priest),
## accept/reject/fulfil/abandon, duplicates refused, pause/save/
## reload preserved, and no classic review of decided petitions.
## No generic form or display table. Exact wording and timing
## interim behind the 1 open verification row; PARTIAL, no FULL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/petitions_genuine.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["kinds"]) != 8 or int(c["states"]) != 5 \
			or int(c["mayor_meeting_kinds"]) != 4 \
			or int(c["abstract_kinds"]) != 4 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 8 \
			or bool(c["review_of_decided"]) or bool(c["generic_form"]):
		fails += 1; lines.append("census %s" % str(c))
	for kind in M.KINDS:
		var r: Dictionary = M.kind_rule(kind)
		if r.is_empty() or not bool(r["interim"]) \
				or r["verify"] != ["VERIFY-105-01-F22-16-85-petition"]:
			fails += 1; lines.append("rule " + kind)
	if not M.kind_rule("nope").is_empty():
		fails += 1; lines.append("unknown kind rule")
	# Lifecycle across every kind.
	var owner = M.new()
	if bool(owner.pending_notice()["blinking_p"]) \
			or bool(owner.pending_notice()["screen_consultable"]):
		fails += 1; lines.append("notice with none pending")
	var ids := {}
	for kind in M.KINDS:
		var rec: Dictionary = owner.lodge(kind, "petitioner-" + kind, "subject-" + kind, 100)
		if str(rec.get("state", "")) != "pending":
			fails += 1; lines.append("lodge " + kind)
		ids[kind] = int(rec.get("id", -1))
	if int(owner.pending_notice()["pending"]) != 8 \
			or not bool(owner.pending_notice()["blinking_p"]) \
			or not bool(owner.pending_notice()["screen_consultable"]):
		fails += 1; lines.append("pending notice")
	# Duplicate pending refused; unknown kind/petitioner refused.
	var dup: Dictionary = owner.lodge("temple", "petitioner-temple", "subject-temple", 101)
	if str(dup.get("standing", "")) != "rejected_duplicate_pending" \
			or int(owner.pending_notice()["pending"]) != 8:
		fails += 1; lines.append("duplicate %s" % str(dup))
	if str(owner.lodge("protest", "x", "y", 101).get("standing", "")) != "rejected_unknown_kind" \
			or str(owner.lodge("temple", "", "y", 101).get("standing", "")) != "rejected_no_petitioner":
		fails += 1; lines.append("refusals")
	# Fulfilment never from pending; accept then fulfil works.
	if str(owner.fulfil(ids["temple"], 102).get("standing", "")) != "rejected_wrong_state":
		fails += 1; lines.append("fulfil from pending")
	if str(owner.accept(ids["temple"], 103).get("state", "")) != "accepted" \
			or str(owner.fulfil(ids["temple"], 104).get("state", "")) != "fulfilled":
		fails += 1; lines.append("accept/fulfil temple")
	# Reject is terminal; abandon lapses pending and accepted.
	if str(owner.reject(ids["artifact"], 105).get("state", "")) != "rejected" \
			or str(owner.fulfil(ids["artifact"], 106).get("standing", "")) != "rejected_wrong_state" \
			or str(owner.accept(ids["artifact"], 106).get("standing", "")) != "rejected_wrong_state":
		fails += 1; lines.append("reject terminal")
	if str(owner.abandon(ids["parley"], 107).get("state", "")) != "abandoned":
		fails += 1; lines.append("abandon pending")
	owner.accept(ids["guild"], 108)
	if str(owner.abandon(ids["guild"], 109).get("state", "")) != "abandoned":
		fails += 1; lines.append("abandon accepted")
	# No classic review of decided petitions.
	if not owner.review_decided().is_empty():
		fails += 1; lines.append("decided reviewable")
	# Save/reload: pending and decided survive, notice follows.
	var saved: Dictionary = owner.save_state()
	var restored = M.new()
	restored.load_state(saved)
	if int(restored.pending_notice()["pending"]) != 4 \
			or not bool(restored.pending_notice()["blinking_p"]) \
			or not restored.review_decided().is_empty():
		fails += 1; lines.append("save/reload %s" % str(restored.pending_notice()))
	var again: Dictionary = restored.lodge("residency", "new-visitor", "tavern", 200)
	if int(again.get("id", -1)) <= 8:
		fails += 1; lines.append("id reuse after reload")
	# Citizenship eligibility negatives.
	if M.citizenship_eligible("mercenary", 9.0) \
			or M.citizenship_eligible("monster slayer", 9.0) \
			or not M.citizenship_eligible("scholar", 2.0):
		fails += 1; lines.append("citizenship eligibility")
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
		"res://scripts/petitions_genuine.gd")
	for tok in ["display_table", "petition_form", "70.100",
			"subject, petitioner, beneficiary"]:
		if src.contains(tok):
			fails += 1; lines.append("synthetic token " + tok)
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("blinking 'P'"):
		fails += 1; lines.append("interim/notice unlabelled")
	# Neighbour preserved: Prompt 16.71 owner still validates.
	var neighbour = load("res://scripts/panel_consent_forms.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 16.71 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-105-01-F22-16-85-petition") != 1:
		fails += 1; lines.append("register row count %d" % reg.count("VERIFY-105-01-F22-16-85-petition"))
	if fails == 0:
		print("Prompt 16.85 gate PASS PARTIAL fails=0 kinds=8 states=5 pending_notice=blinking-P decided_review=none")
	else:
		print("Prompt 16.85 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
